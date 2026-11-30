program SadrDelphiChecks;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils, Winapi.Windows,
  SadrScaleClient in 'SadrScaleClient.pas';

procedure Require(Condition: Boolean; const MessageText: string);
begin
  if not Condition then raise Exception.Create(MessageText);
end;

function Stamp(AgeSeconds: Double): string;
var S: TSystemTime;
begin
  GetSystemTime(S);
  Result := DateToISO8601(SystemTimeToDateTime(S) - AgeSeconds / 86400, True);
end;

function Snapshot(const Weight, DateText: string): string;
begin
  Result := '{"status":"Valid","isConnected":true,"kilograms":' + Weight +
    ',"stability":"Stable","sampledAtUtc":"' + DateText +
    '","isValid":true,"isStable":true}';
end;

var R: TSadrReading; C: TSadrScaleClient;
begin
  try
    R := TSadrScaleClient.ParseReading(Snapshot('0', Stamp(0)));
    Require(R.IsFresh and R.Stable and (R.Kilograms = 0), 'Valid zero');
    R := TSadrScaleClient.ParseReading(Snapshot('0.505', Stamp(2)));
    Require(not R.Valid and not R.Stable and not R.IsFresh, 'Reject stale');
    R := TSadrScaleClient.ParseReading('{"status":"Disconnected","isConnected":false,"kilograms":null,"stability":"Unknown","sampledAtUtc":null,"isValid":false,"isStable":false}');
    Require(not R.Valid and not R.Connected, 'Reject disconnected');
    try
      TSadrScaleClient.ParseReading(Snapshot('"0.505"', Stamp(0)));
      raise Exception.Create('Expected invalid_response');
    except
      on E: ESadrError do Require(E.ErrorCode = 'invalid_response', 'Invalid type');
    end;
    C := TSadrScaleClient.Create(18765, StringOfChar('a',64));
    try
      try
        C.ManualTare(0);
        raise Exception.Create('Expected invalid input');
      except
        on E: ESadrError do Require(E.ErrorCode = 'invalid_request', 'Invalid grams');
      end;
    finally C.Free; end;
    Writeln('PASS: Delphi parser, zero, stale, disconnected, invalid type and range. No HTTP.');
  except
    on E: Exception do
    begin
      Writeln(E.ClassName + ': ' + E.Message);
      Halt(1);
    end;
  end;
end.
