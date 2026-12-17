unit User_Input;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, DB, DBClient, ActnList, ExtCtrls, OCheckBoxNoTab, ComCtrls, StdCtrls,
  Mask, OEdit, Oimage, OLabel, OBitBtn, OPanel, AdvProgressBar;
  
type
  TFormUserInput = class(TOForm)
    TimerGirisYap: TTimer;
    ActionList1: TActionList;
    Esc: TAction;
    Kaydet: TAction;
    TimerShow: TTimer;
    DataSetKullanici: TClientDataSet;
    DataSetKullaniciDetay: TClientDataSet;
    OPanel5: TOPanel;
    PageMenu: TPageControl;
    TabGiris: TTabSheet;
    OPanel11: TOPanel;
    OPanel6: TOPanel;
    OPanel7: TOPanel;
    OPanel8: TOPanel;
    OPanel9: TOPanel;
    OPanel2: TOPanel;
    ButtonSunucu: TOBitBtn;
    ListBaglantiAyari: TListBox;
    SQLText: TListBox;
    PacketControl: TListBox;
    OPanel14: TOPanel;
    LabelSunucu: TOLabel;
    OLabel9: TOLabel;
    OLabel10: TOLabel;
    OPanel21: TOPanel;
    Image2: TImage;
    ButtonPaneli: TOPanel;
    OBitBtn2: TOBitBtn;
    ButtonTamam: TOBitBtn;
    TabBaglaniyor: TTabSheet;
    OPanel4: TOPanel;
    OLabel6: TOLabel;
    TabSunucu: TTabSheet;
    OPanel15: TOPanel;
    OBitBtn3: TOBitBtn;
    ButtonGeri: TOBitBtn;
    OPanel1: TOPanel;
    OPanel3: TOPanel;
    OPanel16: TOPanel;
    Memo: TListBox;
    OPanel12: TOPanel;
    OPanel18: TOPanel;
    Kullanicii: TOEdit;
    OPanel19: TOPanel;
    Parola: TOEdit;
    OPanel20: TOPanel;
    EditSunucu: TOEdit;
    OPanel13: TOPanel;
    OPanel22: TOPanel;
    OPanel23: TOPanel;
    OPanel25: TOPanel;
    EditRaporYoluu: TOEdit;
    OPanel24: TOPanel;
    OPanel26: TOPanel;
    EditResimYolu: TOEdit;
    OPanel27: TOPanel;
    OPanel28: TOPanel;
    CheckResim: TOCheckBoxNoTab;
    OPanel10: TOPanel;
    CheckKeyboard: TOCheckBoxNoTab;
    Oimage1: TOimage;
    OPanel29: TOPanel;
    CheckLocalHost: TOCheckBoxNoTab;
    OPanel17: TOPanel;
    DataSetInstall: TClientDataSet;
    OPanel30: TOPanel;
    ProgressBar: TAdvProgressBar;
    DataSetSube: TClientDataSet;
    procedure KullaniciiExit(Sender: TObject);
    procedure CheckKeyboardClick(Sender: TObject);
    procedure CheckLocalHostClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure ButtonSunucuClick(Sender: TObject);
    procedure EscExecute(Sender: TObject);
    procedure KaydetExecute(Sender: TObject);
    procedure ButtonGeriClick(Sender: TObject);
    procedure ButtonTamamClick(Sender: TObject);
    procedure KullaniciiKeyPress(Sender: TObject; var Key: Char);
    procedure ParolaKeyPress(Sender: TObject; var Key: Char);
    procedure TimerShowTimer(Sender: TObject);
    procedure TimerGirisYapTimer(Sender: TObject);
  private
    { Private declarations }
  public
     SifreSayac : Integer;
     Sunucu : String;
     Procedure VeriTabaniYarat;
     Procedure BaglantiAyarlarlariniGetir;
     Procedure AyarlariKaydet;
     Function CreeateSettingsIniFile:Boolean;
     Procedure GirisYap;
     Procedure GirisButtonu;
    { Public declarations }
  end;

var
  FormUserInput: TFormUserInput;

implementation

 uses
  ShellApi, O_ComponentConst, Lib_CreateSchema, _Lib_Const, Lib_Macro, Lib_MacroDB, DataSets, Main, UserPasswordUpdate, IniFiles,
  ScreenClient, ActiveMoneyChange, _Lib, _Lib_Modules, _Clinic_Register, _Lib_Aktivasyon;

{$R *.dfm}

Procedure TFormUserInput.VeriTabaniYarat;
 Var
  _Install_1 : String;
  _Install_2 : String;
Begin
  CreateSchema('MYSQL');

  DataSetOpen(DataSetInstall,'Select * From VERITABANI_INSTALL');
  _Install_1 := DataSetInstall.FieldByName('_INSTALL').AsString;
  DataSetOpen(DataSetInstall,'Select * From VERITABANI_INSTALL');
  _Install_2 := DataSetInstall.FieldByName('_INSTALL').AsString;

  if _Install_1=_Install_2 then
  Begin
   if (DataSetInstall.RecordCount=0) Or (DataSetInstall.FieldByName('_INSTALL').AsString<>'True') then
    Begin
      Lib_Macro.MacroMessage(Message_Okey,'Otomatik veriler oluþturulacak. Bu iþlem sadece bir kere yapýlacaktýr...');
      ShowBackup('Tam','MYSQL','DefaultData');
      DataSetInstall.Edit;
      DataSetInstall.FieldByName('_INSTALL').AsString:='True';
      DataSetInstall.Post;
      SaveTable(DataSetInstall);
    end;
  end;

end;

Procedure TFormUserInput.AyarlariKaydet;
Begin
//  If PageMenu.ActivePage=TabSunucu Then
  Begin
    ListBaglantiAyari.Items.Clear;
    ListBaglantiAyari.Items.Add(EditSunucu.Text);
    ListBaglantiAyari.Items.Add(Kullanicii.Text);
    if not CheckResim.Checked then ListBaglantiAyari.Items.Add('ShareOff') else ListBaglantiAyari.Items.Add('ShareOn');
    ListBaglantiAyari.Items.Add(EditResimYolu.Text);
    ListBaglantiAyari.Items.Add(EditRaporYoluu.Text);
    if CheckKeyboard.Checked then
    Begin
      ListBaglantiAyari.Items.Add('ScreenKeyboard_On')
    end else
    Begin
     ListBaglantiAyari.Items.Add('ScreenKeyboard_Off');
    end;

    if CheckLocalHost.Checked then
    Begin
      ListBaglantiAyari.Items.Add('localhost_on')
    end else
    Begin
     ListBaglantiAyari.Items.Add('localhost_off');
    end;

    ListBaglantiAyari.Items.SaveToFile(ActivePath+'\Database.ini');
    BaglantiAyarlarlariniGetir;
    PageMenu.ActivePage:=TabGiris;
  end;
end;


Procedure TFormUserInput.BaglantiAyarlarlariniGetir;
Begin
  Try
    Try
      ListBaglantiAyari.Items.LoadFromFile(ActivePath+'\Database.ini');
    Except
      ListBaglantiAyari.Items.Add('');
      ListBaglantiAyari.Items.Add('');
      ListBaglantiAyari.Items.Add('');
      ListBaglantiAyari.Items.Add('');
      ListBaglantiAyari.Items.Add('');
      ListBaglantiAyari.Items.Add('');

      ListBaglantiAyari.Items.Add('');
    End;


    Sunucu:=ListBaglantiAyari.Items[0];
    
    EditSunucu.Text:=Sunucu;

    if ListBaglantiAyari.Items[6]='localhost_on' Then
    Begin
      EditSunucu.Text:='localhost';
      EditSunucu.Enabled:=False;
      CheckLocalHost.Checked:=True;
    end;

    Kullanicii.Text:=ListBaglantiAyari.Items[1];
    if Trim(Kullanicii.Text)='' then Kullanicii.Text:='admin';

    if Trim(ListBaglantiAyari.Items[2])='' Then ListBaglantiAyari.Items[2]:='ShareOn';
    if ListBaglantiAyari.Items[2]='ShareOn' Then CheckResim.Checked:=True;

    EditResimYolu.Text:=ListBaglantiAyari.Items[3];
    if Trim(EditResimYolu.Text)='' then EditResimYolu.Text:='c:\Dental\images';

    EditRaporYoluu.Text:=ListBaglantiAyari.Items[4];
    if Trim(EditRaporYoluu.Text)='' then EditRaporYoluu.Text:='c:\Dental\report';

    Component_TouchPad:=False;
    CheckKeyboard.Checked:=False;

    if Trim(ListBaglantiAyari.Items[5])='' Then ListBaglantiAyari.Items[5]:='ScreenKeyboard_Off';
    if ListBaglantiAyari.Items[5]='ScreenKeyboard_On' then
    Begin
      CheckKeyboard.Checked:=True;
      Component_TouchPad:=True;
    end;
  Except
  End;
End;

procedure TFormUserInput.CheckKeyboardClick(Sender: TObject);
begin
   if CheckKeyboard.Checked then Component_TouchPad:=True else Component_TouchPad:=False;

end;

procedure TFormUserInput.CheckLocalHostClick(Sender: TObject);
begin
  If CheckLocalHost.Checked Then
  Begin
    EditSunucu.Text:='localhost';
    EditSunucu.Enabled:=False;
  end;

  If not CheckLocalHost.Checked Then
  Begin
    EditSunucu.Text:=Sunucu;
    EditSunucu.Enabled:=True;
  end;
end;

Function TFormUserInput.CreeateSettingsIniFile:Boolean;
 Var
  StringList : TStringList;
Begin
 Result:=True;
 Try
   StringList:=TStringList.Create;
   StringList.Add('[MACRO_CONST]');
   StringList.Add('Handle='+IntToStr(AppHandle));
   StringList.Add('ServerIP='+ServerIP);
   StringList.Add('BusinessID='+BusinessID);
   StringList.Add('ActivePath='+ActivePath);
   StringList.Add('ImagePath='+ImagePath);
   StringList.Add('ReportPath='+ReportPath);
   StringList.Add('');
   StringList.Add('ActiveLanguage='+ActiveLanguage);
   StringList.Add('UserID='+UserID);
   StringList.Add('UserName='+UserName);
   StringList.Add('UserType='+UserType);
   StringList.Add('UserPersonnelName='+UserPersonnelName);
   StringList.Add('UserPersonnelID='+UserPersonnelID);
   StringList.Add('');
   StringList.Add('ActiveCustomerID='+AktifHastaID);
   StringList.Add('');
   StringList.Add('XmlText='+Macro_Xml);

   StringList.Add('Product='+ProductName);
   StringList.Add('Version='+ProductLongVersion);
   StringList.Add('Packet='+PacketName);
   StringList.Add('Web='+UreticiWeb);
   StringList.SaveToFile(ActivePath+'\Settings.ini');
   StringList.Free;
 Except
   Lib_Macro.MacroMessage(Message_Attention,'Sistem Hatasý !');
   Result:=False;
 End;

End;




Procedure TFormUserInput.GirisYap;
Begin

  {1-----------------------------------------------------------------------------------------}
  BusinessID:='0';
  UserID:=DataSetKullanici.FieldByName(UserTable_UserID_Field).AsString;
  FormData.DataSetKullanici.Data:=DataSetKullanici.Data;
  DataSetOpen(FormData.DatasetKullaniciYetkileri,'Select * From '+UserAccountTable_Name+' Where '+UserAccountTable_UserID_Field+' = '+Chr(39)+UserID+Chr(39));
  ProgressBar.Position:=ProgressBar.Position+1;
  {------------------------------------------------------------------------------------------}


  {2-----------------------------------------------------------------------------------------}
  DataSetOpen(FormData.DataSetIsyeri,'Select * From '+BusinessTable_Name+' Where '+BusinessTable_BusinessID+' = '+Chr(39)+BusinessID+Chr(39));
  ProgressBar.Position:=ProgressBar.Position+1; //
  {------------------------------------------------------------------------------------------}


  {3---------------------------------------------------------------------------}
  ProgressBar.Position:=ProgressBar.Position+1;
  {------------------------------------------------------------------------------------------}

  {Aktif Kullanýcý Bilgileri Getir-----------------------------------------------------------}
  UserPersonnelName:='';
  UserType:='';

  SubelerVar:=False;
  AktifSube_ID:='none';
  AktifSube_Adi:='ÞUBE : MERKEZ';
  FormMain.LabelSube.Caption:=AktifSube_Adi;


  DataSetOpen(DataSetSube,'SELECT * From SUBELER WHERE SILINDI <> '+Chr(39)+'True'+Chr(39));
  if DataSetSube.RecordCount>0 then
  Begin
    SubelerVar:=True;
    AktifSube_ID:='none';
    AktifSube_Adi:='ÞUBE : TÜMÜ';
    FormMain.LabelSube.Caption:='ÞUBE : TÜMÜ';
  end;


  If UserName='admin' Then
  Begin
    UserType:='';
  End else
  Begin
    UserType:=DataSetKullanici.FieldByName(UserTable_UserType_Field).AsString;

    if SubelerVar And (Trim(DataSetKullanici.FieldByName('SUBE_ID').AsString)<>'') then
    Begin
      DataSetOpen(DataSetSube,'SELECT * From SUBELER WHERE CARI_ID = '+Chr(39)+DataSetKullanici.FieldByName('SUBE_ID').AsString+Chr(39)
                 +' And SILINDI <> '+Chr(39)+'True'+Chr(39));

      If DataSetSube.RecordCount>0 Then
      Begin
        AktifSube_ID:=DataSetKullanici.FieldByName('SUBE_ID').AsString;
        AktifSube_Adi:='ÞUBE : '+DataSetSube.FieldByName('UNVANI').AsString;
        FormMain.LabelSube.Caption:=AktifSube_Adi;
      end;
    end;

    If UserType='Personel' Then
    Begin
      DataSetOpen(DataSetKullaniciDetay,'Select * From KARTPERSONEL Where CARI_ID = '+Chr(39)+DataSetKullanici.FieldByName('HESAPCARIID').AsString+Chr(39));
      If DataSetKullaniciDetay.RecordCount>0 Then
      Begin
        UserPersonnelName:=DataSetKullaniciDetay.FieldByName('UNVANI').AsString;
        UserPersonnelID:=DataSetKullaniciDetay.FieldByName('CARI_ID').AsString;
      End;
    End;

    If UserType='Doktor' Then
    Begin
      DataSetOpen(DataSetKullaniciDetay,'Select * From KARTDOKTOR Where CARI_ID = '+Chr(39)+DataSetKullanici.FieldByName('HESAPCARIID').AsString+Chr(39));
      If DataSetKullaniciDetay.RecordCount>0 Then
      Begin
        UserPersonnelName:=DataSetKullaniciDetay.FieldByName('UNVANI').AsString;
        UserPersonnelID:=DataSetKullaniciDetay.FieldByName('CARI_ID').AsString;
      End;
    End;
    DataSetKullaniciDetay.Close;
  End;
  FormMain.AktifKullaniciTexti.Caption:=UserType+' '+UserPersonnelName;
  If UserPersonnelName='' Then FormMain.AktifKullaniciTexti.Caption:=UserName;
  ProgressBar.Position:=ProgressBar.Position+1; //
  {------------------------------------------------------------------------------------------}


  {Ropor ve Resim yolu Setings---------------------------------------------------------------}
  ReportPath:=ActivePath+'\Report';
  ImagePath:=ActivePath+'\images';
  Try {Son kullanici bilgilerini kaydeder ve resim yolunu dosyadan alir}
    ListBaglantiAyari.Items.LoadFromFile(ActivePath+'\Database.ini');
    ImagePath:=ListBaglantiAyari.Items[3];
    ReportPath:=ListBaglantiAyari.Items[4];
    if Macro_Xml[1]='1' Then ImagePath:=ActivePath+'\Images';
    if ListBaglantiAyari.Items[2]<>'ShareOn' then
    Begin
     ImagePath:='none';
     ReportPath:='none';
    end;
    ListBaglantiAyari.Items[1]:=UserName;
    If UserName<>'macrodental' Then ListBaglantiAyari.Items.SaveToFile(ActivePath+'\Database.ini');
  Except
  End;
  ProgressBar.Position:=ProgressBar.Position+1;
  Try FormData.ImageLogo.Picture.LoadFromFile(ImagePath+'\Logo.Bmp'); Except End;
  {------------------------------------------------------------------------------------------}


  {Kullanýcý Kullanim Suresi Kontrolu---------------------------------------------------------}
  If (UserName<>'admin') AND (DataSetKullanici.FieldByName(UserTable_UserTimeOutCheck_Field).AsString='True') Then
  Begin
     If Date>=StrToDate(DataSetKullanici.FieldByName(UserTable_UserTiemOutDate_Field).AsString) Then
     Begin
        Lib_MacroDB.SendSQL('Update '+UserTable_Name+' Set '+UserTable_UserLock_Field+' = '+Chr(39)+'True'+Chr(39)+
                           ' Where '+UserTable_UserName_Field+' = '+Chr(39)+UserName+Chr(39));
        Lib_Macro.MacroMessage(Message_Attention,'Hesabýnýz süreli þekilde oluþturulmuþ##Hesabýnýzýn kullaným süresi dolmuþtur...');
        Exit;
     End;
  End;
  ProgressBar.Position:=ProgressBar.Position+1;
  {------------------------------------------------------------------------------------------}


  {Kullanýcý Giriþ Logunu kaydet-------------------------------------------------------------}
  {Veri.SQL.CommandText:='Insert Into KULLANICILOG (ROWNO,KULLANICIADI,ADI,SOYADI,EMAIL,GIRISTARIHI,GIRISSAATI) '
                        +'Values('
                        +Chr(39)+BosNumaraAl+Chr(39)+','
                        +Chr(39)+DataSetKullanici.FieldByName('KULLANICIADI').AsString+Chr(39)+','
                        +Chr(39)+DataSetKullanici.FieldByName('ADI').AsString+Chr(39)+','
                        +Chr(39)+DataSetKullanici.FieldByName('SOYADI').AsString+Chr(39)+','
                        +Chr(39)+DataSetKullanici.FieldByName('EMAIL').AsString+Chr(39)+','
                        +Chr(39)+TarihToStr(DateToStr(Date))+Chr(39)+','
                        +Chr(39)+TimeToStr(Time)+Chr(39)+')';
   Try
     Veri.SQL.ExecSQL(True);
   Except
   End;}
   ProgressBar.Position:=ProgressBar.Position+1;
  {------------------------------------------------------------------------------------------}


  {------------------------------------------------------------------------------------------}
  DataSetOpen(FormData.DataSetKur,'Select * From KUR WHERE ROWNO = '+Chr(39)+'0'+Chr(39));
  If Trim(FormData.DataSetKur.FieldByName('AKTIFPARABIRIMI').AsString)='' Then
  Begin
    FormAktifParaBirimiDegistir:=TFormAktifParaBirimiDegistir.Create(Application);
    Try

      FormAktifParaBirimiDegistir.ShowModal;
    finally
      FormAktifParaBirimiDegistir.Free;
    end;
  End;
  ActiveMoney:=FormData.DataSetKur.FieldByName('AKTIFPARABIRIMI').AsString;
  ProgressBar.Position:=ProgressBar.Position+1; //
  {------------------------------------------------------------------------------------------}


  {------------------------------------------------------------------------------------------}
  _Lib_Modules.CreateTedavi;
  ProgressBar.Position:=ProgressBar.Position+1;
  {------------------------------------------------------------------------------------------}

  UserInput:=True; {Giris yapilmasi uygun}

  If not CreeateSettingsIniFile Then UserInput:=False;

  Lib_Macro.MacroSoundPlay('Intro.Wav');

  {ShellExecute(Handle,
               nil,
               'http://www.macrodental.com.tr',
                nil,
                nil,
                SW_HIDE);  }


  Close;

End;

Procedure TFormUserInput.GirisButtonu;

  Procedure SifreGuncellettir;
  Begin
    Try
      FormUserPasswordUpdate:=TFormUserPasswordUpdate.Create(Application);
      FormUserPasswordUpdate.ShowModal;
      Parola.Text:='';
    Finally
      FormUserPasswordUpdate.Free;
    End;
  End;

begin
  ServerIP:=EditSunucu.Text;
  If ServerIP='Bu Bilgisayar' Then ServerIP:='localhost';
  If UserName<>Kullanicii.Text Then
  Begin
     SifreSayac:=0;
     UserName:=Kullanicii.Text;
  End;
  ProgressBar.Position:=ProgressBar.Position+1;


  Lib_MacroDB.DataBaseCreate(ServerIP,'macrodental','root','ozeratamasterkey');
  If Lib_MacroDB.DataBaseConnect Then
  Begin
    ProgressBar.Position:=ProgressBar.Position+1;
    VeriTabaniYarat;
    if (UserName='admin') Then
    Begin
      DataSetOpen(DataSetKullanici,'Select * From '+UserTable_Name+' Where '
                                  +UserTable_UserName_Field+' = '+Chr(39)+UserName+Chr(39));
      If (DataSetKullanici.RecordCount=0) then
      Begin
        SifreGuncellettir;
        Exit;
      End;
    end;
    DataSetOpen(DataSetKullanici,'Select * From '+UserTable_Name+' Where '
                  +UserTable_UserName_Field+' = '+Chr(39)+UserName+Chr(39)
                  +' AND '+UserTabl_Password_Field+' = '+Chr(39)+Parola.Text+Chr(39));
    ProgressBar.Position:=ProgressBar.Position+1;
    If (DataSetKullanici.RecordCount=0) Then
    Begin
      If Kullanicii.Text<>'admin' Then
      Begin
        Inc(SifreSayac);
        If SifreSayac>=3 Then
        Begin
           Lib_MacroDB.SendSQL('Update '+UserTable_Name+' Set '
                       +UserTable_UserLock_Field+' = '+Chr(39)+'True'+Chr(39)
                       +' Where '+UserTable_UserName_Field+' = '+Chr(39)+UserName+Chr(39));
           Lib_Macro.MacroMessage(Message_Attention,'Kullanýcý Hesabýnýz Kilitlenmiþtir !#Þifreyi 3 kere yanlýþ girdiniz!');
           UserInput:=False;
           Close;
           Exit;
        End;
      end;
      Lib_Macro.MacroMessage(Message_Attention,'Kullanýcý adý veya parola yanlýþ !');
    End;
    If (DataSetKullanici.RecordCount>0) Then
    Begin
      GirisYap;
    End;
  End else
  Begin
     Lib_Macro.MacroMessage(Message_Attention,'Ana bilgisayar ile baðlantý kurulamadý !');
  End;

End;


procedure TFormUserInput.FormActivate(Sender: TObject);
Begin
  TimerShow.Enabled:=True;
end;

procedure TFormUserInput.FormShow(Sender: TObject);
 Var
  Sayac : Integer;
begin

  Memo.Items.Clear;
  Memo.Items.Add('[MACRO_CONST]');
  Memo.Items.Add('Handle='+IntToStr(Application.Handle));
  Memo.Items.SaveToFile(ActivePath+'\Settings.ini');

  PageMenu.ActivePage:=TabGiris;

  BaglantiAyarlarlariniGetir;

  UserInput:=False;
  SifreSayac:=0;
  ActiveControl:=Parola;

end;

procedure TFormUserInput.ButtonSunucuClick(Sender: TObject);
begin
  BaglantiAyarlarlariniGetir;
  PageMenu.ActivePage:= TabSunucu;
  ActiveControl:=nil;
end;

procedure TFormUserInput.EscExecute(Sender: TObject);
begin
  If PageMenu.ActivePage=TabSunucu Then ButtonGeriClick(Self) else If PageMenu.ActivePage=TabBaglaniyor Then Exit else

  UserInput:=False;
  Close;
end;

procedure TFormUserInput.KaydetExecute(Sender: TObject);
begin
  AyarlariKaydet;
end;

procedure TFormUserInput.ButtonGeriClick(Sender: TObject);
begin
  BaglantiAyarlarlariniGetir;
  PageMenu.ActivePage:=TabGiris;
end;

procedure TFormUserInput.ButtonTamamClick(Sender: TObject);
begin
  AyarlariKaydet;
  ProgressBar.Max:=17;
  ProgressBar.Position:=0;
  PageMenu.ActivePage:=TabBaglaniyor;
  TimerGirisYap.Enabled:=True;
end;

procedure TFormUserInput.KullaniciiExit(Sender: TObject);
begin
  Parola.MacroEditStyle:=Macro_esInteger;
  
  if Kullanicii.Text='macrodental' then
  Begin
    Parola.MacroEditStyle:=Macro_esNormal;
  end;
end;

procedure TFormUserInput.KullaniciiKeyPress(Sender: TObject;
  var Key: Char);
  Var St : String;
begin
  St:=Key;
  Key:=LowerCase(St)[1];

  if (Key='þ') Or (Key='Þ') then Key:='s';
  if (Key='ý') Or (Key='Ý') then Key:='i';
  if (Key='ð') Or (Key='Ð') then Key:='g';
  if (Key='ü') Or (Key='Ü') then Key:='u';
  if (Key='ç') Or (Key='Ç') then Key:='c';
  if (Key='ö') Or (Key='Ö') then Key:='o';


end;

procedure TFormUserInput.ParolaKeyPress(Sender: TObject; var Key: Char);
begin
  If Key=Chr(13) Then
  Begin
    Key:=Chr(0);
    ButtonTamamClick(Self);
    Exit;
  End;
end;

procedure TFormUserInput.TimerShowTimer(Sender: TObject);
begin
   AlphaBlendValue:=AlphaBlendValue+20;
   If AlphaBlendValue>220 Then
   Begin
      TimerShow.Enabled:=False;
      AlphaBlendValue:=255;
      Sleep(20);
      AlphaBlend:=False;
   End;
end;

procedure TFormUserInput.TimerGirisYapTimer(Sender: TObject);
begin
  TimerGirisYap.Enabled:=False;
  ProgressBar.Max:=13;
  GirisButtonu;
  PageMenu.ActivePage:=TabGiris;
end;

end.
