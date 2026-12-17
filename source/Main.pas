unit Main;

interface

uses
  System.SysUtils,
  System.Types,
  System.UITypes,
  System.Classes,
  System.Variants,
  System.Threading,
  System.Generics.Collections,
  System.Net.URLClient,
  System.Net.HttpClient,
  System.Net.HttpClientComponent,
  FMX.Types,
  FMX.Controls,
  FMX.Forms,
  FMX.Graphics,
  FMX.Dialogs,
  FMX.Memo.Types,
  FMX.StdCtrls,
  FMX.Controls.Presentation,
  FMX.ScrollBox,
  FMX.Memo,
  FMX.Layouts,
  AI.Chat.Types,
  AI.Chat.Memory,
  AI.Chat.Storage,
  AI.Chat.Client,
  AI.Source.Index;

type
  TForm_Main = class(TForm)
    layMain: TLayout;
    memChat: TMemo;
    layInput: TLayout;
    btnSend: TButton;
    memPrompt: TMemo;
    NetHTTPClient1: TNetHTTPClient;
    procedure btnSendClick(Sender: TObject);
  private
    const
      CChatUrl = 'http://127.0.0.1:8080/v1/chat/completions';
      CAIRootPath = 'C:\Qwen\FreamCore';
      CSourceRootPath = 'C:\FreamCore\Source';
      CSystemPrompt =
        'Sen FreamCore AI Developer Assistant isimli bir yazilim ' +
        'gelistirme asistanisin. Kullanici deneyimli bir Delphi FMX ' +
        'gelistiricisidir. Sorulara dogrudan, teknik, tutarli ve ' +
        'gereksiz tekrar yapmadan cevap ver. Kaynak baglami verilmisse ' +
        'kodlama ve analizde guncel orijinal dosyayi esas al.';

    var
      FMemory: TChatMemory;
      FStorage: TChatStorage;
      FClient: TChatClient;
      FSourceIndex: TSourceIndexManager;

    procedure InitializeChat;
    procedure InitializeSourceIndex;
    procedure LoadChatToScreen;
    procedure SendCurrentContext(const APrompt: string);
    procedure SetRequestState(const ARequestActive: Boolean);
    procedure AddChatMessage(const ARole, AMessage: string);
    function DisplayRole(const ARole: TChatRole): string;
  protected
    procedure DoCreate; override;
    procedure DoDestroy; override;
  public
  end;

var
  Form_Main: TForm_Main;

implementation

{$R *.fmx}

procedure TForm_Main.DoCreate;
begin
  inherited;
  InitializeChat;
  LoadChatToScreen;
  SetRequestState(True);
  InitializeSourceIndex;
end;

procedure TForm_Main.DoDestroy;
begin
  FSourceIndex.Free;
  FClient.Free;
  FStorage.Free;
  FMemory.Free;
  inherited;
end;

procedure TForm_Main.InitializeChat;
var
  LLoaded: TObjectList<TChatMessage>;
  LMessage: TChatMessage;
begin
  FMemory := TChatMemory.Create;
  FMemory.MaxRecentMessages := 6000;
  FMemory.MaxEstimatedTokens := 16000;

  FStorage := TChatStorage.Create(CAIRootPath);
  FClient := TChatClient.Create(CChatUrl);
  FSourceIndex := TSourceIndexManager.Create(
    CSourceRootPath,
    CAIRootPath + '\SourceIndex',
    FClient
  );

  LLoaded := FStorage.LoadLiveMessages;
  try
    while LLoaded.Count > 0 do
    begin
      LMessage := LLoaded.Extract(LLoaded[0]);
      FMemory.Add(LMessage);
    end;
  finally
    LLoaded.Free;
  end;
end;

procedure TForm_Main.InitializeSourceIndex;
begin
  AddChatMessage(
    'Sistem',
    'FreamCore kaynak ozetleri kontrol ediliyor...'
  );

  TTask.Run(
    procedure
    var
      LCount: Integer;
      LErrorMessage: string;
    begin
      try
        FSourceIndex.Initialize;
        LCount := FSourceIndex.Count;

        TThread.Queue(nil,
          procedure
          begin
            AddChatMessage(
              'Sistem',
              Format(
                'Kaynak hafizasi hazir. %d dosya ozeti yuklendi.',
                [LCount]
              )
            );
            SetRequestState(False);
          end
        );
      except
        on E: Exception do
        begin
          LErrorMessage := E.Message;
          TThread.Queue(nil,
            procedure
            begin
              AddChatMessage(
                'Sistem',
                'Kaynak ozeti baslatma hatasi: ' + LErrorMessage
              );
              SetRequestState(False);
            end
          );
        end;
      end;
    end
  );
end;

procedure TForm_Main.LoadChatToScreen;
var
  LSnapshot: TObjectList<TChatMessage>;
  LMessage: TChatMessage;
begin
  memChat.Lines.BeginUpdate;
  try
    memChat.Lines.Clear;
    LSnapshot := FMemory.GetAllSnapshot;
    try
      for LMessage in LSnapshot do
        AddChatMessage(
          DisplayRole(LMessage.Role),
          LMessage.Content
        );
    finally
      LSnapshot.Free;
    end;
  finally
    memChat.Lines.EndUpdate;
  end;
  memChat.GoToTextEnd;
end;

procedure TForm_Main.btnSendClick(Sender: TObject);
var
  LPrompt: string;
  LMessage: TChatMessage;
begin
  LPrompt := Trim(memPrompt.Text);
  if LPrompt.IsEmpty then
    Exit;

  memPrompt.Text := '';
  LMessage := TChatMessage.NewMessage(crUser, LPrompt);
  FStorage.AppendMessage(LMessage);
  FMemory.Add(LMessage);

  AddChatMessage('Siz', LPrompt);
  SetRequestState(True);
  SendCurrentContext(LPrompt);
end;

procedure TForm_Main.SendCurrentContext(const APrompt: string);
begin
  TTask.Run(
    procedure
    var
      LSourceContext: string;
      LAnswer: string;
      LErrorMessage: string;
    begin
      try
        FSourceIndex.RefreshChangedFiles;
        LSourceContext := FSourceIndex.BuildQuestionContext(APrompt);
        LAnswer := FClient.Send(
          FMemory,
          CSystemPrompt,
          LSourceContext
        );

        TThread.Queue(nil,
          procedure
          var
            LMessage: TChatMessage;
          begin
            LMessage := TChatMessage.NewMessage(crAssistant, LAnswer);
            try
              FStorage.AppendMessage(LMessage);
              FMemory.Add(LMessage);
              LMessage := nil;
            finally
              LMessage.Free;
            end;

            AddChatMessage('FreamCore AI', LAnswer);
            SetRequestState(False);
          end
        );
      except
        on E: Exception do
        begin
          LErrorMessage := E.Message;
          TThread.Queue(nil,
            procedure
            begin
              AddChatMessage(
                'Sistem',
                'Islem hatasi: ' + LErrorMessage
              );
              SetRequestState(False);
            end
          );
        end;
      end;
    end
  );
end;

function TForm_Main.DisplayRole(const ARole: TChatRole): string;
begin
  case ARole of
    crAssistant:
      Result := 'FreamCore AI';
    crSystem:
      Result := 'Sistem';
  else
    Result := 'Siz';
  end;
end;

procedure TForm_Main.AddChatMessage(
  const ARole: string;
  const AMessage: string
);
begin
  if not memChat.Text.IsEmpty then
    memChat.Lines.Add('');
  memChat.Lines.Add(ARole + ':');
  memChat.Lines.Add(AMessage);
  memChat.GoToTextEnd;
end;

procedure TForm_Main.SetRequestState(
  const ARequestActive: Boolean
);
begin
  btnSend.Enabled := not ARequestActive;
  memPrompt.Enabled := not ARequestActive;

  if ARequestActive then
    btnSend.Text := 'Bekleyin...'
  else
  begin
    btnSend.Text := 'Gonder';
    memPrompt.SetFocus;
  end;
end;

end.
