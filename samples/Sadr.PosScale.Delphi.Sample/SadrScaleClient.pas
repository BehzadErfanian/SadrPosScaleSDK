unit SadrScaleClient;

interface

uses
  System.SysUtils, System.Classes, System.JSON, System.DateUtils,
  System.Net.HttpClient, System.Net.URLClient, Winapi.Windows;

type
  TSadrReading = record
    Valid, Connected, Stable: Boolean;
    Status: string;
    Kilograms: Double;
    SampledUtc: TDateTime;
    function IsFresh: Boolean;
  end;

  ESadrError = class(Exception)
  public
    ErrorCode: string;
    OutcomeUnknown: Boolean;
    constructor CreateCode(const ACode: string; AUnknown: Boolean);
  end;

  TSadrScaleClient = class
  private
    FPort: Integer;
    FToken: string;
    function Request(const Route: string; Mutating: Boolean; const Body: string): TJSONObject;
    procedure Command(const Route, Body: string);
  public
    constructor Create(APort: Integer; const AToken: string);
    function GetWeight: TSadrReading;
    function GetStatus: TSadrReading;
    procedure Zero;
    procedure Tare;
    procedure ClearTare;
    procedure ManualTare(Grams: Integer);
    class function ParseReading(const Json: string): TSadrReading; static;
  end;

implementation

function UtcNow: TDateTime;
var S: TSystemTime;
begin
  GetSystemTime(S);
  Result := SystemTimeToDateTime(S);
end;

function TSadrReading.IsFresh: Boolean;
var AgeMs: Double;
begin
  if not Valid then Exit(False);
  AgeMs := (UtcNow - SampledUtc) * 86400000.0;
  Result := (AgeMs >= -100) and (AgeMs < 400);
end;

constructor ESadrError.CreateCode(const ACode: string; AUnknown: Boolean);
begin
  inherited Create(ACode);
  ErrorCode := ACode;
  OutcomeUnknown := AUnknown;
end;

constructor TSadrScaleClient.Create(APort: Integer; const AToken: string);
var C: Char;
begin
  inherited Create;
  if (APort < 1024) or (APort > 65535) or (Length(AToken) <> 64) then
    raise ESadrError.CreateCode('invalid_settings', False);
  for C in AToken do
    if not CharInSet(C, ['0'..'9','a'..'f','A'..'F']) then
      raise ESadrError.CreateCode('invalid_settings', False);
  FPort := APort;
  FToken := AToken;
end;

function ReadBool(O: TJSONObject; const Name: string): Boolean;
var V: TJSONValue;
begin
  V := O.GetValue(Name);
  if (V = nil) or not ((V is TJSONBool) or (V is TJSONTrue) or (V is TJSONFalse)) then
    raise ESadrError.CreateCode('invalid_response', False);
  Result := V.Value = 'true';
end;

function ReadString(O: TJSONObject; const Name: string): string;
var V: TJSONValue;
begin
  V := O.GetValue(Name);
  if not (V is TJSONString) then
    raise ESadrError.CreateCode('invalid_response', False);
  Result := V.Value;
end;

function ParseObject(const Json: string; Unknown: Boolean): TJSONObject;
var V: TJSONValue;
begin
  V := TJSONObject.ParseJSONValue(Json);
  if not (V is TJSONObject) then
  begin
    V.Free;
    raise ESadrError.CreateCode('invalid_response', Unknown);
  end;
  Result := TJSONObject(V);
end;

function ParseUtc(const S: string): TDateTime;
var N: string; P, E: Integer;
begin
  // .NET timestamps may contain seven fractional digits. Delphi needs ms precision.
  N := S;
  P := Pos('.', N);
  if P > 0 then
  begin
    E := P + 1;
    while (E <= Length(N)) and CharInSet(N[E], ['0'..'9']) do Inc(E);
    if E - P - 1 > 3 then Delete(N, P + 4, E - P - 4);
  end;
  if not TryISO8601ToDate(N, Result, True) then
    raise ESadrError.CreateCode('invalid_response', False);
end;

class function TSadrScaleClient.ParseReading(const Json: string): TSadrReading;
var O: TJSONObject; V: TJSONValue; StableFlag: Boolean; Stability: string;
begin
  Result := Default(TSadrReading);
  O := ParseObject(Json, False);
  try
    Result.Status := ReadString(O, 'status');
    Result.Connected := ReadBool(O, 'isConnected');
    Result.Valid := ReadBool(O, 'isValid');
    StableFlag := ReadBool(O, 'isStable');
    Stability := ReadString(O, 'stability');
    V := O.GetValue('kilograms');
    Result.Valid := Result.Valid and Result.Connected and (Result.Status = 'Valid');
    if not Result.Valid then Exit;
    if not (V is TJSONNumber) then
      raise ESadrError.CreateCode('invalid_response', False);
    Result.Kilograms := TJSONNumber(V).AsDouble;
    Result.SampledUtc := ParseUtc(ReadString(O, 'sampledAtUtc'));
    if not Result.IsFresh then
    begin
      Result.Valid := False;
      Result.Kilograms := 0;
      Result.Status := 'Stale';
      Exit;
    end;
    Result.Stable := StableFlag and (Stability = 'Stable');
  finally
    O.Free;
  end;
end;

function TSadrScaleClient.Request(const Route: string; Mutating: Boolean; const Body: string): TJSONObject;
var H: THTTPClient; Headers: TNetHeaders; Resp: IHTTPResponse;
    Stream: TStringStream; Url, Code: string; O: TJSONObject;
begin
  H := THTTPClient.Create;
  try
    H.ConnectionTimeout := 1000;
    H.ResponseTimeout := 3000;
    H.HandleRedirects := False;
    SetLength(Headers, 1);
    Headers[0] := TNameValuePair.Create('Authorization', 'Bearer ' + FToken);
    Url := Format('http://127.0.0.1:%d/api/v1/%s', [FPort, Route]);
    try
      if Mutating then
      begin
        if Body <> '' then
        begin
          SetLength(Headers, 2);
          Headers[1] := TNameValuePair.Create('Content-Type', 'application/json');
        end;
        Stream := TStringStream.Create(Body, TEncoding.UTF8);
        try
          Resp := H.Post(Url, Stream, nil, Headers);
        finally
          Stream.Free;
        end;
      end
      else
        Resp := H.Get(Url, nil, Headers);
      O := ParseObject(Resp.ContentAsString(TEncoding.UTF8), Mutating);
      try
        if Resp.StatusCode <> 200 then
        begin
          Code := 'http_' + IntToStr(Resp.StatusCode);
          if O.GetValue('errorCode') is TJSONString then
            Code := O.GetValue('errorCode').Value;
          // Conservative: any unsuccessful mutation may have executed.
          raise ESadrError.CreateCode(Code, Mutating);
        end;
        Result := O;
        O := nil;
      finally
        O.Free;
      end;
    except
      on E: ESadrError do raise;
      on E: Exception do raise ESadrError.CreateCode('network_error', Mutating);
    end;
  finally
    H.Free;
  end;
end;

function TSadrScaleClient.GetWeight: TSadrReading;
var O: TJSONObject;
begin
  O := Request('weight', False, '');
  try Result := ParseReading(O.ToJSON); finally O.Free; end;
end;

function TSadrScaleClient.GetStatus: TSadrReading;
var O: TJSONObject;
begin
  O := Request('status', False, '');
  try Result := ParseReading(O.ToJSON); finally O.Free; end;
end;

procedure TSadrScaleClient.Command(const Route, Body: string);
var O: TJSONObject;
begin
  O := Request(Route, True, Body);
  try
    try
      if not ReadBool(O, 'success') then
        raise ESadrError.CreateCode('command_outcome_unknown', True);
    except
      on E: ESadrError do raise ESadrError.CreateCode(E.ErrorCode, True);
    end;
  finally O.Free; end;
end;

procedure TSadrScaleClient.Zero;
begin Command('zero', ''); end;

procedure TSadrScaleClient.Tare;
begin Command('tare', ''); end;

procedure TSadrScaleClient.ClearTare;
begin Command('clear-tare', ''); end;

procedure TSadrScaleClient.ManualTare(Grams: Integer);
begin
  if (Grams < 1) or (Grams > 9990) then
    raise ESadrError.CreateCode('invalid_request', False);
  Command('manual-tare', Format('{"grams":%d}', [Grams]));
end;

end.
