unit Lib_HastaTakip_HastaTakibi;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, JPEG, ImgList, ExtCtrls, ExtDlgs, DB, ActnList, XPStyleActnCtrls,
  ActnMan, DBClient, Oimage, Grids, DBGrids, ODBGrid, StdCtrls, DBCtrls, Mask,
  AdvCircularProgress, OLabel, OBitBtn, OPanel, ODBtext;
type
  TLib_HastaTakip_FormHastaTakibi = class(TOForm)
    DataSetEtiket: TClientDataSet;
    DataSourceKartHasta: TDataSource;
    DataSetKartHastai: TClientDataSet;
    OpenResim: TOpenPictureDialog;
    DataSetReferans: TClientDataSet;
    DataSet: TClientDataSet;
    TimerListe: TTimer;
    TimerTumListe: TTimer;
    DataSourceHastaListesi: TDataSource;
    DataSetKur: TClientDataSet;
    DataSetKlinik: TClientDataSet;
    Imeges: TImageList;
    DataSetHastaListesi: TClientDataSet;
    TimerAktifHastaGetir: TTimer;
    DataSetDoktor: TClientDataSet;
    OPanel5: TOPanel;
    OPanel42: TOPanel;
    OPanel6: TOPanel;
    OPanel11: TOPanel;
    OPanel7: TOPanel;
    OPanel85: TOPanel;
    OBitBtn1: TOBitBtn;
    ImageBos: TImage;
    ImageLogo: TImage;
    MemoActiveCustomer: TListBox;
    OPanel9: TOPanel;
    PanelTakip: TOPanel;
    OPanel52: TOPanel;
    Menu2: TOBitBtn;
    Menu3: TOBitBtn;
    MenuHesap: TOBitBtn;
    Menu5: TOBitBtn;
    Menu6: TOBitBtn;
    Menu4: TOBitBtn;
    Menu1: TOBitBtn;
    ButtonAileGrubu: TOBitBtn;
    OBitBtn4: TOBitBtn;
    Image8: TImage;
    Image10: TImage;
    Image12: TImage;
    Image15: TImage;
    Image17: TImage;
    Image18: TImage;
    Image19: TImage;
    Image20: TImage;
    Image6: TImage;
    OBitBtn3: TOBitBtn;
    OPanel20: TOPanel;
    OPanel4: TOPanel;
    AdvCircularProgress1: TAdvCircularProgress;
    PanelDetay: TOPanel;
    PanelHastaKarti: TOPanel;
    PanelHastaBilgileri: TOPanel;
    OPanel45: TOPanel;
    OPanel25: TOPanel;
    OPanel3: TOPanel;
    OPanel17: TOPanel;
    OPanel33: TOPanel;
    OPanel34: TOPanel;
    PanelSeperator: TOPanel;
    PanelResim: TOPanel;
    OPanel15: TOPanel;
    OPanel16: TOPanel;
    HastaResim: TImage;
    OPanel19: TOPanel;
    OPanel18: TOPanel;
    OPanel77: TOPanel;
    BarListe: TAdvCircularProgress;
    OPanel38: TOPanel;
    PanelListe: TOPanel;
    PanelListee: TOPanel;
    GridHastaListesi: TODBGrid;
    OPanel80: TOPanel;
    LabelToplamSayi: TLabel;
    Oimage4: TOimage;
    Label1: TLabel;
    OPanel12: TOPanel;
    ImageDoktor1: TImage;
    OPanel13: TOPanel;
    OPanel66: TOPanel;
    OBitBtn5: TOBitBtn;
    Image24: TImage;
    OBitBtn6: TOBitBtn;
    Image25: TImage;
    OBitBtn7: TOBitBtn;
    Image26: TImage;
    OBitBtn8: TOBitBtn;
    Image27: TImage;
    OBitBtn9: TOBitBtn;
    OBitBtn18: TOBitBtn;
    Image28: TImage;
    OBitBtn19: TOBitBtn;
    Image29: TImage;
    ButtonEtiket: TOBitBtn;
    OBitBtn21: TOBitBtn;
    Image33: TImage;
    Image1: TImage;
    Image7: TImage;
    Bos2: TOPanel;
    OPanel8: TOPanel;
    OPanel1: TOPanel;
    OPanel55: TOPanel;
    OPanel54: TOPanel;
    OPanel56: TOPanel;
    OPanel57: TOPanel;
    OPanel60: TOPanel;
    OPanel68: TOPanel;
    OPanel69: TOPanel;
    OPanel76: TOPanel;
    OPanel78: TOPanel;
    OPanel79: TOPanel;
    OPanel81: TOPanel;
    OPanel82: TOPanel;
    OPanel73: TOPanel;
    OPanel75: TOPanel;
    ODBtext1: TODBtext;
    OPanel35: TOPanel;
    ODBtext2: TODBtext;
    OPanel41: TOPanel;
    ODBtext3: TODBtext;
    OPanel44: TOPanel;
    ODBtext4: TODBtext;
    OPanel53: TOPanel;
    ODBtext5: TODBtext;
    OPanel59: TOPanel;
    ODBtext6: TODBtext;
    OPanel63: TOPanel;
    ODBtext7: TODBtext;
    OPanel67: TOPanel;
    ODBtext8: TODBtext;
    OPanel87: TOPanel;
    ODBtext9: TODBtext;
    OPanel150: TOPanel;
    OPanel155: TOPanel;
    EditDoktoru: TOLabel;
    OPanel71: TOPanel;
    OPanel14: TOPanel;
    OPanel21: TOPanel;
    OPanel36: TOPanel;
    OPanel43: TOPanel;
    OPanel50: TOPanel;
    OPanel58: TOPanel;
    OPanel61: TOPanel;
    OPanel65: TOPanel;
    OPanel84: TOPanel;
    OPanel86: TOPanel;
    OPanel88: TOPanel;
    OPanel89: TOPanel;
    OPanel90: TOPanel;
    OPanel91: TOPanel;
    OPanel92: TOPanel;
    ODBtext12: TODBtext;
    OPanel93: TOPanel;
    ODBtext13: TODBtext;
    OPanel94: TOPanel;
    ODBtext14: TODBtext;
    OPanel95: TOPanel;
    ODBtext15: TODBtext;
    OPanel96: TOPanel;
    ODBtext16: TODBtext;
    OPanel97: TOPanel;
    ODBtext17: TODBtext;
    OPanel98: TOPanel;
    ODBtext18: TODBtext;
    OPanel100: TOPanel;
    ODBtext20: TODBtext;
    OPanel99: TOPanel;
    ODBtext19: TODBtext;
    OLabel1: TOLabel;
    OLabel2: TOLabel;
    OLabel3: TOLabel;
    OLabel4: TOLabel;
    OLabel5: TOLabel;
    OLabel6: TOLabel;
    OLabel7: TOLabel;
    OLabel8: TOLabel;
    OLabel9: TOLabel;
    OLabel10: TOLabel;
    OLabel11: TOLabel;
    OLabel12: TOLabel;
    OLabel13: TOLabel;
    OLabel14: TOLabel;
    OLabel15: TOLabel;
    OLabel16: TOLabel;
    OLabel17: TOLabel;
    OLabel18: TOLabel;
    OLabel19: TOLabel;
    OLabel20: TOLabel;
    EditReferansii: TOLabel;
    OLabel21: TOLabel;
    ActionList1: TActionList;
    ActionTedavi: TAction;
    ActionHesabi: TAction;
    ActionDurumu: TAction;
    ActionKontrol: TAction;
    ActionLab: TAction;
    ActionGoruntu: TAction;
    ActionRecete: TAction;
    ActionAnamnez: TAction;
    ActionAileGrup: TAction;
    ActionYeni: TAction;
    ActionDuzelt: TAction;
    ActionSill: TAction;
    ActionHastaBul: TAction;
    ActionTumu: TAction;
    ActionYazdirr: TAction;
    ActionSablonn: TAction;
    ActionEtiket: TAction;
    ActionEsc: TAction;
    ActionGonderdigiHas: TAction;
    ButtonKurtar: TOLabel;
    DataSetDosyaNoFormat: TClientDataSet;
    EditDosyaNo: TOLabel;
    DataSetKurum: TClientDataSet;
    Image2: TImage;
    OBitBtn2: TOBitBtn;
    ActionRandevulari: TAction;
    ButtonTedavi: TOBitBtn;
    ActionTedavi2: TAction;
    Bos1: TImage;
    Bos3: TImage;
    OPanel2: TOPanel;
    Report_DataSetKartHasta: TClientDataSet;
    LabelUyari: TLabel;
    TimerUyari: TTimer;
    DataSetBakiye: TClientDataSet;
    DataSetBakiye_SUM: TFloatField;
    DataSetBakiye_MONEY: TStringField;
    DataSetBorc: TClientDataSet;
    DataSetOdeme: TClientDataSet;
    PanelTakipBosluk: TOPanel;
    procedure TimerUyariTimer(Sender: TObject);
    procedure ActionTedavi2Execute(Sender: TObject);
    procedure ActionRandevulariExecute(Sender: TObject);
    procedure ActionGonderdigiHasExecute(Sender: TObject);
    procedure ActionEscExecute(Sender: TObject);
    procedure ActionSablonnExecute(Sender: TObject);
    procedure ActionYazdirrExecute(Sender: TObject);
    procedure ActionTumuExecute(Sender: TObject);
    procedure ActionHastaBulExecute(Sender: TObject);
    procedure ActionSillExecute(Sender: TObject);
    procedure ActionDuzeltExecute(Sender: TObject);
    procedure ActionYeniExecute(Sender: TObject);
    procedure ActionAileGrupExecute(Sender: TObject);
    procedure ActionAnamnezExecute(Sender: TObject);
    procedure ActionReceteExecute(Sender: TObject);
    procedure ActionGoruntuExecute(Sender: TObject);
    procedure ActionLabExecute(Sender: TObject);
    procedure ActionKontrolExecute(Sender: TObject);
    procedure ActionDurumuExecute(Sender: TObject);
    procedure ActionHesabiExecute(Sender: TObject);
    procedure ActionTedaviExecute(Sender: TObject);
    procedure ButtonKurtarClick(Sender: TObject);
    procedure OPanel38Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure OPanel25Click(Sender: TObject);
    procedure EditReferansiiClick(Sender: TObject);
    procedure OPanel3Click(Sender: TObject);
    procedure Label2Click(Sender: TObject);
    procedure TimerAktifHastaGetirTimer(Sender: TObject);
    procedure GridHastaListesiTitleClick(Column: TColumn);
    procedure GridHastaListesiCellClick(Column: TColumn);
    procedure OBitBtn1Click(Sender: TObject);
    procedure GridHastaListesiKeyPress(Sender: TObject; var Key: Char);
    procedure TimerTumListeTimer(Sender: TObject);
    procedure TimerListeTimer(Sender: TObject);
    procedure ButtonKapatClick(Sender: TObject);
  private
    { Private declarations }
  public
    HASTADOKTORU : String;
    TARIFEADI : String;
    TARIFETUTAR : String;
    TARIFEKDV   : String;
    TARIFEPARABIRIMI : String;
    INDIRIMORANI : String;
    _DosyaNoFormat : String;
    _RiskTutari : Double;
    Procedure DetayGoster;
    Function AktifHastaSecilimi : Boolean;
    Procedure AktifHastaSec(Doktor:String;HastaAdi:String;HastaSoyadi:String;HastaID:String;Tarife:String;Indirim:String);
    Procedure AktifHastaGetir;
    Procedure ReferansGoster;

    { Public declarations }
  end;

var
  Lib_HastaTakip_FormHastaTakibi: TLib_HastaTakip_FormHastaTakibi;

implementation

uses _Lib_Const, Lib_MacroDB, Lib_HastaTakip_AileGurubu, Lib_HastaTakip_Anemnez,
 Lib_HastaTakip_Takip, Lib_HastaTakip_Hatirlat,
     Lib_HastaTakip_Recete, Lib_HastaTakip_GonderdigiReferansala, Lib_HastaTakip_HastaKarti, Lib_HastaTakip_EtiketBas,
  Lib_HastaTakip_Randevulari, Lib_HastaTakip_Kontroller, Lib_Macro, _Libs_Search,
  Lib_MacroReport, _Lib_RightCode, Lib_HastaTakip_Bekleyiniz,
   _Lib_Modules, Lib_HastaTakip_HastaHesabi;

{$R *.dfm}


Procedure TLib_HastaTakip_FormHastaTakibi.DetayGoster;
Begin
  If not DataSetHastaListesi.Active Then Exit;
  If DataSetHastaListesi.RecordCount=0 Then Exit;
  AktifHastaID:=DataSetHastaListesi.FieldByName('HASTA_ID').AsString;
  PanelDetay.Visible:=False;
  TimerAktifHastaGetir.Enabled:=True;
end;



Procedure TLib_HastaTakip_FormHastaTakibi.AktifHastaSec(Doktor:String;HastaAdi:String;HastaSoyadi:String;HastaID:String;Tarife:String;Indirim:String);
 Var
  IndirimOranii : Integer;
  TarifeIndex   : String;
  TarifeIndex_ : Integer;
Begin

   if Tarife='K' then
   Begin
     DataSetOpen(DataSetKurum,'Select * from KARTANLASMALIKURUM where CARI_ID ='+
                      Chr(39)+DataSetKartHastai.FieldByName('KURUMREFERANSI').AsString+Chr(39));

      Tarife:=DataSetKurum.FieldByName('UCRETTARIFESI').AsString ;

   end;

   TarifeIndex:='1';

   Try If Trim(Tarife)<>'' Then TarifeIndex_:=StrToInt(Trim(Tarife)); TarifeIndex:=IntToStr(TarifeIndex_); Except End;

   HASTADOKTORU:=Doktor;
   AktifHastaAdi:=HastaAdi;
   AktifHastaSoyadi:=HastaSoyadi;

   TARIFEADI := 'TARIFE'+TarifeIndex;
   TARIFETUTAR := 'TUTAR'+TarifeIndex;
   TARIFEKDV   := 'KDV'+TarifeIndex;
   TARIFEPARABIRIMI := 'PARABIRIMI'+TarifeIndex;

   Try If (StrToInt(Tarife)<1) or (StrToInt(Tarife)>20) Then Tarife:=''; Except end;
   If Tarife='' Then
   Begin
     TARIFEADI:='TARIFE1';
     TARIFETUTAR := 'TUTAR1';
     TARIFEKDV   := 'KDV1';
     TARIFEPARABIRIMI := 'PARABIRIMI1';
   End;

   Try
     IndirimOranii:=StrToInt(Indirim);
   Except
     IndirimOranii:=0;
   End;
   INDIRIMORANI:=IntToStr(IndirimOranii);
End;


Function TLib_HastaTakip_FormHastaTakibi.AktifHastaSecilimi : Boolean;
Begin

  Result:=True;
  If not DataSetKartHastai.Active Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'Öncelikle Aktif Hasta Seçmelisiniz !');
    Result:=False;
    exit;
  End;

  If DataSetKartHastai.RecordCount=0 Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'Öncelikle Aktif Hasta Seçmelisiniz !');
    Result:=False;
    Exit;
  End;

end;


Procedure TLib_HastaTakip_FormHastaTakibi.ReferansGoster;
Begin
   If not DataSetKartHastai.Active Then Exit;
   HastaDetayiGoster(DataSetKartHastai.FieldByName('REFERANSI').AsString);
end;

procedure TLib_HastaTakip_FormHastaTakibi.ActionGonderdigiHasExecute(Sender: TObject);
begin
exit;

  If Copy(Macro_Xml,1,9)='SaglikNet' Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'SAÐLIK NET Paketinde bulunmamaktadýr');
    Exit;
  end;

  If not AktifHastaSecilimi Then Exit;

  Try
    FreeAndNil(Lib_HastaTakip_FormGonderdigiReferanslar);
    Lib_HastaTakip_FormGonderdigiReferanslar:=TLib_HastaTakip_FormGonderdigiReferanslar.Create(Application);
    Lib_HastaTakip_FormGonderdigiReferanslar.HastaAdi.Caption:=AktifHastaAdi+' '+AktifHastaSoyadi;
    Lib_HastaTakip_FormGonderdigiReferanslar.ShowModal;
  finally
    FreeAndNil(Lib_HastaTakip_FormGonderdigiReferanslar);
  end;
end;

procedure TLib_HastaTakip_FormHastaTakibi.ActionAileGrupExecute(
  Sender: TObject);
 Var
  AILEGURUBU : String;
begin
exit;

  If Copy(Macro_Xml,1,9)='SaglikNet' Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'SAÐLIK NET Paketinde bulunmamaktadýr');
    Exit;
  end;

  If not AktifHastaSecilimi Then Exit;

  Try
    FreeAndNil(Lib_HastaTakip_FormAileGurubu);
    Lib_HastaTakip_FormAileGurubu:=TLib_HastaTakip_FormAileGurubu.Create(Application);

    AILEGURUBU:=DataSetKartHastai.FieldByName('AILEGURUBU').AsString;
    DataSetOpen(Lib_HastaTakip_FormAileGurubu.DataSetAileGurubu,'SELECT * From KARTHASTA WHERE AILEGURUBU = '+Chr(39)+AILEGURUBU+Chr(39));
    Lib_HastaTakip_FormAileGurubu.AileGurubuID.Caption:=AileGurubu;
    Lib_HastaTakip_FormAileGurubu.Hasta.Caption:=DataSetKartHastai.FieldByName('UNVANI').AsString;
    Lib_HastaTakip_FormAileGurubu.PanelTool.Visible:=True;

    Lib_HastaTakip_FormAileGurubu.ShowModal;
  finally
    FreeAndNil(Lib_HastaTakip_FormAileGurubu);
  end;

end;

procedure TLib_HastaTakip_FormHastaTakibi.ActionAnamnezExecute(Sender: TObject);
begin
exit;

  If not AktifHastaSecilimi Then Exit;

  ShowAnemnez;
end;

procedure TLib_HastaTakip_FormHastaTakibi.ActionDurumuExecute(Sender: TObject);
 Var
  Sayac : Integer;
begin
exit;

  If Copy(Macro_Xml,1,9)='SaglikNet' Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'SAÐLIK NET Paketinde bulunmamaktadýr');
    Exit;
  end;

  If not AktifHastaSecilimi Then Exit;

  If not UserRight(UserID,YetkiKodTedaviDurumu) Then Exit;

  ActiveControl:=nil;
  FormKapanisModu:='Iptal';

  Try
    FreeAndNil(Lib_HastaTakip_FormTakip);
    Lib_HastaTakip_FormTakip:=TLib_HastaTakip_FormTakip.Create(Application);

    Lib_HastaTakip_FormTakip.LabelBaslik.Caption:=AktifHastaAdi+' '+AktifHastaSoyadi;

    Lib_HastaTakip_FormTakip.ShowModal;
  finally
    FreeAndNil(Lib_HastaTakip_FormTakip);
  end;

  ActiveControl:=GridHastaListesi;

  If not Lib_HastaTakip_FormHastaTakibi.DataSetHastaListesi.Active Then Exit;

  if FormKapanisModu='Tamam' then
  Begin
    AktifHastaGetir;
    If DataSetHastaListesi.Locate('HASTA_ID',AktifHastaID,[loCaseInsensitive]) Then
    Begin
      DataSetHastaListesi.Edit;
      for Sayac := 1 to DataSetKartHastai.FieldCount - 1 do
      Begin
        DataSetHastaListesi.Fields[Sayac].Value:=DataSetKartHastai.Fields[Sayac].Value;
      end;
      DataSetHastaListesi.Post;
    end;
  end;

end;

procedure TLib_HastaTakip_FormHastaTakibi.ActionDuzeltExecute(Sender: TObject);
  Var
   Sayac:Integer;
begin
   If not UserRight_Update(UserID, YetkiKodHastaKartlari) then Exit;

   If not DataSetKartHastai.Active Then
   Begin
      Lib_Macro.MacroMessage(Message_Attention,'Öncelikle Aktif Hasta Seçmelisiniz !');
      Exit;
   End;

   If DataSetKartHastai.RecordCount=0 Then
   Begin
      Lib_Macro.MacroMessage(Message_Attention,'Öncelikle Aktif Hasta Seçmelisiniz !');
      Exit;
   End;

   ActiveControl:=nil;

   Try
     FreeAndNil(Lib_HastaTakip_FormHastaKarti);
     Application.CreateForm(TLib_HastaTakip_FormHastaKarti, Lib_HastaTakip_FormHastaKarti);

     Lib_HastaTakip_FormHastaKarti.HastaID:=DataSetKartHastai.FieldByName('HASTA_ID').AsString;
     Lib_HastaTakip_FormHastaKarti.GeciciAdi:=DataSetKartHastai.FieldByName('ADI').AsString;
     Lib_HastaTakip_FormHastaKarti.GeciciTc:=DataSetKartHastai.FieldByName('TCNO').AsString;
     Lib_HastaTakip_FormHastaKarti.GeciciSoyAd:=DataSetKartHastai.FieldByName('SOYADI').AsString;
     KayitModu:='Duzelt';

     Lib_HastaTakip_FormHastaKarti.ShowModal;
     AktifHastaID := Lib_HastaTakip_FormHastaKarti.HastaID;
   finally
     FreeAndNil(Lib_HastaTakip_FormHastaKarti);
   end;

   ActiveControl:=GridHastaListesi;
   if FormKapanisModu='Tamam' then
   Begin
     AktifHastaGetir;
     If not Lib_HastaTakip_FormHastaTakibi.DataSetHastaListesi.Active Then DataSetOpen(DataSetHastaListesi,'SELECT * From KARTHASTA WHERE HASTA_ID = '+Chr(39)+'0'+Chr(39));
     If DataSetHastaListesi.Locate('HASTA_ID',DataSetKartHastai.FieldByName('HASTA_ID').AsString,[loCaseInsensitive]) Then
     Begin
       DataSetHastaListesi.Edit;
       for Sayac := 1 to DataSetKartHastai.FieldCount - 1 do
       Begin
         DataSetHastaListesi.Fields[Sayac].Value:=DataSetKartHastai.Fields[Sayac].Value;
       end;
       DataSetHastaListesi.Post;
     end;
   end;

end;

procedure TLib_HastaTakip_FormHastaTakibi.ActionEscExecute(Sender: TObject);
begin
   close;

end;

procedure TLib_HastaTakip_FormHastaTakibi.ActionGoruntuExecute(Sender: TObject);
begin
exit;

  If not AktifHastaSecilimi Then Exit;

  ShowGoruntuler;
end;

procedure TLib_HastaTakip_FormHastaTakibi.ActionHastaBulExecute(
  Sender: TObject);
begin
  ActiveControl:=nil;

  If HastaBul('1',DataSetHastaListesi) Then
  Begin
     LabelToplamSayi.Caption:='Listelenen Hasta Sayýsý : '+IntToStr(DataSetHastaListesi.RecordCount);
     BarListe.Enabled:=True;
     PanelListe.Visible:=False;
     TimerListe.Enabled:=True;
  end else ActiveControl:=GridHastaListesi;

end;

procedure TLib_HastaTakip_FormHastaTakibi.ActionHesabiExecute(Sender: TObject);
begin

exit;
  if Not MenuHesap.Visible then Exit;

  If not AktifHastaSecilimi Then Exit;

  If not UserRight(UserID, YetkiKodHastaHesabi) Then Exit;

  _Lib_Modules.ShowHastaHesabi(AktifHastaID, AktifHastaAdi, AktifHastaSoyadi);
end;

procedure TLib_HastaTakip_FormHastaTakibi.ActionKontrolExecute(Sender: TObject);
begin
exit;

  If Copy(Macro_Xml,1,9)='SaglikNet' Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'SAÐLIK NET Paketinde bulunmamaktadýr');
    Exit;
  end;

  If not AktifHastaSecilimi Then Exit;

  If not UserRight(UserID,YetkiKodKontroller) Then Exit;

  Lib_HastaTakip_FormKontroller:=TLib_HastaTakip_FormKontroller.Create(Application);
  Try
    Lib_HastaTakip_FormKontroller.LabelHastaAdi.Caption:=AktifHastaAdi+' '+AktifHastaSoyadi;
    Lib_HastaTakip_FormKontroller.DataSetKlinik:= DataSetKlinik;
    Lib_HastaTakip_FormKontroller.ImageLogo:=ImageLogo;
    Lib_HastaTakip_FormKontroller.ShowModal;
  finally
    Lib_HastaTakip_FormKontroller.Free;
  end;
end;

procedure TLib_HastaTakip_FormHastaTakibi.ActionTedavi2Execute(Sender: TObject);
begin
  ActionTedaviExecute(Sender);
end;

procedure TLib_HastaTakip_FormHastaTakibi.ActionTedaviExecute(Sender: TObject);
begin
 if Not Menu2.Visible then Exit;

 If not AktifHastaSecilimi Then Exit;

 If not UserRight(UserID,YetkiKodTedavi) Then Exit;

  If DataSetKartHastai.FieldByName('HATIRLAT').AsString='True' Then
  Begin
    Lib_HastaTakip_FormHatirlatma:=TLib_HastaTakip_FormHatirlatma.Create(Application);
    Try
      Lib_HastaTakip_FormHatirlatma.LabelUnvan.Caption:=AktifHastaAdi+' '+AktifHastaSoyadi;
      Lib_HastaTakip_FormHatirlatma.MemoHatirlat.Text:=DataSetKartHastai.FieldByName('ONEMLINOT').AsString;
      Lib_HastaTakip_FormHatirlatma.ShowModal;
    finally
      Lib_HastaTakip_FormHatirlatma.Free;
      Lib_HastaTakip_FormHatirlatma:=nil;
    end;
  End;

 _Lib_Modules.ShowTedavi('');

end;

procedure TLib_HastaTakip_FormHastaTakibi.ActionTumuExecute(Sender: TObject);
begin
   if not UserRight(UserID, YetkiKodTumHastaListesi) then Exit;

   PanelListe.Visible:=False;
   BarListe.Enabled:=True;
   TimerTumListe.Enabled:=True;
end;

procedure TLib_HastaTakip_FormHastaTakibi.ActionLabExecute(Sender: TObject);
begin
exit;

  If Copy(Macro_Xml,1,9)='SaglikNet' Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'SAÐLIK NET Paketinde bulunmamaktadýr');
    Exit;
  end;

  if Not Menu5.Visible then Exit;

  If not AktifHastaSecilimi Then Exit;

  If not UserRight(UserID,YetkiKodLabaratuvar) Then Exit;

  ShowLaboratuvar('1');
end;

procedure TLib_HastaTakip_FormHastaTakibi.ActionRandevulariExecute(
  Sender: TObject);
begin
exit;

  If Copy(Macro_Xml,1,9)='SaglikNet' Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'SAÐLIK NET Paketinde bulunmamaktadýr');
    Exit;
  end;

  If not AktifHastaSecilimi Then Exit;

  If not UserRight(UserID,YetkiKodRandevulari) Then Exit;

  Try
    Lib_HastaTakip_FormRandevulari:=TLib_HastaTakip_FormRandevulari.Create(Application);
    Lib_HastaTakip_FormRandevulari.DataSetKlinik := DataSetKlinik;
    Lib_HastaTakip_FormRandevulari.ImageLogo := ImageLogo;
    Lib_HastaTakip_FormRandevulari.HastaAdi.Caption:=AktifHastaAdi+' '+AktifHastaSoyadi;
    Lib_HastaTakip_FormRandevulari.ShowModal;
  finally
    FreeAndNil(Lib_HastaTakip_FormRandevulari);
  end;
end;

procedure TLib_HastaTakip_FormHastaTakibi.ActionReceteExecute(Sender: TObject);
 Var
  Doktorlar : String;
begin
exit;

  If Copy(Macro_Xml,1,9)='SaglikNet' Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'SAÐLIK NET Paketinde bulunmamaktadýr');
    Exit;
  end;

  If not AktifHastaSecilimi Then Exit;

  If not UserRight(UserID,YetkiKodRecete) Then Exit;

  If DataSetKartHastai.FieldByName('HATIRLAT').AsString='True' Then
  Begin
    Lib_HastaTakip_FormHatirlatma:=TLib_HastaTakip_FormHatirlatma.Create(Application);
    Try
      Lib_HastaTakip_FormHatirlatma.LabelUnvan.Caption:=AktifHastaAdi+' '+AktifHastaSoyadi;
      Lib_HastaTakip_FormHatirlatma.MemoHatirlat.Text:=DataSetKartHastai.FieldByName('ONEMLINOT').AsString;
      Lib_HastaTakip_FormHatirlatma.ShowModal;
    finally
      Lib_HastaTakip_FormHatirlatma.Free;
      Lib_HastaTakip_FormHatirlatma:=nil;
    end;
  End;

  Lib_HastaTakip_FormRecete:=TLib_HastaTakip_FormRecete.Create(Application);
  Try
    Lib_HastaTakip_FormRecete.DataSetKlinik := DataSetKlinik;
    Lib_HastaTakip_FormRecete.ImageLogo := ImageLogo;

    DataSetOpen(Lib_HastaTakip_FormRecete.DataSetRecete,'SELECT * From RECETE Where HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39)+' Order By TARIH Desc');

    Lib_HastaTakip_FormRecete.HastaAdi.Caption:=AktifHastaAdi+' '+AktifHastaSoyadi;
    Lib_HastaTakip_FormRecete.DataSetRecete.Edit;

    Lib_HastaTakip_FormRecete.ShowModal;
  finally
    Lib_HastaTakip_FormRecete.Free;
    Lib_HastaTakip_FormRecete:=nil;
  end;


end;

procedure TLib_HastaTakip_FormHastaTakibi.ActionSablonnExecute(Sender: TObject);
begin
   DataSetOpen(Report_DataSetKartHasta,'SELECT *, '+
           '(Select UNVANI From KARTDOKTOR Where CARI_ID = HASTADOKTOR) as DOKTOR '+
           ' From KARTHASTA WHERE HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39));

   ReportDataSetDelete(ActivePath);
   XMLDataSetKaydet(Lib_HastaTakip_FormHastaTakibi.DataSetKlinik, Lib_HastaTakip_FormHastaTakibi.ImageLogo.Picture.Graphic, ActivePath, Report_DataSetKartHasta,3);
   ResimAlaniEkle(ActivePath,3,'HASTARESMI',HastaResim.Picture.Graphic);
   XMLDataSetKaydet(Lib_HastaTakip_FormHastaTakibi.DataSetKlinik, Lib_HastaTakip_FormHastaTakibi.ImageLogo.Picture.Graphic, ActivePath, DataSetHastaListesi,4);
   YaziciSablonayari(AppHandle , ReportPath,'HastaKartlari.Txt',ActivePath);

end;

procedure TLib_HastaTakip_FormHastaTakibi.ActionSillExecute(Sender: TObject);
  Var GHastaID : String;
begin
  if not UserRight_Delete(UserID, YetkiKodHastaKartlari) then Exit;

  If not DataSetKartHastai.Active Then
  Begin
     Lib_Macro.MacroMessage(Message_Attention,'Öncelikle Aktif Hasta Seçmelisiniz !');
     Exit;
  End;

  If DataSetKartHastai.RecordCount=0 Then
  Begin
     Lib_Macro.MacroMessage(Message_Attention,'Öncelikle Aktif Hasta Seçmelisiniz !');
     Exit;
  End;

  GHastaID:=DataSetKartHastai.FieldByName('HASTA_ID').AsString;
  If Lib_Macro.MacroMessage(Message_Question,DataSetKartHastai.FieldByName('UNVANI').AsString
                 +'#isimli hastayý silmek istediðinizden emin misiniz ?') Then
  Begin
    Lib_MacroDB.SendSQL('Update KARTHASTA Set SILINDI = '+Chr(39)+'True'+Chr(39)+
                     ', DOSYANO = Null Where HASTA_ID = '+Chr(39)+DataSetKartHastai.FieldByName('HASTA_ID').AsString+Chr(39));

    If not Lib_HastaTakip_FormHastaTakibi.DataSetHastaListesi.Active Then DataSetOpen(Lib_HastaTakip_FormHastaTakibi.DataSetHastaListesi,'SELECT * From KARTHASTA WHERE HASTA_ID = '+Chr(39)+'0'+Chr(39));
    If DataSetHastaListesi.Locate('HASTA_ID',DataSetKartHastai.FieldByName('HASTA_ID').AsString,[loCaseInsensitive]) Then DataSetHastaListesi.Delete;

    DataSetKartHastai.Close;
    EditReferansii.Caption:='';
    EditDoktoru.Caption:='';
    EditDosyaNo.Caption:='';
    HastaResim.Picture:=ImageBos.Picture;
    If AktifHastaID=GHastaID Then
    Begin
      AktifHastaAdi:='Seçilmemiþ';
      AktifHastaSoyadi:='';
      AktifHastaID:='none';
    End;
  end;

end;

procedure TLib_HastaTakip_FormHastaTakibi.ActionYazdirrExecute(Sender: TObject);
begin
   DataSetOpen(Report_DataSetKartHasta,'SELECT *, '+
           '(Select UNVANI From KARTDOKTOR Where CARI_ID = HASTADOKTOR) as DOKTOR '+
           ' From KARTHASTA WHERE HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39));

   ReportDataSetDelete(ActivePath);
   XMLDataSetKaydet(Lib_HastaTakip_FormHastaTakibi.DataSetKlinik, Lib_HastaTakip_FormHastaTakibi.ImageLogo.Picture.Graphic, ActivePath, Report_DataSetKartHasta,3);
   ResimAlaniEkle(ActivePath,3,'HASTARESMI',HastaResim.Picture.Graphic);
   XMLDataSetKaydet(Lib_HastaTakip_FormHastaTakibi.DataSetKlinik, Lib_HastaTakip_FormHastaTakibi.ImageLogo.Picture.Graphic, ActivePath, DataSetHastaListesi,4);
   DirektYazdir(AppHandle, ReportPath,'HastaKartlari.Txt',ActivePath);
end;

procedure TLib_HastaTakip_FormHastaTakibi.ActionYeniExecute(Sender: TObject);
  Var
   Sayac:Integer;
begin
   ActiveControl:=nil;

   If ShowHastaKayit(AktifHastaID) Then
   Begin
     if FormKapanisModu='Tamam' then
     Begin
       AktifHastaGetir;
       If not Lib_HastaTakip_FormHastaTakibi.DataSetHastaListesi.Active Then DataSetOpen(Lib_HastaTakip_FormHastaTakibi.DataSetHastaListesi,'SELECT * From KARTHASTA WHERE HASTA_ID = '+Chr(39)+'0'+Chr(39));
       DataSetHastaListesi.First;
       DataSetHastaListesi.Insert;
       for Sayac := 0 to DataSetKartHastai.FieldCount - 1 do
       Begin
         DataSetHastaListesi.Fields[Sayac].Value:=DataSetKartHastai.Fields[Sayac].Value;
       end;
       DataSetHastaListesi.Post;
     end;
   end;

   ActiveControl:=GridHastaListesi;
end;

Procedure TLib_HastaTakip_FormHastaTakibi.AktifHastaGetir;
Var
  IndirimOranii : Integer;
  TarifeIndex   : String;
Begin
  if AktifHastaID='none' then
  Begin
    DataSetOpen(DataSetKartHastai,'SELECT * From KARTHASTA WHERE HASTA_ID = '+Chr(39)+'yok'+Chr(39));
    PanelDetay.Visible:=True;
    Exit;
  end;

  DataSetOpen(DataSetKartHastai,'SELECT * From KARTHASTA WHERE HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39));
  _RiskTutari:=DataSetKartHastai.FieldByName('RISK_TUTARI').AsFloat;

  ButtonKurtar.Visible:=False;
  If DataSetKartHastai.FieldByName('SILINDI').AsString='True' Then ButtonKurtar.Visible:=True;

  DataSetOpen(DataSetReferans,'Select UNVANI From KARTHASTA Where '
              +'HASTA_ID = '+Chr(39)+DataSetKartHastai.FieldByName('REFERANSI').AsString+Chr(39));
  EditReferansii.Caption:=DataSetReferans.FieldByName('UNVANI').AsString;

  DataSetOpen(DataSetDoktor,'Select UNVANI From KARTDOKTOR Where '
            +'CARI_ID = '+Chr(39)+DataSetKartHastai.FieldByName('HASTADOKTOR').AsString+Chr(39));
  EditDoktoru.Caption:=DataSetDoktor.FieldByName('UNVANI').AsString;

  EditDosyaNo.Caption:=IntegerGetFormatString(DataSetKartHastai.FieldByName('DOSYANO').AsInteger,_DosyaNoFormat,6);

  try
    HastaResim.Picture:=ImageBos.Picture;
    HastaResim.Picture.LoadFromFile(ImagePath+'\'
           +DataSetKartHastai.FieldByName('HASTA_ID').AsString
           +'\Resim\Resim'+DataSetKartHastai.FieldByName('RESIMUZANTI').AsString);
  except
  end;

  AktifHastaSec(DataSetKartHastai.FieldByName('HASTADOKTOR').AsString,
                         DataSetKartHastai.FieldByName('ADI').AsString,
                         DataSetKartHastai.FieldByName('SOYADI').AsString,
                         DataSetKartHastai.FieldByName('HASTA_ID').AsString,
                         DataSetKartHastai.FieldByName('UCRETTARIFESI').AsString,
                         DataSetKartHastai.FieldByName('INDIRIMORANI').AsString);

  MemoActiveCustomer.Items.Clear;
  MemoActiveCustomer.Items.Add('[AKTIF_HASTA]');
  MemoActiveCustomer.Items.Add('Hasta='+AktifHastaID);
  MemoActiveCustomer.Items.SaveToFile(ActivePath+'\Hasta.ini');


  DataSetOpen(DataSetBorc, 'SELECT Sum(TUTAR) as BORC From TEDAVI'
                          +' Where HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39)
                          +' AND PARABIRIMI = '+Chr(39)+'TL'+Chr(39)
                          +' AND DPT = '+Chr(39)+'DT'+Chr(39));

  DataSetOpen(DataSetOdeme,'Select Sum(ALACAK) as ODENEN From CARIHAREKET Where'
                    +' KAYNAK_CARI_ID = '+Chr(39)+AktifHastaID+Chr(39)
                    +' AND KAYNAK_CARIGRUP = '+Chr(39)+'1'+Chr(39)
                    +' AND BIRIM = '+Chr(39)+'TL'+Chr(39)
                    +' AND DURUM = '+Chr(39)+'True'+Chr(39));

  TimerUyari.Enabled:=False;
  LabelUyari.Visible:=False;
  if (_RiskTutari>0) Then
  Begin
    If (DataSetBorc.FieldByName('BORC').AsFloat-DataSetOdeme.FieldByName('ODENEN').AsFloat)>_RiskTutari then
    Begin
      TimerUyari.Enabled:=True;
    end;
  end;

  PanelDetay.Visible:=True;


End;


procedure TLib_HastaTakip_FormHastaTakibi.ButtonKapatClick(Sender: TObject);
begin
  Close;
end;

procedure TLib_HastaTakip_FormHastaTakibi.EditReferansiiClick(Sender: TObject);
begin
  ReferansGoster;
end;

procedure TLib_HastaTakip_FormHastaTakibi.FormActivate(Sender: TObject);
begin
  if Height<628 then
  Begin
    ImageDoktor1.Visible:=False;

  end;

  PanelHastaBilgileri.Width:=Trunc((PanelHastaKarti.Width-PanelSeperator.Width)/2);
  PanelDetay.Visible:=False;
  TimerAktifHastaGetir.Enabled:=True;
end;

procedure TLib_HastaTakip_FormHastaTakibi.GridHastaListesiCellClick(Column: TColumn);
begin
  DetayGoster;
end;

procedure TLib_HastaTakip_FormHastaTakibi.GridHastaListesiKeyPress(Sender: TObject;
  var Key: Char);
begin
   if Key=Chr(13) then
   Begin
     DetayGoster;
   end;

end;

procedure TLib_HastaTakip_FormHastaTakibi.GridHastaListesiTitleClick(Column: TColumn);
begin
  GridHastaListesi.SelectCol:=Column.Index;
  If not DataSetHastaListesi.Active Then Exit;
  If DataSetHastaListesi.RecordCount=0 Then Exit;
  DataSetHastaListesi.IndexName:=DataSetHastaListesi.IndexDefs[GridHastaListesi.SelectCol].Name;
  DataSetHastaListesi.First; 
end;

procedure TLib_HastaTakip_FormHastaTakibi.ButtonKurtarClick(Sender: TObject);
begin
   If Lib_Macro.MacroMessage(Message_Question,'Hastayý geri getirmek istediðinizden emin misiniz ?') Then
   Begin
     SendSQL('Update KARTHASTA Set SILINDI = '+Chr(39)+'False'+Chr(39)+' Where HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39));
     PanelDetay.Visible:=False;
     TimerAktifHastaGetir.Enabled:=True;
   end;
end;

procedure TLib_HastaTakip_FormHastaTakibi.Label2Click(Sender: TObject);
begin
  ReferansGoster;
end;

procedure TLib_HastaTakip_FormHastaTakibi.OBitBtn1Click(Sender: TObject);
Var Sayac, I : Integer;
begin
   for I := 0 to 20000 do
   Begin
     dATAsETkARThASTAi.Insert;
     DataSetKartHastai.Fields[0].AsString:=NewRowNo+IntToStr(I);
     for Sayac := 1 to DataSetHastaListesi.FieldCount - 1 do If DataSetHastaListesi.Fields[Sayac].AsString<>'' Then DataSetKartHastai.Fields[sAYAC].AsString:=DataSetHastaListesi.Fields[Sayac].AsString;
     DataSetKartHastai.Post;
   end;
   SaveTable(DataSetKartHastai);
end;

procedure TLib_HastaTakip_FormHastaTakibi.OPanel25Click(Sender: TObject);
begin
  ReferansGoster;
end;

procedure TLib_HastaTakip_FormHastaTakibi.OPanel38Click(Sender: TObject);
begin

  {

  Var
   RRR : String;
   Sayac:Integer;
   
    RRR:=NewRowNo;
    Sayac:=1;

    DataSetOpen(DataSetK,'Select * from KONTROL where ROWNO = '+Chr(39)+'0'+Chr(39));
  DataSetHastaListesi.First;
  Repeat
    if Trim(DataSetHastaListesi.FieldByName('SONKONTROLTARIHI').AsString)<>'' then
    Begin
     DataSetK.Insert;
     DataSetK.FieldByName('ROWNO').AsString:=RRR+IntToStr(Sayac);
     DataSetK.FieldByName('HASTA_ID').AsString:=DataSetHastaListesi.FieldByName('HASTA_ID').AsString;
     DataSetK.FieldByName('TARIH').AsString:=DataSetHastaListesi.FieldByName('SONKONTROLTARIHI').AsString;
     DataSetK.FieldByName('ACIKLAMA').AsString:='AKTARILAN VERÝ';
     DataSetK.FieldByName('KAYITTARIHI').AsString:=DateToStr(Date);
     DataSetK.FieldByName('KULLANICI').AsString:=UserName;
     DataSetK.FieldByName('DURUM').AsString:='False';
     inc(Sayac);
     DataSetK.Post;
    end;

    DataSetHastaListesi.Next;
  until DataSetHastaListesi.Eof;

  SaveTable(DataSetK);   }



  {DataSetHastaListesi.First;
  Repeat
    DataSetHastaListesi.Edit;

    DataSetHastaListesi.FieldByName('UCRETTARIFESI').AsString:='';
    DataSetHastaListesi.FieldByName('ADRESI').AsString:='';

    Hasta.Filter:='HASTA_ID = '+Chr(39)+DataSetHastaListesi.FieldByName('HASTA_ID').AsString+Chr(39);
    Hasta.Filtered:=True;

    if Hasta.RecordCount>0 then
    Begin
      If Trim(DataSetHastaListesi.FieldByName('HASTADOKTOR').AsString)<>'' Then
      Begin
        Doktor.Filter:='UNVANI = '+Chr(39)+DataSetHastaListesi.FieldByName('HASTADOKTOR').AsString+Chr(39);
        Doktor.Filtered:=True;
        if Doktor.RecordCount=0 then DataSetHastaListesi.FieldByName('HASTADOKTOR').AsString:='';
        if Doktor.RecordCount>0 then DataSetHastaListesi.FieldByName('HASTADOKTOR').AsString:=Doktor.FieldByName('CARI_ID').AsString;
      end;

      if Trim(Hasta.FieldByName('EVADRESI').AsString)<>'' then DataSetHastaListesi.FieldByName('ADRESI').AsString:=Hasta.FieldByName('EVADRESI').AsString
      else if Trim(Hasta.FieldByName('ISADRESI').AsString)<>'' then DataSetHastaListesi.FieldByName('ADRESI').AsString:=Hasta.FieldByName('ISADRESI').AsString;
    end;

    DataSetHastaListesi.Post;
    DataSetHastaListesi.Next;
  until DataSetHastaListesi.Eof;

  SaveTable(DataSetHastaListesi); }
end;

procedure TLib_HastaTakip_FormHastaTakibi.OPanel3Click(Sender: TObject);
begin
  ReferansGoster;
end;

procedure TLib_HastaTakip_FormHastaTakibi.TimerAktifHastaGetirTimer(Sender: TObject);
begin
  TimerAktifHastaGetir.Enabled:=False;
  AktifHastaGetir;
end;

procedure TLib_HastaTakip_FormHastaTakibi.TimerListeTimer(Sender: TObject);
begin
  TimerListe.Enabled:=False;
  PanelListe.Visible:=True;
  ActiveControl:=GridHastaListesi;
  BarListe.Enabled:=False;
  If DataSetHastaListesi.RecordCount=1 Then DetayGoster;
end;

procedure TLib_HastaTakip_FormHastaTakibi.TimerTumListeTimer(Sender: TObject);
begin
  TimerTumListe.Enabled:=False;
  DataSetOpen(DataSetHastaListesi,'Select *,'
              +' (Select HASTAGRUBU From HASTAGRUPLARI Where ROWNO = KARTHASTA.HASTARENGI) as HASTA_GRUBU'
              +' From KARTHASTA Where SILINDI <> '+Chr(39)+'True'+Chr(39)+' ORDER BY UNVANI');
  LabelToplamSayi.Caption:='Bulunan Hasta Sayýsý : '+IntToStr(DataSetHastaListesi.RecordCount);
  PanelListe.Visible:=True;
  ActiveControl:=GridHastaListesi;
  BarListe.Enabled:=False;
  If DataSetHastaListesi.RecordCount=1 Then DetayGoster;
  
end;

procedure TLib_HastaTakip_FormHastaTakibi.TimerUyariTimer(Sender: TObject);
begin
  If not LabelUyari.Visible Then LabelUyari.Visible:=True else LabelUyari.Visible:=False;
end;

end.
