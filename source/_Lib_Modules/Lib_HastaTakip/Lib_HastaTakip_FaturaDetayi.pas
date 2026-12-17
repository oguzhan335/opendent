unit Lib_HastaTakip_FaturaDetayi;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, ActnList, ExtCtrls, Oimage, DB, DBClient, ODBtext, Grids, DBGrids,
  ODBGrid, Mask, ODBEdit, StdCtrls, ODBMemo, OLabel, OBitBtn, OPanel;

type
  TLib_HastaTakip_FormFaturaDetayi = class(TOForm)
    OPanel16: TOPanel;
    OPanel19: TOPanel;
    OPanel1: TOPanel;
    OPanel68: TOPanel;
    OPanel2: TOPanel;
    ODBGrid2: TODBGrid;
    OPanel45: TOPanel;
    OPanel71: TOPanel;
    OPanel25: TOPanel;
    OPanel26: TOPanel;
    DataSetFatura: TClientDataSet;
    DataSourceFatura: TDataSource;
    DataSourceFaturaDetay: TDataSource;
    DataSetFaturaDetay: TClientDataSet;
    DataSetKartHasta: TClientDataSet;
    DataSourceKartHasta: TDataSource;
    DataSetRapor: TClientDataSet;
    DataSetKlinikk: TClientDataSet;
    DataSetKur: TClientDataSet;
    DataSetAnlasmaliKurum: TClientDataSet;
    DataSetHasta: TClientDataSet;
    OPanel3: TOPanel;
    OPanel17: TOPanel;
    OPanel8: TOPanel;
    ODBMemo1: TODBMemo;
    OPanel24: TOPanel;
    OPanel9: TOPanel;
    ODBEdit2: TODBEdit;
    OPanel39: TOPanel;
    OPanel10: TOPanel;
    ODBEdit8: TODBEdit;
    OPanel40: TOPanel;
    OPanel12: TOPanel;
    ODBMemo2: TODBMemo;
    OPanel41: TOPanel;
    OPanel18: TOPanel;
    OPanel11: TOPanel;
    EditFatNo: TODBEdit;
    OPanel29: TOPanel;
    Unvan: TOPanel;
    ODBEdit1: TODBEdit;
    OPanel30: TOPanel;
    OPanel31: TOPanel;
    OPanel4: TOPanel;
    ODBEdit3: TODBEdit;
    OPanel32: TOPanel;
    OPanel5: TOPanel;
    ODBEdit4: TODBEdit;
    OPanel36: TOPanel;
    OPanel6: TOPanel;
    ODBEdit5: TODBEdit;
    OPanel37: TOPanel;
    OPanel7: TOPanel;
    ODBEdit6: TODBEdit;
    OPanel38: TOPanel;
    OPanel42: TOPanel;
    OPanel43: TOPanel;
    OPanel46: TOPanel;
    OPanel67: TOPanel;
    OPanel28: TOPanel;
    OPanel27: TOPanel;
    ODBtext3: TODBtext;
    ODBtext6: TODBtext;
    ODBtext5: TODBtext;
    ODBtext2: TODBtext;
    ODBtext4: TODBtext;
    ODBtext1: TODBtext;
    Oimage1: TOimage;
    OPanel33: TOPanel;
    OPanel34: TOPanel;
    OPanel15: TOPanel;
    ButtonKaydet: TOBitBtn;
    OBitBtn2: TOBitBtn;
    OBitBtn8: TOBitBtn;
    ButtonSil: TOBitBtn;
    OBitBtn3: TOBitBtn;
    Image1: TImage;
    Image3: TImage;
    Image4: TImage;
    Image6: TImage;
    ImageLogo: TImage;
    OPanel35: TOPanel;
    ActionList1: TActionList;
    ActionKaydet: TAction;
    ActionFaturaSil: TAction;
    ActionYazdir: TAction;
    ActionSablon: TAction;
    ActionKapat: TAction;
    PanelKurum: TOPanel;
    LabelAnlasmaliKurum: TOLabel;
    ButtonAnlasmaliKurum: TOBitBtn;
    BoslukKurum: TOPanel;
    DataSetTedaviIslemleri: TClientDataSet;
    DataTemp: TClientDataSet;
    OPanel13: TOPanel;
    ODBEdit7: TODBEdit;
    OPanel14: TOPanel;
    DataSetSube: TClientDataSet;
    procedure DataSetFaturaDetayAfterPost(DataSet: TDataSet);
    procedure ODBGrid2KeyPress(Sender: TObject; var Key: Char);
    procedure DataSetFaturaDetayAfterDelete(DataSet: TDataSet);
    procedure DataSetFaturaDetayAfterInsert(DataSet: TDataSet);
    procedure ActionKapatExecute(Sender: TObject);
    procedure ActionSablonExecute(Sender: TObject);
    procedure ActionYazdirExecute(Sender: TObject);
    procedure ActionFaturaSilExecute(Sender: TObject);
    procedure ActionKaydetExecute(Sender: TObject);
    procedure ButtonAnlasmaliKurumClick(Sender: TObject);
    procedure OBitBtn4Click(Sender: TObject);
    procedure ButtonKapatClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    FaturaRowNo : String;
    AcilisModu : String;
    _Showing : Boolean;
    _Updating : Boolean;
    Procedure Hesapla;
    { Public declarations }
  end;

var
  Lib_HastaTakip_FormFaturaDetayi: TLib_HastaTakip_FormFaturaDetayi;

implementation

uses _Lib_Const, Lib_Macro, Lib_MacroDB, Lib_MacroReport, _Lib_RightCode,
  _Lib_Money;

{$R *.dfm}

Procedure TLib_HastaTakip_FormFaturaDetayi.Hesapla;
 Var
  TTUTAR : Double;
  TKDVHARIC : Double;
begin
  if not (_Showing) then Exit;

  DataSetFaturaDetay.Edit;
  DataSetFaturaDetay.FieldByName('KDVHARICKARSILIK').AsFloat:=(DataSetFaturaDetay.FieldByName('FIYATKARSILIK').AsFloat*100) /(100+DataSetFaturaDetay.FieldByName('KDV').AsFloat);
  DataSetFaturaDetay.Post;

  DataTemp.Data:=Self.DataSetFaturaDetay.Data;

  TTUTAR := 0;
  TKDVHARIC := 0;

  DataTemp.First;
  Repeat
     TTUTAR:=TTUTAR+DataTemp.FieldByName('FIYATKARSILIK').AsFloat;
     TKDVHARIC:=TKDVHARIC+DataTemp.FieldByName('KDVHARICKARSILIK').AsFloat;
     DataTemp.Next;
  until DataTemp.Eof;

  DataSetFatura.Edit;
  DataSetFatura.FieldByName('TOPLAMTUTAR').AsFloat:=TTUTAR;
  DataSetFatura.FieldByName('TOPLAMTUTAR_YAZIILE').AsString:=SayiYaziKurus(TTUTAR,'TÜRK LÝRASI','KURUÞ',2);
  DataSetFatura.FieldByName('TOPLAMKDV').AsFloat:=TTUTAR-TKDVHARIC;
  DataSetFatura.FieldByName('KDVHARIC').AsFloat:=TKDVHARIC;
  DataSetFatura.FieldByName('PARABIRIMI').AsString:=ActiveMoney;
  DataSetFatura.Post;

  _Updating:=False;

end;

procedure TLib_HastaTakip_FormFaturaDetayi.OBitBtn4Click(Sender: TObject);
begin
  If Lib_Macro.MacroMessage(Message_Question,'Anlaþmalý kurumuna kesmek istediðinizden eminmisiniz ?') Then
  Begin

  end;

end;

procedure TLib_HastaTakip_FormFaturaDetayi.ODBGrid2KeyPress(Sender: TObject;
  var Key: Char);
begin
  if Key=Chr(13) then
  Begin
    Hesapla;
  end;

end;

procedure TLib_HastaTakip_FormFaturaDetayi.ActionFaturaSilExecute(
  Sender: TObject);
 Var
  Sayac:Integer;
begin
   If not UserRight_Delete(UserID, YetkiKodFatura) then Exit;

   If not Lib_Macro.MacroMessage(Message_Question,'Faturayý silmek istediðinizden eminmisiniz ?') Then Exit;

   DataSetFatura.Delete;
   SaveTable(DataSetFatura);
   FormKapanisModu := 'Tamam';
   Close;
end;

procedure TLib_HastaTakip_FormFaturaDetayi.ActionKapatExecute(Sender: TObject);
begin
   Close;
end;

procedure TLib_HastaTakip_FormFaturaDetayi.ActionKaydetExecute(Sender: TObject);
  Var
   Sayac: Integer;
   RowNumarasi : String;
   FaturaNo : String;
begin

   if KayitModu='Detay' then
   Begin
     Lib_Macro.MacroMessage(Message_Attention,'Fatura üzerinde deðiþiklik yapamassýnýz !#Ancak faturayý iptal (silip) yeniden oluþturabilirsiniz');
     DataSetFatura.Cancel;
     Exit;
   end;

   If not UserRight_Insert(UserID, YetkiKodFatura) then Exit;

   If EditFatNo.Text = '' Then
   Begin
      Lib_Macro.MacroMessage(Message_Attention,'Fatura Numarasýný Boþ Geçemessiniz#Lütfen Fatura Numarasýný Giriniz');
      Exit;
   End;

   RowNumarasi:=DataSetFatura.FieldByName('ROWNO').AsString;
   FaturaNo:=DataSetFatura.FieldByName('FATURANO').AsString;

   If DataSetTedaviIslemleri.Active Then
   Begin
     DataSetTedaviIslemleri.First;
     Repeat
       if AcilisModu='Normal' then
       Begin
         If DataSetTedaviIslemleri.FieldByName('_CHECK').AsString='True' Then
         Begin
           Lib_MacroDB.SendSQL_NoCursor('Update TEDAVI Set FATURALIMI = '+Chr(39)+'E'+Chr(39)+
                         ', FATURANO = '+Chr(39)+FaturaNo+Chr(39)+
                         ', FATURATARIHI = '+Chr(39)+Lib_MAcroDB.TarihToISOString(DataSetFatura.FieldByName('TARIH').AsDateTime)+Chr(39)+
                         ' Where ROWNO = '+Chr(39)+DataSetTedaviIslemleri.FieldByName('_ROWNO').AsString+Chr(39));
         end;
       end;
       DataSetTedaviIslemleri.Next;
     until DataSetTedaviIslemleri.Eof;
   end;

   Hesapla;

   SaveTable_NoCursor(DataSetFaturaDetay);

   SaveTable(DataSetFatura);

   ButtonSil.Enabled:=True;
   DataSetOpen(DataSetFatura,
                'SELECT * From FATURA '
                   +'Where ROWNO = '+Chr(39)+RowNumarasi+Chr(39)
                   +' Order By TARIH Desc');


   DataSetOpen(DataSetFaturaDetay,
                'SELECT * From FATURADETAY '
                   +'Where EVRAKNO = '+Chr(39)+RowNumarasi+Chr(39));

   Lib_Macro.MacroMessage(Message_Okey,'Fatura baþarý ile kaydedildi...');

   KayitModu:='Detay';
   FormKapanisModu := 'Tamam';

end;

procedure TLib_HastaTakip_FormFaturaDetayi.ActionSablonExecute(Sender: TObject);
begin
     if KayitModu='Yeni' then
     Begin
       Lib_Macro.MacroMessage(Message_Attention,'Öncelikle faturayý kaydetmelisiniz !');
       Exit;
     End;

     ReportDataSetDelete(ActivePath);
     DataSetOpen(DataSetRapor,
               'SELECT * From FATURA '
                  +'Where ROWNO = '+Chr(39)+DataSetFatura.FieldByName('ROWNO').AsString+Chr(39));

     if AktifSube_ID<>'none' then
     Begin
       DataSetKlinikk.Edit;
       DataSetKlinikk.FieldByName('TELEFON1').AsString:=DataSetSube.FieldByName('TELEFON1').AsString;
       DataSetKlinikk.FieldByName('TELEFON2').AsString:=DataSetSube.FieldByName('TELEFON2').AsString;
       DataSetKlinikk.FieldByName('FAX').AsString:=DataSetSube.FieldByName('FAX').AsString;
       DataSetKlinikk.FieldByName('ADRES').AsString:=DataSetSube.FieldByName('ADRES').AsString;
       DataSetKlinikk.FieldByName('IL').AsString:=DataSetSube.FieldByName('SEHIR').AsString;
       DataSetKlinikk.FieldByName('ILCE').AsString:=DataSetSube.FieldByName('SEMT').AsString;
       DataSetKlinikk.FieldByName('EMAIL').AsString:=DataSetSube.FieldByName('EMAIL').AsString;
       DataSetKlinikk.FieldByName('VERGIDAIRESI').AsString:=DataSetSube.FieldByName('VERGIDAIRESI').AsString;
       DataSetKlinikk.FieldByName('VERGINO').AsString:=DataSetSube.FieldByName('VERGINO').AsString;
       DataSetKlinikk.Post;
     end;
                  
     XMLDataSetKaydet(DataSetKlinikk, ImageLogo.Picture.Graphic, ActivePath,DataSetRapor,3);
     XMLDataSetKaydet(DataSetKlinikk, ImageLogo.Picture.Graphic, ActivePath,DataSetRapor,4);
     XMLDataSetKaydet(DataSetKlinikk, ImageLogo.Picture.Graphic, ActivePath,DataSetFaturaDetay,5);
     XMLDataSetKaydet(DataSetKlinikk, ImageLogo.Picture.Graphic, ActivePath,DataSetRapor,6);
     YaziciSablonayari(AppHandle, ReportPath,'Fatura.Txt',ActivePath);

end;

procedure TLib_HastaTakip_FormFaturaDetayi.ActionYazdirExecute(Sender: TObject);
begin
     if KayitModu='Yeni' then
     Begin
       Lib_Macro.MacroMessage(Message_Attention,'Öncelikle faturayý kaydetmelisiniz !');
       Exit;
     End;

     ReportDataSetDelete(ActivePath);
     DataSetOpen(DataSetRapor,
               'SELECT * From FATURA '
                  +'Where ROWNO = '+Chr(39)+DataSetFatura.FieldByName('ROWNO').AsString+Chr(39));

     if AktifSube_ID<>'none' then
     Begin
       DataSetKlinikk.Edit;
       DataSetKlinikk.FieldByName('TELEFON1').AsString:=DataSetSube.FieldByName('TELEFON1').AsString;
       DataSetKlinikk.FieldByName('TELEFON2').AsString:=DataSetSube.FieldByName('TELEFON2').AsString;
       DataSetKlinikk.FieldByName('FAX').AsString:=DataSetSube.FieldByName('FAX').AsString;
       DataSetKlinikk.FieldByName('ADRES').AsString:=DataSetSube.FieldByName('ADRES').AsString;
       DataSetKlinikk.FieldByName('IL').AsString:=DataSetSube.FieldByName('SEHIR').AsString;
       DataSetKlinikk.FieldByName('ILCE').AsString:=DataSetSube.FieldByName('SEMT').AsString;
       DataSetKlinikk.FieldByName('EMAIL').AsString:=DataSetSube.FieldByName('EMAIL').AsString;
       DataSetKlinikk.FieldByName('VERGIDAIRESI').AsString:=DataSetSube.FieldByName('VERGIDAIRESI').AsString;
       DataSetKlinikk.FieldByName('VERGINO').AsString:=DataSetSube.FieldByName('VERGINO').AsString;
       DataSetKlinikk.Post;
     end;

     XMLDataSetKaydet(DataSetKlinikk, ImageLogo.Picture.Graphic, ActivePath,DataSetRapor,3);
     XMLDataSetKaydet(DataSetKlinikk, ImageLogo.Picture.Graphic, ActivePath,DataSetRapor,4);
     XMLDataSetKaydet(DataSetKlinikk, ImageLogo.Picture.Graphic, ActivePath,DataSetFaturaDetay,5);
     XMLDataSetKaydet(DataSetKlinikk, ImageLogo.Picture.Graphic, ActivePath,DataSetRapor,6);
     DirektYazdir(AppHandle, ReportPath,'Fatura.Txt',ActivePath);

end;

procedure TLib_HastaTakip_FormFaturaDetayi.ButtonAnlasmaliKurumClick(Sender: TObject);
begin
 if Lib_Macro.MacroMessage(Message_Question,'Anlaþmalý kurumuna kesmek istediðinizden eminmisiniz ?') then
 Begin
   If Trim(DataSetHasta.FieldByName('KURUMREFERANSI').AsString)='' Then
   Begin
     Lib_Macro.MacroMessage(Message_Attention,'Hastaya kayýtlý anlaþmalý kurum bulunamadý !');
   end;

   If Trim(DataSetHasta.FieldByName('KURUMREFERANSI').AsString)<>'' Then
   Begin
     DataSetOpen(DataSetAnlasmaliKurum,'SELECT * From KARTANLASMALIKURUM WHERE CARI_ID = '+Chr(39)+DataSetHasta.FieldByName('KURUMREFERANSI').AsString+Chr(39));
     DataSetFatura.Edit;
     DataSetFatura.FieldByName('UNVANI').AsString:=DataSetAnlasmaliKurum.FieldByName('UNVANI').AsString;
     DataSetFatura.FieldByName('VERGIDAIRESI').AsString:=DataSetAnlasmaliKurum.FieldByName('VERGIDAIRESI').AsString;
     DataSetFatura.FieldByName('VERGINO').AsString:=DataSetAnlasmaliKurum.FieldByName('VERGINO').AsString;
     DataSetFatura.FieldByName('TEL').AsString:=DataSetAnlasmaliKurum.FieldByName('TELEFON1').AsString;
     DataSetFatura.FieldByName('FAX').AsString:=DataSetAnlasmaliKurum.FieldByName('FAX').AsString;
     DataSetFatura.FieldByName('ADRES').AsString:=DataSetAnlasmaliKurum.FieldByName('ADRES').AsString;
     DataSetFatura.FieldByName('IL').AsString:=DataSetAnlasmaliKurum.FieldByName('IL').AsString;
     DataSetFatura.FieldByName('ILCE').AsString:=DataSetAnlasmaliKurum.FieldByName('ILCE').AsString;
   end;
 end;
end;

procedure TLib_HastaTakip_FormFaturaDetayi.ButtonKapatClick(Sender: TObject);
begin
   close;
end;

procedure TLib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetayAfterDelete(
  DataSet: TDataSet);
begin
  if (_Showing) then
  Self.DataSetFaturaDetay.Cancel;
end;

procedure TLib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetayAfterInsert(
  DataSet: TDataSet);
begin
  if (_Showing) then
  Self.DataSetFaturaDetay.Cancel;
end;

procedure TLib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetayAfterPost(
  DataSet: TDataSet);
begin
  if (_Updating) then Exit;
  _Updating:=True;
  Hesapla;
end;

procedure TLib_HastaTakip_FormFaturaDetayi.FormShow(Sender: TObject);
Var Sayac,Sayi : Integer;
   KDVHARIC,KDVTUTARI,TUTARKARSILIK,KDVHARICKARSILIK : Double;
   TKDVHARIC,TKDVTUTARI,TTUTAR : Double;
   EvrakNo : String;
begin
 FormKapanisModu:='Iptal';

 if AktifSube_ID<>'none' then DataSetOpen(DataSetSube,'Select * From SUBELER Where CARI_ID = '+Chr(39)+AktifSube_ID+Chr(39));

 DataSetOpen(DataSetHasta,'Select * From KARTHASTA Where HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39));
 LabelAnlasmaliKurum.Caption:='';

 If Trim(DataSetHasta.FieldByName('KURUMREFERANSI').AsString)<>'' Then
 Begin
   DataSetOpen(DataSetAnlasmaliKurum,'SELECT * From KARTANLASMALIKURUM WHERE CARI_ID = '+Chr(39)+DataSetHasta.FieldByName('KURUMREFERANSI').AsString+Chr(39));
   LabelAnlasmaliKurum.Caption:='Anlaþmalý Kurumu : '+DataSetAnlasmaliKurum.FieldByName('UNVANI').AsString;
 end;



 if KayitModu='Detay' then
 Begin
   ButtonSil.Enabled:=True;
   DataSetOpen(DataSetFatura,
                'SELECT * From FATURA '
                   +'Where ROWNO = '+Chr(39)+FaturaRowNo+Chr(39)
                   +' Order By TARIH Desc');

    DataSetOpen(DataSetFaturaDetay,
                'SELECT * From FATURADETAY '
                   +'Where EVRAKNO = '+Chr(39)+FaturaRowNo+Chr(39));
 end;

 If Trim(DataSetHasta.FieldByName('KURUMREFERANSI').AsString)='' Then
 Begin
   PanelKurum.Visible:=False;
   BoslukKurum.Visible:=False;
 end;

 _Showing:=true;
 _Updating:=False;


End;


end.
