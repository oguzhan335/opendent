
unit Lib_HastaTakip_HastaKarti;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, ExtDlgs, DB, DBClient, ActnList, XPStyleActnCtrls, ActnMan, StdCtrls,
  DBCtrls, ODBCheckBox, Oimage, ExtCtrls, ODBMemo, ODBCombo, Mask, ODBEdit,
  OLabel, OBitBtn, OPanel, OEdit, Buttons, OCheckBox;

type
  TLib_HastaTakip_FormHastaKarti = class(TOForm)
    OPanel1: TOPanel;
    ActionManager1: TActionManager;
    Kaydet: TAction;
    Kapat: TAction;
    DataSetKartHasta: TClientDataSet;
    DataSourceKartHasta: TDataSource;
    OpenResim: TOpenPictureDialog;
    DataSetReferans: TClientDataSet;
    ActionResimYukle: TAction;
    ActionResimSil: TAction;
    DataSetHastaSec: TClientDataSet;
    DataSetKayitSayisi: TClientDataSet;
    ActionDoktorSec: TAction;
    ActionReferansSec: TAction;
    DataSetDoktor: TClientDataSet;
    DataSetTarife: TClientDataSet;
    DataSetAnlasmaliFirma: TClientDataSet;
    DataSetHizliHasta: TClientDataSet;
    DataSetIl: TClientDataSet;
    DataSetIlce: TClientDataSet;
    DataSetHastaGrubu: TClientDataSet;
    OPanel57: TOPanel;
    OPanel59: TOPanel;
    OPanel50: TOPanel;
    OBitBtn3: TOBitBtn;
    OPanel58: TOPanel;
    OPanel16: TOPanel;
    Adi: TODBEdit;
    OPanel54: TOPanel;
    OPanel17: TOPanel;
    Soyadi: TODBEdit;
    OPanel55: TOPanel;
    OPanel15: TOPanel;
    EditHastaYeniTCNoo: TODBEdit;
    OPanel62: TOPanel;
    OPanel18: TOPanel;
    DBTarih: TODBEdit;
    OPanel64: TOPanel;
    OPanel21: TOPanel;
    ComboCinsiyet: TODBCombo;
    OPanel65: TOPanel;
    OPanel27: TOPanel;
    OPanel66: TOPanel;
    OPanel22: TOPanel;
    OPanel67: TOPanel;
    OPanel25: TOPanel;
    OPanel68: TOPanel;
    OPanel26: TOPanel;
    DogumIlSec: TOBitBtn;
    EditDogumIl: TOEdit;
    OPanel69: TOPanel;
    Panel1: TPanel;
    OPanel53: TOPanel;
    DogumIlceSec: TOBitBtn;
    EditDogumIlce: TOEdit;
    OPanel70: TOPanel;
    Panel2: TPanel;
    OPanel23: TOPanel;
    ODBEdit7: TODBEdit;
    OPanel71: TOPanel;
    OPanel91: TOPanel;
    OPanel60: TOPanel;
    OPanel39: TOPanel;
    OPanel28: TOPanel;
    ODBEdit8: TODBEdit;
    OPanel40: TOPanel;
    OPanel29: TOPanel;
    ODBEdit11: TODBEdit;
    OPanel72: TOPanel;
    OPanel30: TOPanel;
    ODBEdit12: TODBEdit;
    OPanel73: TOPanel;
    OPanel31: TOPanel;
    ODBEdit13: TODBEdit;
    OPanel74: TOPanel;
    OPanel32: TOPanel;
    ODBEdit14: TODBEdit;
    OPanel75: TOPanel;
    OPanel33: TOPanel;
    ODBEdit2: TODBEdit;
    OPanel76: TOPanel;
    OPanel34: TOPanel;
    ODBMemo1: TODBMemo;
    OPanel77: TOPanel;
    OPanel36: TOPanel;
    ButtonAdresIlceSec: TOBitBtn;
    OPanel79: TOPanel;
    EditAdresIlce: TOEdit;
    Panel4: TPanel;
    OPanel24: TOPanel;
    ButtonAdresIlSec: TOBitBtn;
    OPanel78: TOPanel;
    EditAdresIl: TOEdit;
    Panel3: TPanel;
    OPanel10: TOPanel;
    OPanel14: TOPanel;
    OPanel63: TOPanel;
    OPanel2: TOPanel;
    OBitBtn7: TOBitBtn;
    ButtonResimYukle: TOBitBtn;
    OPanel95: TOPanel;
    HastaResim: TImage;
    ImageBos: TImage;
    OPanel11: TOPanel;
    OPanel102: TOPanel;
    OPanel52: TOPanel;
    OPanel37: TOPanel;
    OPanel41: TOPanel;
    OPanel43: TOPanel;
    OPanel3: TOPanel;
    OPanel82: TOPanel;
    OPanel45: TOPanel;
    OBitBtn8: TOBitBtn;
    OBitBtn4776: TOBitBtn;
    LabelTarife: TOEdit;
    Panel8: TPanel;
    OPanel6: TOPanel;
    OPanel12: TOPanel;
    OBitBtn4: TOBitBtn;
    OBitBtn6: TOBitBtn;
    EditAnlasmaliKurumu: TOEdit;
    Panel7: TPanel;
    OPanel5: TOPanel;
    OPanel47: TOPanel;
    ButtonDoktorSec: TOBitBtn;
    ButtonDoktorSil: TOBitBtn;
    LabelDoktor: TOEdit;
    Panel5: TPanel;
    OPanel81: TOPanel;
    OPanel7: TOPanel;
    ODBEdit3: TODBEdit;
    OPanel9: TOPanel;
    OPanel61: TOPanel;
    OPanel80: TOPanel;
    OPanel42: TOPanel;
    OPanel83: TOPanel;
    OPanel46: TOPanel;
    ButtonHastaGrubuSec: TOBitBtn;
    ButtonHastaGrubuSil: TOBitBtn;
    OBitBtn5: TOBitBtn;
    EditHastaGrubu: TOEdit;
    Panel6: TPanel;
    OPanel49: TOPanel;
    OPanel13: TOPanel;
    ButtonReferansSec: TOBitBtn;
    ButtonReferansSil: TOBitBtn;
    OBitBtn12: TOBitBtn;
    LabelReferansi: TOEdit;
    OPanel84: TOPanel;
    Panel9: TPanel;
    OPanel51: TOPanel;
    OPanel8: TOPanel;
    OPanel56: TOPanel;
    OPanel85: TOPanel;
    DBMemoHatirlat: TODBMemo;
    OPanel20: TOPanel;
    OPanel19: TOPanel;
    OPanel44: TOPanel;
    OPanel48: TOPanel;
    OPanel4: TOPanel;
    OPanel86: TOPanel;
    OBitBtn1: TOBitBtn;
    OBitBtn2: TOBitBtn;
    CheckHatirlat: TOCheckBox;
    editKangrubu: TODBCombo;
    ODBEdit6: TODBEdit;
    ODBCombo8: TODBCombo;
    ButtonDosyaNo: TOBitBtn;
    EditDosyaNo: TOEdit;
    DataSetDosyaNoFormat: TClientDataSet;
    OBitBtn9: TOBitBtn;
    ResimCek: TAction;
    OPanel87: TOPanel;
    OPanel35: TOPanel;
    OPanel38: TOPanel;
    OPanel88: TOPanel;
    OPanel89: TOPanel;
    OPanel90: TOPanel;
    OBitBtn13: TOBitBtn;
    ButtonSigKurumSec: TOBitBtn;
    EditSigortaKurumu: TOEdit;
    Panel11: TPanel;
    OPanel92: TOPanel;
    DataSetSigortaTipi: TClientDataSet;
    DataSetSigortaKurumu: TClientDataSet;
    ODBEdit4: TODBEdit;
    Panel10: TPanel;
    ButtonSubeSec: TOBitBtn;
    ButtonSubeSil: TOBitBtn;
    EditSube: TOEdit;
    DataSetSube: TClientDataSet;
    OPanel93: TOPanel;
    EditRiskTutari: TODBEdit;
    OPanel94: TOPanel;
    DataSetUlke: TClientDataSet;
    DataSetSMSService: TClientDataSet;
    DatasetMesajlar: TClientDataSet;
    OPanel96: TOPanel;
    ButtonUlkeSec: TOBitBtn;
    ButtonUlkeSecIptal: TOBitBtn;
    OPanel97: TOPanel;
    EditUlke: TOEdit;
    Panel12: TPanel;
    OPanel98: TOPanel;
    OPanel99: TOPanel;
    ODBEdit1: TODBEdit;
    procedure EditUlkeKeyPress(Sender: TObject; var Key: Char);
    procedure EditUlkeDblClick(Sender: TObject);
    procedure ButtonUlkeSecClick(Sender: TObject);
    procedure ButtonUlkeSecIptalClick(Sender: TObject);
    procedure EditSubeKeyPress(Sender: TObject; var Key: Char);
    procedure EditSubeDblClick(Sender: TObject);
    procedure ButtonSubeSilClick(Sender: TObject);
    procedure ButtonSubeSecClick(Sender: TObject);
    procedure EditSigortaKurumuDblClick(Sender: TObject);
    procedure EditSigortaKurumuKeyPress(Sender: TObject; var Key: Char);
    procedure ButtonSigKurumSecClick(Sender: TObject);
    procedure OBitBtn13Click(Sender: TObject);
    procedure ResimCekExecute(Sender: TObject);
    procedure ButtonDosyaNoClick(Sender: TObject);
    procedure CheckHatirlatClick(Sender: TObject);
    procedure EditDogumIlceDblClick(Sender: TObject);
    procedure EditDogumIlDblClick(Sender: TObject);
    procedure EditHastaGrubuDblClick(Sender: TObject);
    procedure LabelReferansiDblClick(Sender: TObject);
    procedure EditAdresIlceDblClick(Sender: TObject);
    procedure EditAdresIlDblClick(Sender: TObject);
    procedure LabelDoktorDblClick(Sender: TObject);
    procedure LabelTarifeDblClick(Sender: TObject);
    procedure EditAnlasmaliKurumuDblClick(Sender: TObject);
    procedure OBitBtn5Click(Sender: TObject);
    procedure LabelTarifeKeyPress(Sender: TObject; var Key: Char);
    procedure EditAnlasmaliKurumuKeyPress(Sender: TObject; var Key: Char);
    procedure LabelReferansiKeyPress(Sender: TObject; var Key: Char);
    procedure EditHastaGrubuKeyPress(Sender: TObject; var Key: Char);
    procedure LabelDoktorKeyPress(Sender: TObject; var Key: Char);
    procedure EditAdresIlceKeyPress(Sender: TObject; var Key: Char);
    procedure EditAdresIlKeyPress(Sender: TObject; var Key: Char);
    procedure EditDogumIlceKeyPress(Sender: TObject; var Key: Char);
    procedure EditDogumIlKeyPress(Sender: TObject; var Key: Char);
    procedure OBitBtn8Click(Sender: TObject);
    procedure OBitBtn6Click(Sender: TObject);
    procedure DogumIlceSecClick(Sender: TObject);
    procedure ButtonHastaGrubuSilClick(Sender: TObject);
    procedure ButtonHastaGrubuSecClick(Sender: TObject);
    procedure ButtonAdresIlceSecClick(Sender: TObject);
    procedure ButtonAdresIlSecClick(Sender: TObject);
    procedure DogumIlSecClick(Sender: TObject);
    procedure OBitBtn4Click(Sender: TObject);
    procedure OBitBtn4776Click(Sender: TObject);
    procedure OBitBtn12Click(Sender: TObject);
    procedure ButtonReferansSilClick(Sender: TObject);
    procedure ButtonReferansSecClick(Sender: TObject);
    procedure ButtonDoktorSilClick(Sender: TObject);
    procedure ButtonDoktorSecClick(Sender: TObject);
    procedure OPanel13Click(Sender: TObject);
    procedure ActionResimSilExecute(Sender: TObject);
    procedure ActionResimYukleExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure KaydetExecute(Sender: TObject);
    procedure KapatExecute(Sender: TObject);
  private
    { Private declarations }
  public
    ResimSilindi : Boolean;
    YeniResimVar : Boolean;
    AdresIlKodu : String;
    DogumIlKodu : String;
    HastaID : String;
    Uzanti : String;
    GeciciAdi : String;
    GeciciSoyad : String;
    GeciciTc : String;
    _DosyaNoFormat : String;
    { Public declarations }
  end;

var
  Lib_HastaTakip_FormHastaKarti: TLib_HastaTakip_FormHastaKarti;

implementation


uses Lib_MacroDB, Lib_Macro, _Lib_Const, _Lib_RightCode, _Libs_Search,
  Lib_HastaTakip_DosyaNoFormat, _Libs, Lib_Message_Mesaj;

{$R *.dfm}

procedure TLib_HastaTakip_FormHastaKarti.ActionResimYukleExecute(Sender: TObject);
begin
   If OpenResim.Execute(Application.Handle) Then
   Begin
      HastaResim.Picture.LoadFromFile(OpenResim.FileName);
      YeniResimVar:=True;
      Uzanti:=ExtractFileExt(OpenResim.FileName);
      DataSetKartHasta.FieldByName('RESIMUZANTI').AsString:=Uzanti;
   End;
end;

procedure TLib_HastaTakip_FormHastaKarti.ActionResimSilExecute(Sender: TObject);
begin
   If Lib_Macro.MacroMessage(Message_Question,'Resmi silmek istediðinizden eminmisiniz ?') Then
   Begin
     HastaResim.Picture:=ImageBos.Picture;
     DataSetKartHasta.FieldByName('RESIMUZANTI').AsString:='';
     ResimSilindi := True;
   end;
end;

procedure TLib_HastaTakip_FormHastaKarti.CheckHatirlatClick(Sender: TObject);
begin
   If CheckHatirlat.Checked Then DataSetKartHasta.FieldByName('HATIRLAT').AsString:='True' else DataSetKartHasta.FieldByName('HATIRLAT').AsString:='False'; 
end;

procedure TLib_HastaTakip_FormHastaKarti.DogumIlSecClick(Sender: TObject);
begin
  If IlSec(DataSetKartHasta.FieldByName('ULKE').AsInteger,DataSetIl) Then
  Begin
    DataSetKartHasta.Edit;
    DataSetKartHasta.FieldByName('DOGUMIL').AsString:=DataSetIl.FieldByName('ILADI').AsString;
    EditDogumIl.Text:=DataSetIl.FieldByName('ILADI').AsString;
    DogumIlKodu:=DataSetIl.FieldByName('ILKODU').AsString;
  end;
end;

procedure TLib_HastaTakip_FormHastaKarti.EditAdresIlceDblClick(Sender: TObject);
begin
  ButtonAdresIlceSecClick(Self);
end;

procedure TLib_HastaTakip_FormHastaKarti.EditAdresIlceKeyPress(Sender: TObject;
  var Key: Char);
begin
  If Key=Chr(32) Then
  Begin
    ButtonAdresIlceSecClick(Self);
    Key:=Chr(0);
  end;
end;

procedure TLib_HastaTakip_FormHastaKarti.EditAdresIlDblClick(Sender: TObject);
begin
  ButtonAdresIlSecClick(Self);
end;

procedure TLib_HastaTakip_FormHastaKarti.EditAdresIlKeyPress(Sender: TObject;
  var Key: Char);
begin
  If Key=Chr(32) Then
  Begin
    Key:=Chr(0);
    ButtonAdresIlSecClick(Self);
  end;
end;

procedure TLib_HastaTakip_FormHastaKarti.EditAnlasmaliKurumuDblClick(
  Sender: TObject);
begin
  OBitBtn4Click(Self);
end;

procedure TLib_HastaTakip_FormHastaKarti.EditAnlasmaliKurumuKeyPress(
  Sender: TObject; var Key: Char);
begin
If Key=#32 Then
Begin
  Key:=#0;
  OBitBtn4Click(Self);
end;

If Key=#46 Then
Begin
  Key:=#0;
  OBitBtn6Click(Self);
end;
end;

procedure TLib_HastaTakip_FormHastaKarti.EditDogumIlceDblClick(Sender: TObject);
begin
  DogumIlceSecClick(Self);
end;

procedure TLib_HastaTakip_FormHastaKarti.EditDogumIlceKeyPress(Sender: TObject;
  var Key: Char);
begin
If Key=Chr(32) Then
Begin
  DogumIlceSecClick(Self);
  Key:=Chr(0);
end;

end;

procedure TLib_HastaTakip_FormHastaKarti.EditDogumIlDblClick(Sender: TObject);
begin
  DogumIlSecClick(Self);
end;

procedure TLib_HastaTakip_FormHastaKarti.EditDogumIlKeyPress(Sender: TObject;
  var Key: Char);
begin
If Key=Chr(32) Then
Begin
  DogumIlSecClick(Self);
  Key:=Chr(0);
end;
end;

procedure TLib_HastaTakip_FormHastaKarti.EditHastaGrubuDblClick(
  Sender: TObject);
begin
   ButtonHastaGrubuSecClick(Self);
end;

procedure TLib_HastaTakip_FormHastaKarti.EditHastaGrubuKeyPress(Sender: TObject;
  var Key: Char);
begin
If Key=#32 Then
Begin
  Key:=#0;
  ButtonHastaGrubuSecClick(Self);
end;

If Key=#46 Then
Begin
  Key:=#0;
  ButtonHastaGrubuSilClick(Self);
end;

end;

procedure TLib_HastaTakip_FormHastaKarti.EditSigortaKurumuDblClick(
  Sender: TObject);
begin
  ButtonSigKurumSecClick(Self);
end;

procedure TLib_HastaTakip_FormHastaKarti.EditSigortaKurumuKeyPress(
  Sender: TObject; var Key: Char);
begin
 If Key=#32 Then
 Begin
   Key:=Chr(0);
   ButtonSigKurumSecClick(Self);
 end;
end;

procedure TLib_HastaTakip_FormHastaKarti.EditSubeDblClick(Sender: TObject);
begin
  ButtonSubeSecClick(Sender);
end;

procedure TLib_HastaTakip_FormHastaKarti.EditSubeKeyPress(Sender: TObject;
  var Key: Char);
begin
  if Key=Chr(32) then
  Begin
    Key:=Chr(0);
    ButtonSubeSecClick(Sender);
  end;
end;

procedure TLib_HastaTakip_FormHastaKarti.EditUlkeDblClick(Sender: TObject);
begin
  ButtonUlkeSecClick(Self);
end;

procedure TLib_HastaTakip_FormHastaKarti.EditUlkeKeyPress(Sender: TObject;
  var Key: Char);
begin
 If Key=#32 Then
 Begin
   Key:=Chr(0);
   ButtonUlkeSecClick(Self);
 end;
end;

procedure TLib_HastaTakip_FormHastaKarti.LabelDoktorDblClick(Sender: TObject);
begin
  ButtonDoktorSecClick(Self);
end;

procedure TLib_HastaTakip_FormHastaKarti.LabelDoktorKeyPress(Sender: TObject;
  var Key: Char);
begin
If Key=#32 Then
Begin
  Key:=#0;
  ButtonDoktorSecClick(Self);
end;

If Key=#46 Then
Begin
  Key:=#0;
  ButtonDoktorSilClick(Self);
end;
end;

procedure TLib_HastaTakip_FormHastaKarti.LabelReferansiDblClick(
  Sender: TObject);
begin
  OBitBtn12Click(Self);
end;

procedure TLib_HastaTakip_FormHastaKarti.LabelReferansiKeyPress(Sender: TObject;
  var Key: Char);
begin
 If Key=#32 Then
 Begin
   Key:=Chr(0);
   ButtonReferansSecClick(Self);
 end;


  If Key=#46 Then
  Begin
   Key:=Chr(0);
   ButtonReferansSilClick(Self);
  end;
end;

procedure TLib_HastaTakip_FormHastaKarti.LabelTarifeDblClick(Sender: TObject);
begin
  OBitBtn4776Click(Self);
end;

procedure TLib_HastaTakip_FormHastaKarti.LabelTarifeKeyPress(Sender: TObject;
  var Key: Char);
begin
If Key=#32 Then
Begin
   Key:=#0;
   OBitBtn4776Click(Self);
end;

If Key=#46 Then
Begin
   Key:=#0;
  OBitBtn8Click(Self);
end;
end;

procedure TLib_HastaTakip_FormHastaKarti.FormShow(Sender: TObject);
 Var
  Iller : String;
begin
   YeniResimVar:=False;
   ResimSilindi:=False;
   FormKapanisModu:='Iptal';

   DataSetOpen(DataSetDosyaNoFormat,'Select * From HASTA_DOSYA_NO_FORMAT Where ROWNO = '+Chr(39)+'0'+Chr(39));
   _DosyaNoFormat:=DataSetDosyaNoFormat.FieldByName('_FORMAT').AsString;

   if KayitModu='Yeni' then
   Begin
     AdresIlKodu:='none';
     DataSetOpen(DataSetKartHasta,'Select * From KARTHASTA Where HASTA_ID = '+Chr(39)+'0'+Chr(39));
     DataSetKartHasta.Insert;
     HastaID := NewRowNo;
     DataSetKartHasta.FieldByName('HASTA_ID').AsString:=HastaID;
     DataSetKartHasta.FieldByName('HATIRLAT').AsString:='False';
     DataSetKartHasta.FieldByName('DOSYANO').AsInteger:= NewIDNo('DOSYANO','Select * From KARTHASTA Order By DOSYANO');
     Self.EditDosyaNo.Text:=IntegerGetFormatString(DataSetKartHasta.FieldByName('DOSYANO').AsInteger,_DosyaNoFormat,6);
     Self.EditUlke.Text:='Türkiye';
     DataSetKartHasta.FieldByName('ULKE').AsString:='215';
   end;

   if KayitModu='Duzelt' then
   Begin
     DataSetOpen(DataSetKartHasta,'Select * From KARTHASTA Where HASTA_ID = '+Chr(39)+HastaID+Chr(39));
     DataSetOpen(DataSetReferans,'Select UNVANI From KARTHASTA Where '
               +'HASTA_ID = '+Chr(39)+DataSetKartHasta.FieldByName('REFERANSI').AsString+Chr(39));
     DataSetOpen(DataSetDoktor,'Select UNVANI From KARTDOKTOR Where '
               +'CARI_ID = '+Chr(39)+DataSetKartHasta.FieldByName('HASTADOKTOR').AsString+Chr(39));

     LabelReferansi.Text:=DataSetReferans.FieldByName('UNVANI').AsString;
     LabelDoktor.Text:=DataSetDoktor.FieldByName('UNVANI').AsString;

     DataSetOpen(DataSetTarife,'SELECT * From TARIFEADLARI WHERE ROWNO = '+Chr(39)+DataSetKartHasta.FieldByName('UCRETTARIFESI').AsString+Chr(39));
     LabelTarife.Text:=DataSetTarife.FieldByName('ADI').AsString;

     DataSetOpen(DataSetAnlasmaliFirma,'SELECT * From KARTANLASMALIKURUM WHERE CARI_ID = '+Chr(39)+DataSetKartHasta.FieldByName('KURUMREFERANSI').AsString+Chr(39));
     EditAnlasmaliKurumu.Text:=DataSetAnlasmaliFirma.FieldByName('UNVANI').AsString;

     If Trim(EditAnlasmaliKurumu.Text)<>'' Then
     Begin
       LabelTarife.Text:='Kurum Tarifesi';
     end;

     DataSetOpen(DataSetHastaGrubu,'SELECT * From HASTAGRUPLARI WHERE ROWNO = '+Chr(39)+DataSetKartHasta.FieldByName('HASTARENGI').AsString+Chr(39));
     EditHastaGrubu.Text:=DataSetHastaGrubu.FieldByName('HASTAGRUBU').AsString;

     EditDogumIl.Text:=DataSetKartHasta.FieldByName('DOGUMIL').AsString;
     EditDogumIlce.Text:=DataSetKartHasta.FieldByName('DOGUMILCE').AsString;
     DataSetOpen(DataSetIl,'Select * From ILLER Where ILADI = '+Chr(39)+EditDogumIl.Text+Chr(39));
     DogumIlKodu:=DataSetIl.FieldByName('ILKODU').AsString;

     EditAdresIl.Text:=DataSetKartHasta.FieldByName('IL').AsString;
     EditAdresIlce.Text:=DataSetKartHasta.FieldByName('ILCE').AsString;

     DataSetOpen(DataSetIl,'Select * From ILLER Where ILADI = '+Chr(39)+EditAdresIl.Text+Chr(39));
     AdresIlKodu:=DataSetIl.FieldByName('ILKODU').AsString;

     DataSetOpen(DataSetUlke,'Select * From ULKELER Where ID = '+Chr(39)+DataSetKartHasta.FieldByName('ULKE').AsString+Chr(39));
     Self.EditUlke.Text:=DataSetUlke.FieldByName('ULKE_ADI').AsString;

     If DataSetKartHasta.FieldByName('HATIRLAT').AsString='True' Then CheckHatirlat.Checked:=True else CheckHatirlat.Checked:=False;

     try
       HastaResim.Picture:=ImageBos.Picture;
       HastaResim.Picture.LoadFromFile(ImagePath+'\'
               +DataSetKartHasta.FieldByName('HASTA_ID').AsString
               +'\Resim\Resim'+DataSetKartHasta.FieldByName('RESIMUZANTI').AsString);
     except
     end;

     Self.EditDosyaNo.Text:=IntegerGetFormatString(DataSetKartHasta.FieldByName('DOSYANO').AsInteger,_DosyaNoFormat,6);

     DataSetOpen(DataSetSigortaKurumu,'SELECT * From SOSYAL_GUVENCE_KURUMU WHERE KOD = '+Chr(39)+DataSetKartHasta.FieldByName('SOSYAL_GUVENCE_KURUMU').AsString+Chr(39));
     EditSigortaKurumu.Text:=DataSetSigortaKurumu.FieldByName('ADI').AsString;

     EditSube.Text:='ÞUBE : none';
     if DataSetKartHasta.FieldByName('SUBE_ID').AsString<>'' then
     Begin
       DataSetOpen(DataSetSube,'Select * from SUBELER where CARI_ID = '+Chr(39)+DataSetKartHasta.FieldByName('SUBE_ID').AsString+Chr(39));
       if DataSetSube.RecordCount>0 then EditSube.Text:='ÞUBE : '+DataSetSube.FieldByName('UNVANI').AsString;
     end;

     if not SubelerVar then EditSube.Text:='ÞUBE : MERKEZ';

     DataSetKartHasta.Edit;

   end;

   ActiveControl:=Adi;
end;

procedure TLib_HastaTakip_FormHastaKarti.KapatExecute(Sender: TObject);
begin
   FormKapanisModu:='Iptal';
   Close;
end;

procedure TLib_HastaTakip_FormHastaKarti.KaydetExecute(Sender: TObject);
 Var
  Unvan : String;
  SMSSonuc : String;
  GSMNumara : String;
begin
   Unvan := Adi.Text+' '+SoyAdi.Text;

   If (Adi.Text='') Or (Soyadi.Text='') Then
   Begin
     Lib_Macro.MacroMessage(Message_Attention,'Adý Veya Soyadý Boþ Girilemez');
     Exit;
   End;

   if Copy(Macro_Xml,1,9)='SaglikNet' then
   Begin
     if Trim(EditHastaYeniTCNoo.Text)='' then
     Begin
       Lib_Macro.MacroMessage(Message_Attention,'Hasta kimlik no alaný boþ girilemez !');
       Exit;
     end;

     if Trim(DataSetKartHasta.FieldByName('DOGUMTARIHI').AsString)='' then
     Begin
       Lib_Macro.MacroMessage(Message_Attention,'Hasta doðum günü alaný boþ girilemez !');
       Exit;
     end;

     if Trim(ComboCinsiyet.Text)='' then
     Begin
       Lib_Macro.MacroMessage(Message_Attention,'Hasta cinsiyet alaný boþ girilemez !');
       Exit;
     end;
     
   end;

   if KayitModu='Yeni' then
   Begin
     If (Copy(Macro_Xml,2,1)<>'T') And (Macro_Xml<>'SaglikNet') Then 
     Begin
       DataSetOpen(DataSetKayitSayisi,'Select HASTA_ID From KARTHASTA Where SILINDI <> '+Chr(39)+'True'+Chr(39));
       if DataSetKayitSayisi.RecordCount>=50 Then
       Begin
         Lib_Macro.MacroMessage(Message_Okey,'Demo sürümünde sadece 50 hasta girilebilir...#Lisans için lütfen iletiþime geçiniz geçiniz#www.macrodental.com');
         Exit;
       end;
     end;

     If ExistRecord('Select * From KARTHASTA WHERE'
              +' UNVANI = '+Chr(39)+Unvan+Chr(39)
              +' AND SILINDI <> '+Chr(39)+'True'+Chr(39)) Then
     Begin
       If not Lib_Macro.MacroMessage(Message_Question,'Ayný Ad-Soyad Var!#Kaydetmek Ýstermisiniz ?') Then Exit;
     End;

     If Trim(DataSetKartHasta.FieldByName('TCNO').AsString)<>'' Then
     Begin
       If ExistRecord('Select * From KARTHASTA WHERE'
                +' TCNO = '+Chr(39)+DataSetKartHasta.FieldByName('TCNO').AsString+Chr(39)
                +' AND SILINDI <> '+Chr(39)+'True'+Chr(39)) Then
       Begin
         Lib_Macro.MacroMessage(Message_Attention,'Ayný vatandaþlýk numarasý kullanýlmýþ! ');
         Exit;
       End;
     end;

     DataSetKartHasta.FieldByName('UNVANI').AsString:=Unvan;
     DataSetKartHasta.FieldByName('AILEGURUBU').AsString:=HastaID;
     DataSetKartHasta.FieldByName('SILINDI').AsString:='False';
     DataSetKartHasta.FieldByName('KAYITTARIHI').AsString:=DateToStr(Date);
     DataSetKartHasta.FieldByName('CHECKBOX').AsString:='Yeni';
     DataSetKartHasta.FieldByName('KAYITSAATI').AsString:=TimeToStr(Time);
     DataSetKartHasta.FieldByName('KAYDEDEN').AsString:=UserName;

     if DataSetKartHasta.FieldByName('DOSYANO').AsString<>'' then
     Begin
        If Lib_MacroDB.ExistRecord('Select DOSYANO From KARTHASTA Where DOSYANO = '+Chr(39)+DataSetKartHasta.FieldByName('DOSYANO').AsString+Chr(39)) Then
        Begin
          If Lib_Macro.MacroMessage(Message_Question,'Ayný dosya numarasý kullanýlmýþ !#Yeni dosya numarasý otomatik almak ister misiniz ?') Then
          Begin
            DataSetKartHasta.FieldByName('DOSYANO').AsInteger:= NewIDNo('DOSYANO','Select * From KARTHASTA Order By DOSYANO');
            Self.EditDosyaNo.Text:=IntegerGetFormatString(DataSetKartHasta.FieldByName('DOSYANO').AsInteger,_DosyaNoFormat,6);
          end;
          Exit;
        end;
     end;
   end;      

   if KayitModu='Duzelt' then
   Begin
    If not UserRight_Update(UserID, YetkiKodHastaKartlari) then Exit;

    If (GeciciAdi<>Adi.Text) or (GeciciSoyad<>Soyadi.Text) Then
    Begin
      If not Lib_Macro.MacroMessage(Message_Question,'Hastanýn Ýsmini Veya Soyadýný Deðiþtirmek#Ýstediðinizden Eminmisiniz?') Then Exit;
    End;

    If (GeciciAdi<>Adi.Text) or (GeciciSoyad<>Soyadi.Text) Then
    Begin
      If ExistRecord('Select * From KARTHASTA WHERE'
               +' UNVANI = '+Chr(39)+Unvan+Chr(39)
               +' AND SILINDI <> '+Chr(39)+'True'+Chr(39)) Then
      Begin
        If not Lib_Macro.MacroMessage(Message_Question,'Ayný Ad-Soyad Var!#Kaydetmek Ýstermisiniz ?') Then Exit;
      End;
    End;

    If (GeciciTc<>EditHastaYeniTCNoo.Text) Then
    Begin
      If Trim(DataSetKartHasta.FieldByName('TCNO').AsString)<>'' Then
      Begin
        If ExistRecord('Select * From KARTHASTA WHERE'
                 +' TCNO = '+Chr(39)+DataSetKartHasta.FieldByName('TCNO').AsString+Chr(39)
                 +' AND SILINDI <> '+Chr(39)+'True'+Chr(39)) Then
        Begin
          Lib_Macro.MacroMessage(Message_Attention,'Ayný vatandaþlýk numarasý kullanýlmýþ! ');
          Exit;
        End;
      end;
    end;

    DataSetKartHasta.FieldByName('UNVANI').AsString:=Unvan;
   end;

   DataSetKartHAsta.Post;
   GSMNumara:=Trim(DataSetKartHasta.FieldByName('CEPTELEFONU').AsString);

   SaveTable(DataSetKartHasta);

   if KayitModu='Yeni' then
   Begin
     DataSetOpen(DataSetSMSService,'Select * From SMSEXPLORER WHERE ROWNO = '+Chr(39)+'1'+Chr(39));
     DataSetOpen(DataSetMesajlar,'Select * From MESAJLAR Where ROWNO = '+Chr(39)+'1'+Chr(39));
     if GSMNumara<>'' then
     Begin
       if DataSetMesajlar.FieldByName('HOSGELDIN_OTOMATIK').AsString='True' then
       Begin
         SMSSonuc:=SMSGonder(DataSetSMSService.FieldByName('BAYI_ID').AsString,
                      DataSetSMSService.FieldByName('KULLANICI').AsString,
                      DataSetSMSService.FieldByName('SIFRE').AsString,
                      'Sayýn '+Unvan+' '+DataSetMesajlar.FieldByName('HOSGELDIN').AsString,
                      GSMNumara);
       end;
     end;
   end;


   if YeniResimVar then
   Begin
     Try CreateDir(ImagePath+'\'+HastaID);Except End;
     Try CreateDir(ImagePath+'\'+HastaID+'\Resim');Except End;
     Try
       HastaResim.Picture.SaveToFile(ImagePath+'\'
             +HastaID+'\Resim\Resim'+Uzanti);
     Except
       Lib_Macro.MacroMessage(Message_Attention,
                           'Sunucudaki resim klasörüne ulaþýlamýyor!#'
                           +ImagePath+'\'+HastaID+'\Resim\Resim'+Uzanti);
     End;
   end;

   if ResimSilindi then
   Begin
     Try
       DeleteFile(ImagePath+'\'+HastaID+'\Resim\Resim'+Uzanti);
     Except
     End;
   end;

   FormKapanisModu:='Tamam';
   Close;
end;

procedure TLib_HastaTakip_FormHastaKarti.ButtonReferansSecClick(Sender: TObject);
 Var
   SecilenHastaID:String;
   SecilenHastaAdi:String;
begin
  If Copy(Macro_Xml,2,1)<>'T' Then
  Begin
    DataSetOpen(DataSetKayitSayisi,'Select HASTA_ID From KARTHASTA Where SILINDI <> '+Chr(39)+'True'+Chr(39));
    if DataSetKayitSayisi.RecordCount>=12 Then
    Begin
     Lib_Macro.MacroMessage(Message_Okey,'Demo sürümünde sadece 12 hasta girilebilir...#Lisans için lütfen iletiþime geçiniz geçiniz#www.macrodental.com');
     Exit;
    end;
  end;


  YeniHasta(UserID,SecilenHastaID);
  DataSetOpen(DataSetHizliHasta,'Select * From KARTHASTA Where HASTA_ID = '+Chr(39)+SecilenHastaID+Chr(39));
  SecilenHastaAdi:=DataSetHizliHasta.FieldByName('UNVANI').AsString;
  if SecilenHastaID<>'000'  then
  Begin
   DataSetKartHasta.FieldByName('REFERANSI').AsString:=SecilenHastaID;
   LabelReferansi.Text:=SecilenHastaAdi;
  end;

end;

procedure TLib_HastaTakip_FormHastaKarti.ButtonReferansSilClick(Sender: TObject);
begin

   If Lib_Macro.MacroMessage(Message_Question,'Referansý kaldýrmak istediðinizden emin misiniz ?') Then
   Begin
     DataSetKartHasta.FieldByName('REFERANSI').AsString:='';
     LabelReferansi.Text:='';
   end;
end;

procedure TLib_HastaTakip_FormHastaKarti.OBitBtn12Click(Sender: TObject);
begin
  If HastaBul('2',DataSetHastaSec) Then
  Begin
    DataSetKartHasta.Edit;
    DataSetKartHasta.FieldByName('REFERANSI').AsString:=DataSetHastaSec.FieldByName('HASTA_ID').AsString;
    LabelReferansi.Text:=DataSetHastaSec.FieldByName('UNVANI').AsString;
  end;
end;

procedure TLib_HastaTakip_FormHastaKarti.OBitBtn13Click(Sender: TObject);
begin
  If Lib_Macro.MacroMessage(Message_Question,'Kaldýrmak istediðinizden emin misiniz ?') Then
  Begin
    DataSetKartHasta.Edit;
    DataSetKartHasta.FieldByName('SOSYAL_GUVENCE_KURUMU').AsString:='';
    EditSigortaKurumu.Text:='';
  end;

end;

procedure TLib_HastaTakip_FormHastaKarti.ButtonSigKurumSecClick(Sender: TObject);
begin
  If _Libs_Search.SigortaKurumSec(DataSetSigortaKurumu) Then
  Begin
     DataSetKartHasta.Edit;
     DataSetKartHasta.FieldByName('SOSYAL_GUVENCE_KURUMU').AsString:=DataSetSigortaKurumu.FieldByName('KOD').AsString;
     EditSigortaKurumu.Text:=DataSetSigortaKurumu.FieldByName('ADI').AsString;
  end;
end;

procedure TLib_HastaTakip_FormHastaKarti.ButtonSubeSecClick(Sender: TObject);
begin
  If _Libs_Search.SubeSec(DataSetSube) Then
  Begin
    EditSube.Text:='ÞUBE : '+DataSetSube.FieldByName('UNVANI').AsString;
    DataSetKartHasta.Edit;
    DataSetKartHasta.FieldByName('SUBE_ID').AsString := DataSetSube.FieldByName('CARI_ID').AsString;
  end;

end;

procedure TLib_HastaTakip_FormHastaKarti.ButtonSubeSilClick(Sender: TObject);
begin
  EditSube.Text:='ÞUBE : none';
  DataSetKartHasta.Edit;
  DataSetKartHasta.FieldByName('SUBE_ID').AsString := '';
end;

procedure TLib_HastaTakip_FormHastaKarti.ButtonUlkeSecClick(Sender: TObject);
begin
  If _Libs_Search.UlkeSec(DataSetUlke) Then
  Begin
     DataSetKartHasta.Edit;
     DataSetKartHasta.FieldByName('ULKE').AsString:=DataSetUlke.FieldByName('ID').AsString;
     EditUlke.Text:=DataSetUlke.FieldByName('ULKE_ADI').AsString;
  end;
end;

procedure TLib_HastaTakip_FormHastaKarti.ButtonUlkeSecIptalClick(
  Sender: TObject);
begin
  If Lib_Macro.MacroMessage(Message_Question,'Kaldýrmak istediðinizden emin misiniz ?') Then
  Begin
    DataSetKartHasta.Edit;
    DataSetKartHasta.FieldByName('ULKE').AsString:='';
    EditUlke.Text:='';
  end;
end;

procedure TLib_HastaTakip_FormHastaKarti.OBitBtn4776Click(Sender: TObject);
begin
  If Trim(EditAnlasmaliKurumu.Text)<>'' Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'Anlaþmalý kurumlara ait hastalara ücret tarifesi seçebilmeniz için hastanýn anlaþmalý kurumunu iptal etmeniz gerekir');
    Exit;
  end;

  If TarifeSec(DataSetTarife) Then
  Begin
     DataSetKartHasta.Edit;
     LabelTarife.Text:=DataSetTarife.FieldByName('ADI').AsString;
     DataSetKartHasta.FieldByName('UCRETTARIFESI').AsString:=DataSetTarife.FieldByName('ROWNO').AsString;
  end;

end;

procedure TLib_HastaTakip_FormHastaKarti.OBitBtn4Click(Sender: TObject);
begin
  If AnlasmaliFirmaSec(DataSetAnlasmaliFirma) Then
  Begin
     DataSetKartHasta.Edit;
     EditAnlasmaliKurumu.Text:=DataSetAnlasmaliFirma.FieldByName('UNVANI').AsString;
     DataSetKartHasta.FieldByName('KURUMREFERANSI').AsString:=DataSetAnlasmaliFirma.FieldByName('CARI_ID').AsString;
     Lib_Macro.MacroMessage(Message_Okey,'Hasta kuruma ait ücret tarifesini kullanacak');
     LabelTarife.Text:='Kurum Tarifesi';
     DataSetKartHasta.FieldByName('UCRETTARIFESI').AsString:='K';
  end;
end;

procedure TLib_HastaTakip_FormHastaKarti.OBitBtn5Click(Sender: TObject);
begin
  Lib_Macro.MacroMessage(Message_Attention,'Yeni Hasta Guruplarý sadece ayarlar bölümünden eklenebilir');
end;

procedure TLib_HastaTakip_FormHastaKarti.DogumIlceSecClick(Sender: TObject);
begin
  If IlceSec(DogumIlKodu,DataSetIlce) Then
  Begin
    DataSetKartHasta.Edit;
    DataSetKartHasta.FieldByName('DOGUMILCE').AsString:=DataSetIlce.FieldByName('ILCEADI').AsString;
    EditDogumIlce.Text:=DataSetIlce.FieldByName('ILCEADI').AsString;
  end;
end;

procedure TLib_HastaTakip_FormHastaKarti.OBitBtn6Click(Sender: TObject);
begin
   If Lib_Macro.MacroMessage(Message_Question,'Anlaþmalý kurumu kaldýrmak istediðinizden emin misiniz ?') Then
   Begin
     If Trim(EditAnlasmaliKurumu.Text)<>'' Then
     Begin
       DataSetKartHasta.FieldByName('KURUMREFERANSI').AsString:='';
       DataSetKartHasta.FieldByName('UCRETTARIFESI').AsString:='';
       EditAnlasmaliKurumu.Text:='';
       LabelTarife.Text:='';
     end;
   end;
end;

procedure TLib_HastaTakip_FormHastaKarti.OBitBtn8Click(Sender: TObject);
begin
   If Trim(EditAnlasmaliKurumu.Text)<>'' Then
   Begin
    Lib_Macro.MacroMessage(Message_Attention,'Anlaþmalý kurumlara ait hastalarýn ücret tarifelerini iptal etmeden önce hastanýn anlaþmalý kurumunu iptal etmeniz gerekir');
    Exit;
   end;

   If Lib_Macro.MacroMessage(Message_Question,'Ücret tarifesini kaldýrmak istediðinizden emin misiniz ?') Then
   Begin
     DataSetKartHasta.FieldByName('UCRETTARIFESI').AsString:='';
     LabelTarife.Text:='';
   end;
end;

procedure TLib_HastaTakip_FormHastaKarti.ButtonAdresIlceSecClick(Sender: TObject);
begin
  If IlceSec(AdresIlKodu,DataSetIlce) Then
  Begin
    DataSetKartHasta.FieldByName('ILCE').AsString:=DataSetIlce.FieldByName('ILCEADI').AsString;
    EditAdresIlce.Text:=DataSetIlce.FieldByName('ILCEADI').AsString;
  end;
end;

procedure TLib_HastaTakip_FormHastaKarti.ButtonAdresIlSecClick(Sender: TObject);
begin
  If IlSec(DataSetKartHasta.FieldByName('ULKE').AsInteger, DataSetIl) Then
  Begin
    DataSetKartHasta.FieldByName('IL').AsString:=DataSetIl.FieldByName('ILADI').AsString;
    AdresIlKodu:=DataSetIl.FieldByName('ILKODU').AsString;
    EditAdresIl.Text:=DataSetIl.FieldByName('ILADI').AsString;
  end;

end;

procedure TLib_HastaTakip_FormHastaKarti.ButtonDoktorSecClick(Sender: TObject);
begin
   if DoktorBul(DataSetDoktor,AktifSube_ID) then
   Begin
      DataSetKartHasta.Edit;
      DataSetKartHasta.FieldByName('HASTADOKTOR').AsString:=DataSetDoktor.FieldByName('CARI_ID').AsString;
      LabelDoktor.Text:=DataSetDoktor.FieldByName('UNVANI').AsString;
   end;
end;

procedure TLib_HastaTakip_FormHastaKarti.ButtonDoktorSilClick(Sender: TObject);
begin
   If Lib_Macro.MacroMessage(Message_Question,'Hasta Doktorunu kaldýrmak istediðinizden emin misiniz ?') Then
   Begin
     DataSetKartHasta.FieldByName('HASTADOKTOR').AsString:='';
     LabelDoktor.Text:='';
   end;
end;

procedure TLib_HastaTakip_FormHastaKarti.ButtonDosyaNoClick(Sender: TObject);
begin
  If _Lib_Const.UserID<>'0' Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'Dosya numarasý format ayarlama menüsüne sadece admin kullanýcýsý giriþ yapabilir');
    Exit;
  end;

  Lib_HastaTakip_Form_DosyaNoFormat:=TLib_HastaTakip_Form_DosyaNoFormat.Create(Application);
  Try
    Lib_HastaTakip_Form_DosyaNoFormat._DosyaNo:=DataSetKartHasta.FieldByName('DOSYANO').AsInteger;

    Lib_HastaTakip_Form_DosyaNoFormat.ShowModal;

    _DosyaNoFormat:=Lib_HastaTakip_Form_DosyaNoFormat._Format;

    DataSetKartHasta.Edit;
    DataSetKartHasta.FieldByName('DOSYANO').AsInteger:=Lib_HastaTakip_Form_DosyaNoFormat._DosyaNo;
    Self.EditDosyaNo.Text:=IntegerGetFormatString(DataSetKartHasta.FieldByName('DOSYANO').AsInteger,_DosyaNoFormat,6);
  finally
    Lib_HastaTakip_Form_DosyaNoFormat.Free;
    Lib_HastaTakip_Form_DosyaNoFormat:=nil;
  end;
end;

procedure TLib_HastaTakip_FormHastaKarti.ButtonHastaGrubuSecClick(Sender: TObject);
begin
  If HastaGrubuSec(DataSetHastaGrubu) Then
  Begin
    DataSetKartHasta.Edit;
    EditHastaGrubu.Text:=DataSetHastaGrubu.FieldByName('HASTAGRUBU').AsString;
    DataSetKartHasta.FieldByName('HASTARENGI').AsString:=DataSetHastaGrubu.FieldByName('ROWNO').AsString;
  end;
end;

procedure TLib_HastaTakip_FormHastaKarti.ButtonHastaGrubuSilClick(Sender: TObject);
begin
  If Lib_Macro.MacroMessage(Message_Question,'Hasta grubunu kaldýrmak istediðinizden emin misiniz ?') Then
  Begin
    EditHastaGrubu.Text:='';
    DataSetKartHasta.FieldByName('HASTARENGI').AsString:='';
  end;
end;

procedure TLib_HastaTakip_FormHastaKarti.OPanel13Click(Sender: TObject);
begin
  HastaDetayiGoster(DataSetKartHasta.FieldByName('REFERANSI').AsString);
end;

procedure TLib_HastaTakip_FormHastaKarti.ResimCekExecute(Sender: TObject);
begin
  Try CreateDir(ImagePath+'\'+DataSetKartHasta.FieldByName('HASTA_ID').AsString);Except End;
  Try CreateDir(ImagePath+'\'+DataSetKartHasta.FieldByName('HASTA_ID').AsString+'\Resim');Except End;


end;

end.
