unit Lib_Tedavi_TedaviDetayi;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, DB, DBClient, ActnList, StdCtrls, OLabel, DBCtrls, ODBtext, OCombo,
  Mask, ODBEdit, ODBCombo, ExtCtrls, OBitBtn, OPanel, Oimage, OEdit, Buttons,
  OCheckBox, ODBMemo;

type
  TLib_Tedavi_Form_TedaviDetayi = class(TOForm)
    OPanel1: TOPanel;
    ActionList1: TActionList;
    ActionKapat: TAction;
    ActionKaydet: TAction;
    OPanel4: TOPanel;
    OBitBtn1: TOBitBtn;
    OBitBtn2: TOBitBtn;
    DataSource: TDataSource;
    DataSet: TClientDataSet;
    ActionUygula: TAction;
    DataSetDoktor: TClientDataSet;
    OPanel3: TOPanel;
    OPanel16: TOPanel;
    OPanel18: TOPanel;
    PanelBolge: TOPanel;
    PanelIslem: TOPanel;
    PanelAktar: TOPanel;
    OPanel2: TOPanel;
    Tarih: TODBEdit;
    EditDis: TODBEdit;
    EditYuz: TODBEdit;
    EditOperasyon: TODBEdit;
    OPanel11: TOPanel;
    Image1: TImage;
    OPanel14: TOPanel;
    OPanel15: TOPanel;
    OPanel17: TOPanel;
    OPanel19: TOPanel;
    OPanel20: TOPanel;
    ButtonIslemSec: TOBitBtn;
    DataSetIslemSec: TClientDataSet;
    CheckAktarildi: TOCheckBox;
    DoktorTarifesi: TClientDataSet;
    OPanel23: TOPanel;
    OPanel26: TOPanel;
    EditAciklama: TODBMemo;
    PanelYapildimi: TOPanel;
    OPanel29: TOPanel;
    Image2: TImage;
    CheckYapildimi: TOCheckBox;
    OPanel30: TOPanel;
    OPanel27: TOPanel;
    OPanel32: TOPanel;
    OPanel31: TOPanel;
    ODBtext3: TODBtext;
    Dataset_Doktor_User: TClientDataSet;
    procedure CheckAktarildiClick(Sender: TObject);
    procedure CheckYapildimiClick(Sender: TObject);
    procedure EditOperasyonDblClick(Sender: TObject);
    procedure ButtonIslemSecClick(Sender: TObject);
    procedure LabelDoktorDblClick(Sender: TObject);
    procedure LabelDoktorKeyPress(Sender: TObject; var Key: Char);
    procedure ButtonDoktorSecClick(Sender: TObject);
    procedure ActionUygulaExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ActionKaydetExecute(Sender: TObject);
    procedure ActionKapatExecute(Sender: TObject);
  private
    { Private declarations }
  public
    AktifRowNo : String;
    KapanisModu : String;

    TARIFEADI : String;
    TARIFETUTAR : String;
    TARIFEKDV   : String;
    TARIFEPARABIRIMI : String;
    INDIRIMORANI : String;

    _MaxIndirim : Integer;
    _MaxArttirim : Integer;

    Kayit_Yetki_Koduu : String;

    _Tarih : TDate;

    SecilecekDoktorID : String;
    SecilecekDoktorAdi : String;

    Procedure DoktorAyariSet;
    { Public declarations }
  end;

var
  Lib_Tedavi_Form_TedaviDetayi: TLib_Tedavi_Form_TedaviDetayi;

implementation

Uses Lib_MacroDB, Lib_Macro, _Libs_Search, _Lib_Const, _Lib_RightCode;

{$R *.dfm}


procedure TLib_Tedavi_Form_TedaviDetayi.ActionUygulaExecute(Sender: TObject);
begin
  if (Dataset.FieldByName('INDIRIMORANI').AsFloat>_MaxIndirim) then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'Doktor maximum indirim hakkýndan fazlasýný yapamaz !');
    Exit;
  end;

  if Dataset.FieldByName('INDIRIMORANI').AsFloat<0 then
  Begin
    if (-1*Dataset.FieldByName('INDIRIMORANI').AsFloat>_MaxArttirim) then
    Begin
      Lib_Macro.MacroMessage(Message_Attention,'Doktor maximum arttirim hakkýndan fazlasýný yapamaz !');
      Exit;
    end;
  end;

  if Tarih.Enabled=False then Exit;

  if not Lib_MacroDB.UserRight_Update(UserID, Kayit_Yetki_Koduu) then Exit;


  Dataset.FieldByName('TUTAR').AsFloat:=
            Dataset.FieldByName('LISTETUTAR').AsFloat-
            (Dataset.FieldByName('LISTETUTAR').AsFloat*
            Dataset.FieldByName('INDIRIMORANI').AsFloat/100);

  Dataset.FieldByName('PARABIRIMI').AsString:=Dataset.FieldByName('LISTEPARABIRIMI').AsString;


end;

procedure TLib_Tedavi_Form_TedaviDetayi.ActionKapatExecute(Sender: TObject);
begin
  Close;
end;

procedure TLib_Tedavi_Form_TedaviDetayi.ActionKaydetExecute(Sender: TObject);
begin

  if DataSet.FieldByName('KORUMA').AsString='True' then
  Begin
    If Lib_Macro.MacroMessage(Message_Question,'Kayit korumalý sayfada !#Öncelikle korumayý kaldýrmalýsýnýz...') Then
    Begin
      Exit;
    end;
  end;

  if not Lib_MacroDB.UserRight_Update(UserID, Kayit_Yetki_Koduu) then Exit;

  if DataSet.FieldByName('KAYITTARIHI').AsDateTime<>Date then
  Begin
    if not Lib_MacroDB.UserRight_NoMessage(UserID, YetkiKodGecmisTarihYetkisi) then
    Begin
      Lib_Macro.MacroMessage(Message_Attention,'Kayýt tarihi eski olanlarda deðiþiklik yapma yetkiniz yok !');
      Exit;
    end;
  end;

  DataSet.Edit;
  DataSet.FieldByName('AKTARILDI').AsString:='False';
  DataSet.FieldByName('DURUM').AsString:='False';

  If CheckAktarildi.Checked Then DataSet.FieldByName('AKTARILDI').AsString:='True';
  If CheckYapildimi.Checked Then DataSet.FieldByName('DURUM').AsString:='True';

  SaveTable(Dataset);

  KapanisModu := 'Tamam';
  Close;
  
end;

Procedure TLib_Tedavi_Form_TedaviDetayi.DoktorAyariSet;
 Var
   DoktorPirimi : Integer;
   DoktorPirimTipii : String;
Begin
      DataSet.Edit;
      DataSet.FieldByName('DOKTOR_ID').AsString:=DataSetDoktor.FieldByName('CARI_ID').AsString;
      DataSet.FieldByName('DOKTOR').AsString:=DataSetDoktor.FieldByName('UNVANI').AsString;

     DoktorPirimi:=0;
     DoktorPirimTipii:='0';

     if DataSetDoktor.FieldByName('PIRIMSEKLI').AsString='01' then
     Begin
       DoktorPirimTipii:='01';
       DoktorPirimi:=DataSetDoktor.FieldByName('PRIMYUZDE').AsInteger;
     end;

     if DataSetDoktor.FieldByName('PIRIMSEKLI').AsString='02' then
     Begin
       DoktorPirimTipii:='02';
       DoktorPirimi:=0;
     end;

     if DataSetDoktor.FieldByName('PIRIMSEKLI').AsString='03' then
     Begin
       DoktorPirimTipii:='03';
       DoktorPirimi:=0;
     end;

     if DataSetDoktor.FieldByName('CALISMASEKLI').AsString='01' then
     Begin
       DoktorPirimi:=0;
       DoktorPirimTipii:='0';
     end;

     DataSetOpen(DoktorTarifesi,'Select * From PERSONEL_ISLEM Where CARI_ID = '+Chr(39)+DataSetDoktor.FieldByName('CARI_ID').AsString+Chr(39));

     DataSet.FieldByName('PIRIM_YUZDESI').AsInteger:=DoktorPirimi;
     DataSet.FieldByName('DOKTOR_PRIM_TIPI').AsString:=DoktorPirimTipii;

     If DoktorPirimTipii = '02' Then
     Begin
        DataSet.FieldByName('PIRIM_YUZDESI').AsInteger:=0;
        DoktorTarifesi.Filtered:=False;
        DoktorTarifesi.Filter:='ISLEM_ID = '+Chr(39)+DataSet.FieldByName('ISLEMID').AsString+Chr(39);
        DoktorTarifesi.Filtered:=True;
        if DoktorTarifesi.RecordCount>0 then DataSet.FieldByName('PIRIM_YUZDESI').AsInteger:=DoktorTarifesi.FieldByName('PRIM_YUZDESI').AsInteger;
      end;

      If DoktorPirimTipii = '03' Then
      Begin
        DataSet.FieldByName('PIRIM').AsInteger:=0;

        DoktorTarifesi.Filtered:=False;
        DoktorTarifesi.Filter:='ISLEM_ID = '+Chr(39)+DataSet.FieldByName('ISLEMID').AsString+Chr(39);
        DoktorTarifesi.Filtered:=True;
        if DoktorTarifesi.RecordCount>0 then DataSet.FieldByName('PIRIM').AsFloat:=DoktorTarifesi.FieldByName('PRIM_TUTARI').AsFloat;
      end;
end;


procedure TLib_Tedavi_Form_TedaviDetayi.ButtonDoktorSecClick(Sender: TObject);
begin
   if Tarih.Enabled=False then Exit;
   

   If not UserRight_NoMessage(UserID,YetkiKodTedaviDoktorSecme) Then
   Begin
     Lib_Macro.MacroMessage(Message_Attention,'Doktor seçme yetkiniz yok !');
     Exit;
   end;

   if DoktorBul(DataSetDoktor,AktifSube_ID) then
   Begin
      DoktorAyariSet;
   end;
end;

procedure TLib_Tedavi_Form_TedaviDetayi.ButtonIslemSecClick(Sender: TObject);
begin
   if Tarih.Enabled=False then Exit;

  If IslemSec(DataSetIslemSec) Then
  Begin
    DataSet.Edit;
    DataSet.FieldByName('ISLEMID').AsString:=DataSetIslemSec.FieldByName('ISLEM_ID').AsString;
    DataSet.FieldByName('ISLEM').AsString:=DataSetIslemSec.FieldByName('ISLEMADI').AsString;
    DataSet.FieldByName('MODELADI').AsString:=DataSetIslemSec.FieldByName('MODELADI').AsString;

    DataSet.FieldByName('LISTETUTAR').AsFloat :=DataSetIslemSec.FieldByName(TARIFETUTAR).AsFloat;
    DataSet.FieldByName('KDV').AsFloat := DataSetIslemSec.FieldByName(TARIFEKDV).AsFloat;
    DataSet.FieldByName('LISTEPARABIRIMI').AsString :=DataSetIslemSec.FieldByName(TARIFEPARABIRIMI).AsString;
    DataSet.FieldByName('MASRAF').AsFloat:=DataSetIslemSec.FieldByName(TARIFETUTAR+'_MASRAF').AsFloat;

    ActionUygulaExecute(Self);
  end;

end;

procedure TLib_Tedavi_Form_TedaviDetayi.CheckAktarildiClick(Sender: TObject);
begin
   if Tarih.Enabled=False then Exit;

end;

procedure TLib_Tedavi_Form_TedaviDetayi.CheckYapildimiClick(Sender: TObject);
 Var
  Tarih_ : String;
begin
  if not Lib_MacroDB.UserRight_Update(UserID, YetkiKodTedavi) then
  Begin
    if CheckYapildimi.Checked then CheckYapildimi.Checked:=False else CheckYapildimi.Checked:=True;
    Exit;
  end;

  if CheckYapildimi.Checked then
  Begin
    DataSetOpen(DataSetDoktor,'Select * From KARTDOKTOR Where CARI_ID = '+Chr(39)+SecilecekDoktorID+Chr(39));

    If Lib_Macro.MacroMessage(Message_Question, 'Ýþlem tarihi bugün olarak ve#iþlem Yapan Doktor : '+SecilecekDoktorAdi+'#'+'Olarak Kaydetmek Ýstediðinizden Emin misiniz ?') Then
    Begin
      DoktorAyariSet;

      DataSet.Edit;
      DataSet.FieldByName('TARIH').AsDateTime:=Date;
      DataSet.FieldByName('DURUM').AsString:='True';


      Tarih_:=TarihToISOString(Date);

      SendSQL('Update TEDAVI Set '+
            'TARIH = '+Chr(39)+Tarih_+Chr(39)+', '+
            'DURUM = '+Chr(39)+'True'+Chr(39)+', '+

            'DOKTOR_ID = '+Chr(39)+DataSet.FieldByName('DOKTOR_ID').AsString+Chr(39)+', '+
            'DOKTOR = '+Chr(39)+DataSet.FieldByName('DOKTOR').AsString+Chr(39)+', '+
            'PIRIM_YUZDESI = '+Chr(39)+IntToStr(DataSet.FieldByName('PIRIM_YUZDESI').AsInteger)+Chr(39)+', '+
            'DOKTOR_PRIM_TIPI = '+Chr(39)+DataSet.FieldByName('DOKTOR_PRIM_TIPI').AsString+Chr(39)+', '+
            'PIRIM = '+Chr(39)+IntToStr(DataSet.FieldByName('PIRIM').AsInteger)+Chr(39)+', '+
            'DURUM_ISARETLEYEN = '+Chr(39)+UserType+Chr(39)+' '+
            'WHERE ROWNO = '+Chr(39)+DataSet.FieldByName('ROWNO').AsString+Chr(39));




      KapanisModu := 'Tamam';

      if DataSet.FieldByName('KAYITTARIHI').AsDateTime<>Date then
      Begin
        Close;
      end;
    end else CheckYapildimi.Checked:=False;
    Exit;
  end;

  if not CheckYapildimi.Checked then
  Begin
    DataSet.Edit;
    DataSet.FieldByName('TARIH').AsString:='';
    DataSet.FieldByName('DURUM').AsString:='False';

    SendSQL('Update TEDAVI Set '+
            'TARIH = Null , '+
            'DURUM = '+Chr(39)+'False'+Chr(39)+', '+
            'DURUM_ISARETLEYEN = '+Chr(39)+''+Chr(39)+' '+
            'WHERE ROWNO = '+Chr(39)+DataSet.FieldByName('ROWNO').AsString+Chr(39));
    KapanisModu := 'Tamam';

    if DataSet.FieldByName('KAYITTARIHI').AsDateTime<>Date then
    Begin
      Close;
    end;
  end;
end;

procedure TLib_Tedavi_Form_TedaviDetayi.FormShow(Sender: TObject);

 Procedure EnbleFalse;
 Begin
   Tarih.Enabled:=False;
   EditDis.Enabled:=False;
   EditYuz.Enabled:=False;
   EditOperasyon.Enabled:=False;
   EditAciklama.Enabled:=False;
   CheckAktarildi.Enabled:=False;
   CheckYapildimi.Enabled:=False;
 End;

begin
   KapanisModu := 'Iptal';


   if not Lib_MacroDB.UserRight_NoMessage(UserID,YetkiKodTedaviFiyatDegistirme) Then
   Begin
   end;

   If Trim(UserType)='Doktor' Then
   Begin
     DataSetOpen(Dataset_Doktor_User,'Select * From KARTDOKTOR Where'
                      +' CARI_ID = '+Chr(39)+UserPersonnelID+Chr(39)
                      +' AND SILINDI <> '+Chr(39)+'True'+Chr(39));
     _MaxIndirim:=0;
     if Dataset_Doktor_User.FieldByName('MAXINDIRIM').AsInteger>0 then
     Begin
       _MaxIndirim:=Dataset_Doktor_User.FieldByName('MAXINDIRIM').AsInteger;
     end;

     _MaxArttirim:=0;
     if Dataset_Doktor_User.FieldByName('MAXARTTIRIM').AsInteger>0 then
     Begin
       _MaxArttirim:=Dataset_Doktor_User.FieldByName('MAXARTTIRIM').AsInteger;
     end;
   End;

   DataSetOpen(DataSet,'Select * From TEDAVI Where ROWNO = '+Chr(39)+AktifRowNo+Chr(39));

   CheckAktarildi.Checked:=False;
   If DataSet.FieldByName('AKTARILDI').AsString='True' Then CheckAktarildi.Checked:=True;

   CheckYapildimi.Checked:=False;
   If DataSet.FieldByName('DURUM').AsString<>'False' Then CheckYapildimi.Checked:=True;

   DataSetOpen(DataSetDoktor,'Select * From KARTDOKTOR Where CARI_ID = '+Chr(39)+DataSet.FieldByName('DOKTOR_ID').AsString+Chr(39));

   DataSet.Edit;

   _Tarih:=DataSet.FieldByName('TARIH').AsDateTime;

  if not Lib_MacroDB.UserRight_NoMessage(UserID, YetkiKodGecmisTarihYetkisi) then
  Begin
    if (DataSet.FieldByName('KAYITTARIHI').AsDateTime<>Date) then
    Begin
      EnbleFalse;
    end;

    If (DataSet.FieldByName('TARIH').AsDateTime=Date) or (DataSet.FieldByName('TARIH').AsString='') Then
    Begin
      CheckYapildimi.Enabled:=True;
    end;
  end;

  if not Lib_MacroDB.UserRight_Update_NoMessage(UserID, YetkiKodTedavi) then
  Begin
    EnbleFalse;
  end;


  If (DataSet.FieldByName('TARIH').AsString='') Then
  Begin
    CheckYapildimi.Checked:=False;
    DataSet.Edit;
    DataSet.FieldByName('DURUM').AsString:='False';
  end else
  Begin
    CheckYapildimi.Checked:=True;
    DataSet.Edit;
    DataSet.FieldByName('DURUM').AsString:='True';
  end;
end;

procedure TLib_Tedavi_Form_TedaviDetayi.LabelDoktorDblClick(Sender: TObject);
begin
  ButtonDoktorSecClick(Self);
end;

procedure TLib_Tedavi_Form_TedaviDetayi.LabelDoktorKeyPress(Sender: TObject; var Key: Char);
begin
  If Key=Chr(32) Then
  Begin
    ButtonDoktorSecClick(Self);
    Key:=Chr(0);
  End;
end;

procedure TLib_Tedavi_Form_TedaviDetayi.EditOperasyonDblClick(Sender: TObject);
begin
  ButtonIslemSecClick(Self);
end;

end.
