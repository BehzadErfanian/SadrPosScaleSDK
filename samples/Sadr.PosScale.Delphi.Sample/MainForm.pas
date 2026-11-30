unit MainForm;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Classes,
  Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Controls, Vcl.Graphics,
  Vcl.Imaging.pngimage, SadrScaleClient;

type
  TScaleForm = class(TForm)
    Brand: TImage;
    BrandText: TLabel;
    PortEdit: TEdit;
    TokenEdit: TEdit;
    ConnectButton: TButton;
    WeightLabel: TLabel;
    StateLabel: TLabel;
    ResultLabel: TLabel;
    ZeroButton: TButton;
    TareButton: TButton;
    ClearButton: TButton;
    GramsEdit: TEdit;
    ManualButton: TButton;
    Poll: TTimer;
    procedure FormCreate(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure ConnectClick(Sender: TObject);
    procedure PollTimer(Sender: TObject);
    procedure ZeroClick(Sender: TObject);
    procedure TareClick(Sender: TObject);
    procedure ClearClick(Sender: TObject);
    procedure ManualClick(Sender: TObject);
  private
    FBusy, FConnected, FClosing: Boolean;
    FPort: Integer;
    FToken: string;
    FReading: TSadrReading;
    FNextRead: UInt64;
    procedure Render;
    procedure StartRequest(const Operation: string; Grams: Integer = 0);
  end;

var ScaleForm: TScaleForm;

implementation

{$R *.dfm}

procedure TScaleForm.FormCreate(Sender: TObject);
var LogoPath: string;
begin
  LogoPath := ExtractFilePath(ParamStr(0)) + 'SadrLogo.png';
  if FileExists(LogoPath) then Brand.Picture.LoadFromFile(LogoPath);
  Render;
end;

procedure TScaleForm.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  FClosing := True;
  Poll.Enabled := False;
  FConnected := False;
  FToken := '';
  CanClose := not FBusy;
  if not CanClose then ResultLabel.Caption := 'Finishing the active request...';
end;

procedure TScaleForm.Render;
var Fresh: Boolean; W, S: string;
begin
  Fresh := FConnected and FReading.IsFresh;
  W := '--.--- kg';
  if Fresh then W := FormatFloat('0.000', FReading.Kilograms) + ' kg';
  if WeightLabel.Caption <> W then WeightLabel.Caption := W;
  if not FConnected then S := 'Not connected'
  else if FBusy and not Fresh then S := 'Waiting / command in progress'
  else if not Fresh then S := FReading.Status
  else if FReading.Stable then S := 'Connected / Stable'
  else S := 'Connected / Unstable';
  if StateLabel.Caption <> S then StateLabel.Caption := S;
  ZeroButton.Enabled := Fresh and not FBusy;
  TareButton.Enabled := ZeroButton.Enabled;
  ClearButton.Enabled := ZeroButton.Enabled;
  ManualButton.Enabled := ZeroButton.Enabled;
  ConnectButton.Enabled := not FBusy and not FClosing;
  if FConnected then ConnectButton.Caption := 'Disconnect' else ConnectButton.Caption := 'Connect';
  PortEdit.Enabled := not FConnected and not FBusy;
  TokenEdit.Enabled := PortEdit.Enabled;
end;

procedure TScaleForm.ConnectClick(Sender: TObject);
var Client: TSadrScaleClient;
begin
  if FBusy then Exit;
  if FConnected then
  begin
    FConnected := False;
    FToken := '';
    FReading := Default(TSadrReading);
    Render;
    Exit;
  end;
  try
    FPort := StrToInt(PortEdit.Text);
    Client := TSadrScaleClient.Create(FPort, TokenEdit.Text);
    Client.Free;
    FToken := TokenEdit.Text;
    TokenEdit.Clear;
    FConnected := True;
    FNextRead := 0;
    ResultLabel.Caption := 'Connecting...';
  except
    on E: Exception do ResultLabel.Caption := 'Check port and authorized token.';
  end;
  Render;
end;

procedure TScaleForm.PollTimer(Sender: TObject);
begin
  Render;
  if FConnected and not FClosing and not FBusy and (GetTickCount64 >= FNextRead) then
    StartRequest('read');
end;

procedure TScaleForm.StartRequest(const Operation: string; Grams: Integer);
var Port: Integer; Token, Op: string; Value: Integer;
begin
  if FBusy or FClosing or not FConnected then Exit;
  if (Operation <> 'read') and not FReading.IsFresh then Exit;
  Port := FPort; Token := FToken; Op := Operation; Value := Grams;
  FBusy := True;
  if Op <> 'read' then FReading := Default(TSadrReading);
  Render;
  // Exactly one worker per form; never perform HTTP on the VCL UI thread.
  TThread.CreateAnonymousThread(
    procedure
    var C: TSadrScaleClient; R: TSadrReading; Msg: string; Failed: Boolean;
    begin
      R := Default(TSadrReading);
      Failed := False;
      Msg := '';
      C := nil;
      try
        try
          C := TSadrScaleClient.Create(Port, Token);
          if Op = 'read' then R := C.GetWeight
          else if Op = 'zero' then C.Zero
          else if Op = 'tare' then C.Tare
          else if Op = 'clear' then C.ClearTare
          else if Op = 'manual' then C.ManualTare(Value)
          else raise ESadrError.CreateCode('invalid_request', False);
          if Op <> 'read' then Msg := 'Command acknowledged.';
        except
          on E: ESadrError do
          begin
            Failed := True;
            Msg := E.ErrorCode;
            if E.OutcomeUnknown then Msg := Msg + ': inspect scale; do not auto-retry.';
          end;
          on E: Exception do
          begin
            Failed := True;
            Msg := 'Request failed. Inspect scale before another command.';
          end;
        end;
      finally
        C.Free;
        Token := '';
      end;
      // CloseQuery keeps the form alive until this completion reaches the UI.
      TThread.Synchronize(nil,
        procedure
        begin
          FReading := R;
          if Failed then FReading := Default(TSadrReading);
          if Msg <> '' then ResultLabel.Caption := Msg;
          FBusy := False;
          if Failed then FNextRead := GetTickCount64 + 1000
          else FNextRead := GetTickCount64 + 150;
          if FClosing then PostMessage(Handle, WM_CLOSE, 0, 0)
          else Render;
        end);
    end).Start;
end;

procedure TScaleForm.ZeroClick(Sender: TObject);
begin StartRequest('zero'); end;
procedure TScaleForm.TareClick(Sender: TObject);
begin StartRequest('tare'); end;
procedure TScaleForm.ClearClick(Sender: TObject);
begin StartRequest('clear'); end;
procedure TScaleForm.ManualClick(Sender: TObject);
var N: Integer;
begin
  if not TryStrToInt(GramsEdit.Text, N) or (N < 1) or (N > 9990) then
    ResultLabel.Caption := 'Manual tare: whole grams 1-9990.'
  else StartRequest('manual', N);
end;

end.
