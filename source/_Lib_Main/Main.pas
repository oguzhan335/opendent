unit Main;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  IniFiles, ActnList, ExtCtrls, DB, DBClient, Dialogs, ExtDlgs, StdCtrls,
  Oimage, OBitBtn, OLabel, OPanel, OleCtrls, SHDocVw, AdvOfficeImage, AdvPicture;

type
  TFormMain = class(TOForm)
    OpenResim: TOpenPictureDialog;
    DataSourceMail: TDataSource;
    DataSetMail: TClientDataSet;
    TimerEmail: TTimer;
    TimerMektupYanipSonsun: TTimer;
    TimerHandleControl: TTimer;
    ActionList1: TActionList;
    ActionHastaTakip: TAction;
    ActionRandevuDefteri: TAction;
    ActionTelefonTakibi: TAction;
    ActionSMSIslemleri: TAction;
    ActionSorgulamalar: TAction;
    ActionAjandaDefteri: TAction;
    ActionCariKartlar: TAction;
    ActionCariIslemler: TAction;
    ActionGelirGiderRaporu: TAction;
    ActionKurlar: TAction;
    ActionDemirbasTakibi: TAction;
    ActionStokTakibi: TAction;
    ActionPersonelTakibi: TAction;
    ActionDoktorHesap: TAction;
    ActionSifreGuncelle: TAction;
    ActionAyarlarveSabitler: TAction;
    ActionKullaniciIslemleri: TAction;
    ActionYedekleme: TAction;
    OPanel3: TOPanel;
    PanelKullanici: TOPanel;
    OPanel12: TOPanel;
    OLabel2: TOLabel;
    OPanel4: TOPanel;
    Image1: TImage;
    Image3: TImage;
    OBitBtn7: TOBitBtn;
    ButtonMail: TOBitBtn;
    OBitBtn10: TOBitBtn;
    Image6: TImage;
    OBitBtn8: TOBitBtn;
    PanelKisaYol: TOPanel;
    Image10: TImage;
    OPanel8: TOPanel;
    OBitBtn23: TOBitBtn;
    OBitBtn24: TOBitBtn;
    Image16: TImage;
    Image17: TImage;
    OBitBtn26: TOBitBtn;
    Image19: TImage;
    Image20: TImage;
    KButtonRandevu: TOBitBtn;
    KButtonHastaTakip: TOBitBtn;
    OPanel9: TOPanel;
    Image22: TImage;
    Image23: TImage;
    OBitBtn32: TOBitBtn;
    OBitBtn33: TOBitBtn;
    Image25: TImage;
    Image7: TImage;
    OBitBtn25: TOBitBtn;
    ButtonHakkinda: TOBitBtn;
    OBitBtn30: TOBitBtn;
    OPanel11: TOPanel;
    PanelAnaMenu: TOPanel;
    FooterAnaMenu: TOPanel;
    ImageAnaMenuOff: TImage;
    ImageAnaMenuOn: TImage;
    PanelMuhasebeMenu: TOPanel;
    FooterMuhasebe: TOPanel;
    ImageMuhasebeOn: TImage;
    ImageMuhasebeOff: TImage;
    OPanel16: TOPanel;
    OPanel24: TOPanel;
    ButtonStok: TOBitBtn;
    ButtonDemirBas: TOBitBtn;
    ButtonKasa: TOBitBtn;
    ButtonCariHareket: TOBitBtn;
    ButtonCariKartlar: TOBitBtn;
    OPanel28: TOPanel;
    ButtonKullanici: TOBitBtn;
    OBitBtn31: TOBitBtn;
    ButtonYedekleme: TOBitBtn;
    OPanel7: TOPanel;
    OPanel5: TOPanel;
    ImageLogoStandart: TOimage;
    ImageLogoBasic: TOimage;
    ImageLogoProfessional: TOimage;
    OPanel14: TOPanel;
    OPanel1: TOPanel;
    OPanel23: TOPanel;
    OPanel2: TOPanel;
    OBitBtn12: TOBitBtn;
    ButtonRandevu: TOBitBtn;
    ButtonAjanda: TOBitBtn;
    ButtonTelefonTakibi: TOBitBtn;
    ButtonSMS: TOBitBtn;
    ButtonSorgulama: TOBitBtn;
    ImageOnLogo: TImage;
    MenuAyar: TListBox;
    ListReklam: TListBox;
    MemoKeyboard: TListBox;
    ImageMektupBos: TImage;
    ImageMektup: TImage;
    ActionKapat: TAction;
    ButtonPortfoyy: TOBitBtn;
    ActionPortfoyRaporu: TAction;
    OBitBtn1: TOBitBtn;
    PanelSaglikNet: TOPanel;
    OPanel15: TOPanel;
    OPanel18: TOPanel;
    OPanel19: TOPanel;
    OBitBtn2: TOBitBtn;
    OBitBtn3: TOBitBtn;
    OBitBtn4: TOBitBtn;
    PanelBosluk1: TOPanel;
    ImageLogoSaglikNet: TOimage;
    OBitBtn5: TOBitBtn;
    ActionLisans: TAction;
    TimerReklam: TTimer;
    OPanel21: TOPanel;
    AktifKullaniciTexti: TOLabel;
    LabelSube: TOPanel;
    TimerLisansKontrol: TTimer;
    SMSAyar: TListBox;
    TimerControl: TTimer;
    MemoRenkler: TListBox;
    AdvOfficeImage1: TAdvOfficeImage;
    ImageBakim: TAdvPicture;
    PanelBosluk2: TOPanel;
    procedure ImageBakimClick(Sender: TObject);
    procedure TimerControlTimer(Sender: TObject);
    procedure TimerLisansKontrolTimer(Sender: TObject);
    procedure TimerReklamTimer(Sender: TObject);
    procedure ActionLisansExecute(Sender: TObject);
    procedure OBitBtn3Click(Sender: TObject);
    procedure OBitBtn4Click(Sender: TObject);
    procedure OBitBtn30Click(Sender: TObject);
    procedure WebBrowserNavigateError(ASender: TObject; const pDisp: IDispatch;
      var URL, Frame, StatusCode: OleVariant; var Cancel: WordBool);
    procedure ActionKurlarExecute(Sender: TObject);
    procedure ActionPortfoyRaporuExecute(Sender: TObject);
    procedure ActionKapatExecute(Sender: TObject);
    procedure ImageMuhasebeOnClick(Sender: TObject);
    procedure FooterMuhasebeClick(Sender: TObject);
    procedure ImageAnaMenuOnClick(Sender: TObject);
    procedure ImageAnaMenuOffClick(Sender: TObject);
    procedure FooterAnaMenuClick(Sender: TObject);
    procedure LogoDblClick(Sender: TObject);
    procedure ButtonPersonelClick(Sender: TObject);
    procedure ActionStokTakibiExecute(Sender: TObject);
    procedure ActionDemirbasTakibiExecute(Sender: TObject);
    procedure OBitBtn32Click(Sender: TObject);
    procedure OBitBtn33Click(Sender: TObject);
    procedure ActionGelirGiderRaporuExecute(Sender: TObject);
    procedure ActionCariIslemlerExecute(Sender: TObject);
    procedure ActionCariKartlarExecute(Sender: TObject);
    procedure TimerEmailTimer(Sender: TObject);
    procedure ButtonMailClick(Sender: TObject);
    procedure OBitBtn25Click(Sender: TObject);
    procedure OBitBtn24Click(Sender: TObject);
    procedure OBitBtn26Click(Sender: TObject);
    procedure OBitBtn23Click(Sender: TObject);
    procedure KButtonRandevuClick(Sender: TObject);
    procedure ActionYedeklemeExecute(Sender: TObject);
    procedure ActionKullaniciIslemleriExecute(Sender: TObject);
    procedure ActionAyarlarveSabitlerExecute(Sender: TObject);
    procedure ActionSorgulamalarExecute(Sender: TObject);
    procedure ActionSMSIslemleriExecute(Sender: TObject);
    procedure ButtonHakkindaClick(Sender: TObject);
    procedure LabelMuhasebeClick(Sender: TObject);
    procedure ActionAjandaDefteriExecute(Sender: TObject);
    procedure OBitBtn8Click(Sender: TObject);
    procedure OBitBtn7Click(Sender: TObject);
    procedure ActionRandevuDefteriExecute(Sender: TObject);
    procedure ActionTelefonTakibiExecute(Sender: TObject);
    procedure KButtonHastaTakipClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure TimerHandleControlTimer(Sender: TObject);
    procedure TimerMektupYanipSonsunTimer(Sender: TObject);
    procedure OBitBtn10Click(Sender: TObject);
    procedure ActionHastaTakipExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    EmailImage : Byte;
    AnaMenuHeight : Integer;
    KapanisModu : String;
    Procedure PaketAyarla;
    Procedure KonsolMesajFormuAc(Rowno : String);
  end;

var
  FormMain: TFormMain;

implementation

uses O_ComponentConst, DateUtils, _Lib_Const, _Lib, Lib_Macro, _Lib_Modules, Lib_MacroDB, User_Input, ShellApi, DataSets, UserPasswordChange,
  Mail, Kurlar, KonsolMesaji, Reklam, ScreenClient, _Lib_Aktivasyon,
  Lib_Message_Mesaj, _Lib_BakimSuresi;

{$R *.dfm}

Procedure TFormMain.PaketAyarla;
Begin
  FooterCaption:='Version : '+ ProductShortVersion+' DEMO';
  AnaMenuHeight:=165;

  If Copy(Macro_Xml,2,1)='T' Then
  Begin
    FooterCaption:='Version : '+ ProductShortVersion+' Lisanslý';
    if Copy(Macro_Xml,1,1)='3' then
    Begin
      PacketName:='MacroDental 3D Professional Packet';
      ImageLogoSaglikNet.Visible:=False;
      ImageLogoBasic.Visible:=False;
      ImageLogoStandart.Visible:=False;
      ImageLogoProfessional.Visible:=True;
    end else
    if Copy(Macro_Xml,1,1)='2' then
    Begin
      PacketName:='MacroDental 3D Standart Packet';
      ButtonStok.Enabled:=False;
      ImageLogoSaglikNet.Visible:=False;
      ImageLogoBasic.Visible:=False;
      ImageLogoStandart.Visible:=True;
      ImageLogoProfessional.Visible:=False;
      {Sorgulamalar için biþey düþün}
    end else
    Begin
      PacketName:='MacroDental 3D Basic Packet';
      ButtonAjanda.Enabled:=False;
      ButtonTelefonTakibi.Enabled:=False;
      ButtonStok.Enabled:=False;
      ButtonDemirBas.Enabled:=False;
      ButtonKullanici.Enabled:=False;
      ImageLogoSaglikNet.Visible:=False;
      ImageLogoBasic.Visible:=True;
      ImageLogoStandart.Visible:=False;
      ImageLogoProfessional.Visible:=False;
      {Sorgulamalar için biþey düþün}
    end;
  end;

  If Copy(Macro_Xml,1,9)='SaglikNet' Then
  Begin
    FooterCaption:='Version : '+ ProductShortVersion;
    PacketName:='MacroDental Saðlýk.NET V2';
    ButtonAjanda.Visible:=False;
    ButtonTelefonTakibi.Visible:=False;
    ButtonRandevu.Visible:=False;
    ButtonSMS.Visible:=False;
    ButtonSorgulama.Visible:=False;
    PanelMuhasebeMenu.Visible:=False;
    AnaMenuHeight:=61;
    ImageLogoSaglikNet.Visible:=True;
    ImageLogoBasic.Visible:=False;
    ImageLogoStandart.Visible:=False;
    ImageLogoProfessional.Visible:=False;
    PanelBosluk1.Visible:=False;
//    PanelBosluk2.Visible:=False;
    PanelMuhasebeMenu.Visible:=False;
    PanelAnaMenu.Visible:=False;
    PanelSaglikNet.Visible:=True;
  end;

end;


Procedure TFormMain.KonsolMesajFormuAc(Rowno : String);
Begin
 FormKonsolMesaj:=TFormKonsolMesaj.Create(Application);
 Try
   DataSetOpen(FormKonsolMesaj.DataSet,'Select * From KULLANICIMESAJLARI Where'
                                      +' ROWNO = '+Chr(39)+RowNo+Chr(39));
   FormKonsolMesaj.ShowModal;
  finally
   FormKonsolMesaj.Free;
   FormKonsolMesaj:=nil;
  end;
End;


procedure TFormMain.TimerReklamTimer(Sender: TObject);
 Var
  ReklamGoster : Boolean;
begin
  TimerReklam.Enabled:=False;

  ReklamGoster:=True;
  Try
    ListReklam.Items.LoadFromFile(ActivePath+'\Reklam.ini');
    If ListReklam.Items[0]='Reklam_off' Then ReklamGoster:=False;
  Except
  end;

  if ReklamGoster then
  Begin
    FormReklam:=TFormReklam.Create(Application);
    FormReklam.Show;
  end;
end;

procedure TFormMain.TimerControlTimer(Sender: TObject);
begin
  TimerControl.Enabled:=False;
  TimerControl.Enabled:=True;
end;

procedure TFormMain.TimerEmailTimer(Sender: TObject);
 Var
  KonsolMesajiBulundu : Boolean;
begin
 TimerEmail.Enabled:=False;

  Try
    SMSAyar.Items.LoadFromFile(ActivePath+'\AutoSMS\Ayar.ini');
  Except
    SMSAyar.Items.Text:='0';
    SMSAyar.Items.SaveToFile(ActivePath+'\AutoSMS\Ayar.ini');
  end;

  Try
    if Trim(SMSAyar.Items.Text)='1' then
    Begin
      WinExec(PAnsiChar(ActivePath+'\AutoSMS\SMS_Service.exe'),SW_SHOW);
    end;
  Except
  end;

 Try
   KonsolMesajiBulundu:=False;
   DataSetTimerOpen(DataSetMail,'Select * FROM KULLANICIMESAJLARI Where'
                          +' ROWNO like '+Chr(39)+'K%'+Chr(39)
                          +' AND KULLANICIID = '+Chr(39)+UserID+Chr(39)
                          +' AND OKUNDU <> '+Chr(39)+'True'+Chr(39));

   If DataSetMail.Active Then
   Begin
     If DataSetMail.RecordCount>0 Then
     Begin
       KonsolMesajFormuAc(DataSetMail.FieldByName('ROWNO').AsString);
       KonsolMesajiBulundu:=True;
     end;
   end;

 Except
 end;

 if Not KonsolMesajiBulundu then
 Begin
   Try
    DataSetTimerOpen(DataSetMail,'Select * FROM KULLANICIMESAJLARI Where'
                           +' KULLANICIID = '+Chr(39)+UserID+Chr(39)
                           +' AND OKUNDU <> '+Chr(39)+'True'+Chr(39));

    if DataSetMail.Active then
    Begin
      If DataSetMail.RecordCount>0 Then
      Begin
        DataSetMail.First;
        EmailImage:=0;
        TimerMektupYanipSonsun.Enabled:=True;
        MacroSoundPlay('Mesaj.Wav');
      End else
      Begin
        TimerMektupYanipSonsun.Enabled:=False;
        ButtonMail.Picture:=ImageMektup.Picture;
        ButtonMail.Refresh;
      End;
    end;
   Except
   End;
 End;

 TimerEmail.Enabled:=True;


end;

procedure TFormMain.TimerHandleControlTimer(Sender: TObject);
 Var
  SettingsFile : TIniFile;
  ApplicationHandle : Integer;
  Kapat:Boolean;
begin
  {TimerHandleControl.Enabled:=False;
  Kapat:=False;
  Try
   SettingsFile:=TIniFile.Create(ActivePath+'\Settings.ini');
   ApplicationHandle:=SettingsFile.ReadInteger('MACRO_CONST','Handle',0);
   If ApplicationHandle<>AppHandle Then
   Begin
     Lib_Macro.MacroMessage(Message_Account,'Baþka bir Macro oturumu açtýðýnýz için,##ilk açtýðýnýz Macro oturumu kapatýlacak !');
     Kapat:=True;
   End;
   SettingsFile.Free;
  Except
  End;
  TimerHandleControl.Enabled:=True;
  If Kapat Then halt;}
end;

procedure TFormMain.TimerLisansKontrolTimer(Sender: TObject);
begin
  TimerLisansKontrol.Enabled:=False;
  TimerLisansKontrol.Enabled:=True;
end;

procedure TFormMain.LabelMuhasebeClick(Sender: TObject);
begin
  FooterMuhasebeClick(Self);
end;

procedure TFormMain.LogoDblClick(Sender: TObject);
begin
  if Macro_Xml[2]='T' then
  Begin
    PanelMuhasebeMenu.Visible:=False;
    ButtonSorgulama.Visible:=False;
    ButtonKullanici.Visible:=False;
    ButtonYedekleme.Visible:=False;
    PanelKisaYol.Height:=39;
  end;
end;

procedure TFormMain.TimerMektupYanipSonsunTimer(Sender: TObject);
begin
   if EmailImage=0 then
   Begin
     ButtonMail.Picture:=ImageMektupBos.Picture;
     ButtonMail.Refresh;
     EmailImage:=1;
   end
   else
   Begin
     ButtonMail.Picture:=ImageMektup.Picture;
     ButtonMail.Refresh;
     EmailImage:=0;
   end;
end;

procedure TFormMain.WebBrowserNavigateError(ASender: TObject;
  const pDisp: IDispatch; var URL, Frame, StatusCode: OleVariant;
  var Cancel: WordBool);
begin
  Cancel:=True;
  ShowMessage('Deneme');
end;

procedure TFormMain.OBitBtn23Click(Sender: TObject);
begin
  ActionAjandaDefteriExecute(Self);
end;

procedure TFormMain.OBitBtn24Click(Sender: TObject);
begin
  ActionSMSIslemleriExecute(Self);
end;

procedure TFormMain.OBitBtn25Click(Sender: TObject);
begin
  If UserRight(UserID,'3910') Then
  Begin
    FormMinimize;
    ShowSaglikNet;
    FormMaximize;
  End;
end;

procedure TFormMain.OBitBtn26Click(Sender: TObject);
begin
  ActionTelefonTakibiExecute(Self);
end;

procedure TFormMain.OBitBtn30Click(Sender: TObject);
begin
  ActionSorgulamalarExecute(Self);
end;

procedure TFormMain.OBitBtn32Click(Sender: TObject);
begin
  ActionCariIslemlerExecute(Self);
end;

procedure TFormMain.OBitBtn33Click(Sender: TObject);
begin
  ActionGelirGiderRaporuExecute(Self);
end;

procedure TFormMain.OBitBtn3Click(Sender: TObject);
begin
  ActionAjandaDefteriExecute(Sender);
end;

procedure TFormMain.OBitBtn4Click(Sender: TObject);
begin
  ActionCariKartlarExecute(Sender);
end;

procedure TFormMain.OBitBtn7Click(Sender: TObject);
begin
  If (Copy(Macro_Xml,1,9)='SaglikNet') Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,PacketName+' Sürümünde randevu defteri paketi bulunmamaktadýr');
    Exit;
  End;

  If UserName='admin' Then
  Begin
    ActionRandevuDefteriExecute(Self);
    Exit;
  end;

  If not ((UserType='Doktor') or (UserType='Personel')) Then
  Begin
    MacroMessage(Message_Attention,'Kullanýcý Detayýnýz Bulunmamaktadýr.#Bu Menüye Hesabý Oluþturulan Doktor veya Personel Girebilir');
    Exit;
  End;

  FormMinimize;
  ShowPlanner('RANDEVU','PERSONEL',now,'none');
  FormMaximize;

end;

procedure TFormMain.OBitBtn8Click(Sender: TObject);
begin
  If (Copy(Macro_Xml,1,9)='SaglikNet') Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,PacketName+' Sürümünde ajanda defteri paketi bulunmamaktadýr');
    Exit;
  End;

  if not ButtonAjanda.Enabled then
  Begin
    MacroMessage(Message_Attention,PacketName+'#Sürümünde ajanda paketi bulunmamaktadýr');
    Exit;
  end;

  If UserName='yonetici' Then
  Begin
    ActionAjandaDefteriExecute(Self);
    Exit;
  end;

  If not ((UserType='Doktor') or (UserType='Personel')) Then
  Begin
    MacroMessage(Message_Attention,'Kullanýcý Detayýnýz Bulunmamaktadýr.#Bu Menüye Hesabý Oluþturulan Doktor veya Personel Girebilir');
    Exit;
  End;

  FormMinimize;
  ShowPlanner('AJANDA','PERSONEL',now,'none');
  FormMaximize;

end;

procedure TFormMain.FooterAnaMenuClick(Sender: TObject);
begin
  PanelAnaMenu.Height:=Self.AnaMenuHeight;
  PanelMuhasebeMenu.Height:=24;
  ImageAnaMenuOff.Visible:=False;
  ImageAnaMenuOn.Visible:=True;
  ImageMuhasebeOff.Visible:=True;
  ImageMuhasebeOn.Visible:=False;
end;

procedure TFormMain.FooterMuhasebeClick(Sender: TObject);
begin
  PanelMuhasebeMenu.Height:=186;
  PanelAnaMenu.Height:=24;
  ImageMuhasebeOff.Visible:=False;
  ImageMuhasebeOn.Visible:=True;
  ImageAnaMenuOff.Visible:=True;
  ImageAnaMenuOn.Visible:=False;
end;

procedure TFormMain.OBitBtn10Click(Sender: TObject);
begin
   FormUserPasswordChange:=TFormUserPasswordChange.Create(Application);
   Try
     FormUserPasswordChange.ShowModal;
   Finally
     FormUserPasswordChange.Free;
   End;
end;

procedure TFormMain.ActionRandevuDefteriExecute(Sender: TObject);
begin
  If (Copy(Macro_Xml,1,9)='SaglikNet') Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,PacketName+' Sürümünde randevu defteri paketi bulunmamaktadýr');
    Exit;
  End;

  If UserRight(UserID,'2000') Then
  Begin
    FormMinimize;
    ShowPlanner('RANDEVU','FULL',now,'none');
    FormMaximize;
  End;
end;

procedure TFormMain.ActionSMSIslemleriExecute(Sender: TObject);
begin
  If (Copy(Macro_Xml,1,9)='SaglikNet') Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,PacketName+' Sürümünde sms paketi bulunmamaktadýr');
    Exit;
  End;

  If not ButtonSMS.Enabled Then Exit;

  If UserRight(UserID,'2300') Then
  Begin
    FormMinimize;
    ShowMesaj;
    FormMaximize;
  End;
end;

procedure TFormMain.ActionSorgulamalarExecute(Sender: TObject);
begin
  If (Copy(Macro_Xml,1,9)='SaglikNet') Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,PacketName+' Sürümünde istatistik paketi bulunmamaktadýr');
    Exit;
  End;

  If not PanelMuhasebeMenu.Visible Then Exit;

  If not ButtonSorgulama.Enabled Then Exit;

  FormMinimize;
  ShowSorgulama;
  FormMaximize;
end;

procedure TFormMain.ActionStokTakibiExecute(Sender: TObject);
begin
  If (Copy(Macro_Xml,1,9)='SaglikNet') Then Exit;

  If not PanelMuhasebeMenu.Visible Then Exit;

  If not ButtonStok.Enabled Then Exit;

  If UserGroupRight(UserID,'3400') Then
  Begin
    FormMinimize;
    ShowStok;
    FormMaximize;
  End;

end;

procedure TFormMain.ActionTelefonTakibiExecute(Sender: TObject);
begin
  If (Copy(Macro_Xml,1,9)='SaglikNet') Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,PacketName+' Sürümünde telefon takibi paketi bulunmamaktadýr');
    Exit;
  End;

  If (Macro_Xml[1]='1') Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,PacketName+' Sürümünde telefon takibi paketi bulunmamaktadýr');
    Exit;
  End;

  If not ButtonTelefonTakibi.Enabled Then Exit;

  If UserRight(UserID,'2200') Then
  Begin
    FormMinimize;
    ShowTelefonTakip;
    FormMaximize;
  End;
end;

procedure TFormMain.ActionYedeklemeExecute(Sender: TObject);
 Var
  Yetkisi : String;
begin
  Yetkisi:='yok';

  If UserRight_NoMessage(UserID,'4200') Then Yetkisi:='1';
  If UserRight_NoMessage(UserID,'4210') Then Yetkisi:='Tam';

  if Yetkisi='yok' then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'Bu menüye giriþ yetkiniz yok !');
    Exit;
  end;

  ShowBackup(Yetkisi,'MYSQL','Normal');
end;

procedure TFormMain.ButtonHakkindaClick(Sender: TObject);
begin
  ShowFormHakkinda;
end;

procedure TFormMain.ButtonMailClick(Sender: TObject);
begin
  If (Copy(Macro_Xml,1,9)='SaglikNet') Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,PacketName+' Sürümünde kullanýcýlar arasý mesajlaþma paketi bulunmamaktadýr');
    Exit;
  end;

  If (Macro_Xml[1]='1') or (Macro_Xml[1]='2') Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,PacketName+' Sürümünde kullanýcýlar arasý mesajlaþma paketi bulunmamaktadýr');
    Exit;
  End;

  FormMail:=TFormMail.Create(Application);
  Try
    FormMail.GelenKutusunuAc;
    FormMail.Left:=FFormX;
    FormMail.Top:=FFormY;
    FormMail.Width:=FFormWidth;
    FormMail.Height:=FFormHeight;
    FormMail.ShowModal;
  finally
    FormMail.Free;
    FormMail:=nil;
  end;
end;

procedure TFormMain.ButtonPersonelClick(Sender: TObject);
begin
  If not PanelMuhasebeMenu.Visible Then Exit;
end;

procedure TFormMain.FormShow(Sender: TObject);
 Var
  ReklamGoster : Boolean;
begin
  FormScreenClient:=TFormScreenClient.Create(Application);
  FormScreenClient.ShowModal;

  FormUserInput:=TFormUserInput.Create(Application);
  Try
    FormUserInput.ShowModal;
  Finally
    FormUserInput.Free;
  end;

  if UserInput then
  Begin
    if not SubelerVar Then
    Begin
      LabelSube.Visible:=False;
      AktifSube_ID:='none';
      AktifSube_Adi:='ÞUBE : MERKEZ';
      FormMain.LabelSube.Caption:=AktifSube_Adi;
      PanelKullanici.Height:=PanelKullanici.Height-LabelSube.Height;
          FormMinimize;

      ShowHastaTakip;
      close;
    end;
  end;

  if not UserInput then
  Begin
    Close;
  end;
end;

procedure TFormMain.ImageAnaMenuOffClick(Sender: TObject);
begin
  FooterAnaMenuClick(Self);
end;

procedure TFormMain.ImageAnaMenuOnClick(Sender: TObject);
begin
  FooterAnaMenuClick(Self);
end;

procedure TFormMain.ImageBakimClick(Sender: TObject);
begin

//'http://www.macrodental.com/tr/Lisans.aspx?id='+Musteri_Kodu;
end;

procedure TFormMain.ImageMuhasebeOnClick(Sender: TObject);
begin
  FooterMuhasebeClick(Self);
end;

procedure TFormMain.KButtonHastaTakipClick(Sender: TObject);
begin
  ActionHastaTakipExecute(Self);
end;

procedure TFormMain.KButtonRandevuClick(Sender: TObject);
begin
  ActionRandevuDefteriExecute(Self);
end;

procedure TFormMain.ActionAjandaDefteriExecute(Sender: TObject);
begin
  If (Copy(Macro_Xml,1,9)='SaglikNet') Then
  Begin
    OBitBtn25Click(Sender);
    Exit;
  End;

  If (Macro_Xml[1]='1') Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,PacketName+' Sürümünde ajanda defteri paketi bulunmamaktadýr');
    Exit;
  End;

  if not ButtonAjanda.Enabled then Exit;

  If UserRight(UserID,'2100') Then
  Begin
    FormMinimize;
    ShowPlanner('AJANDA','FULL',now,'none');
    FormMaximize;
  end;
end;

procedure TFormMain.ActionAyarlarveSabitlerExecute(Sender: TObject);
begin
  If UserRight(UserID,'4100') Then
  Begin
    FormMinimize;
    ShowAyarlar;
    FormMaximize;
  end;
end;

procedure TFormMain.ActionCariIslemlerExecute(Sender: TObject);
begin
  If (Copy(Macro_Xml,1,9)='SaglikNet') Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,PacketName+' Sürümünde Kasa paketi bulunmamaktadýr');
    Exit;
  End;

  If not PanelMuhasebeMenu.Visible Then Exit;

  If not ButtonCariHareket.Enabled Then Exit;

  If UserGroupRight(UserID,'3100') Then
  Begin
    FormMinimize;
    ShowCariHareket;
    FormMaximize;
  End;

end;

procedure TFormMain.ActionCariKartlarExecute(Sender: TObject);
begin
  If (Copy(Macro_Xml,1,9)<>'SaglikNet') Then
  Begin
    If not PanelMuhasebeMenu.Visible Then Exit;
    If not ButtonCariKartlar.Enabled Then Exit;
  End;

  If UserGroupRight(UserID,'3000') Then
  Begin
    FormMinimize;
    ShowCariKartlar;
    FormMaximize;
  End;

end;

procedure TFormMain.ActionDemirbasTakibiExecute(Sender: TObject);
begin
  If (Copy(Macro_Xml,1,9)='SaglikNet') Then Exit;

  If not PanelMuhasebeMenu.Visible Then Exit;

  If not ButtonDemirBas.Enabled Then Exit;

  If UserGroupRight(UserID,'3300') Then
  Begin
    FormMinimize;
    ShowDemirbas;
    FormMaximize;
  End;

end;

procedure TFormMain.ActionHastaTakipExecute(Sender: TObject);
begin
  If UserRight(UserID,'1010') Then
  Begin
    FormMinimize;
    ShowHastaTakip;
    FormMaximize;
  End;
end;

procedure TFormMain.ActionKapatExecute(Sender: TObject);
begin
  Close;
end;

procedure TFormMain.ActionGelirGiderRaporuExecute(Sender: TObject);
begin
  If (Copy(Macro_Xml,1,9)='SaglikNet') Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,PacketName+' Sürümünde Gelir-Gider paketi bulunmamaktadýr');
    Exit;
  End;

  If not PanelMuhasebeMenu.Visible Then Exit;

  If not ButtonKasa.Enabled Then Exit;

  If UserGroupRight(UserID,'3200') Then
  Begin
    FormMinimize;
    ShowKasa;
    FormMaximize;
  End;
end;

procedure TFormMain.ActionKullaniciIslemleriExecute(Sender: TObject);
begin
  If UserRight(UserID,'4000') Then
  Begin
    FormMinimize;
    ShowKullanici;
    FormMaximize;
  end;
end;

procedure TFormMain.ActionKurlarExecute(Sender: TObject);
begin
  If (Copy(Macro_Xml,1,9)='SaglikNet') Then Exit;

  If UserGroupRight(UserID,'3700') Then
  Begin
    ShowKurlar;
  end;
end;

procedure TFormMain.ActionLisansExecute(Sender: TObject);
begin
  _Lib_Form_Aktivasyon:=T_Lib_Form_Aktivasyon.Create(Application);
  Try
    _Lib_Form_Aktivasyon.ShowModal;
  finally
    _Lib_Form_Aktivasyon.Free;
  end;
end;

procedure TFormMain.ActionPortfoyRaporuExecute(Sender: TObject);
begin
  If (Copy(Macro_Xml,1,9)='SaglikNet') Then Exit;

  If not PanelMuhasebeMenu.Visible Then Exit;

  If UserGroupRight(UserID,'3600') Then
  Begin
    ShowPortfoyBakiyeleri;
  End;

end;

end.
