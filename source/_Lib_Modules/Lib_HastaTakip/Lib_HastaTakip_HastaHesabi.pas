unit Lib_HastaTakip_HastaHesabi;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, ActnList, DB, ExtCtrls, DBClient, ODBtext, OCheckBoxNoTab,
  AdvCircularProgress, StdCtrls, OLabel, ComCtrls, Oimage, Grids, DBGrids,
  ODBGrid, OBitBtn, OPanel;

type
  TLib_HastaTakip_FormHastaHesap = class(TOForm)
    DataSetKartHasta: TClientDataSet;
    DataSetKlinik: TClientDataSet;
    DataSetKur: TClientDataSet;
    TimerVeriAc: TTimer;
    DataSourceIslemlemler: TDataSource;
    DataSetIslem: TClientDataSet;
    DataSetFaturalari: TClientDataSet;
    DataSourceFatura: TDataSource;
    DataSetFatura: TClientDataSet;
    DataSourceTahsilatlar: TDataSource;
    DataSetTahsilat: TClientDataSet;
    DataSourceToplamBorc: TDataSource;
    DataSetToplamBorc: TClientDataSet;
    DataSourceToplamOdenen: TDataSource;
    DataSetToplamOdenen: TClientDataSet;
    DataSourceKalan: TDataSource;
    DataSetKalann: TClientDataSet;
    OPanel3: TOPanel;
    OPanel29: TOPanel;
    OPanel14: TOPanel;
    Image7: TImage;
    OPanel17: TOPanel;
    OPanel19: TOPanel;
    OPanel22: TOPanel;
    OPanel33: TOPanel;
    GridBakiye: TODBGrid;
    OPanel30: TOPanel;
    AltPanel: TOPanel;
    OPanel21: TOPanel;
    PanelBakiye: TOPanel;
    PanelBorcBakiyesi: TOPanel;
    OBitBtn1: TOBitBtn;
    OPanel4: TOPanel;
    OPanel24: TOPanel;
    ODBGrid4: TODBGrid;
    OPanel5: TOPanel;
    OPanel6: TOPanel;
    OPanel11: TOPanel;
    OPanel12: TOPanel;
    OPanel31: TOPanel;
    PanelOdemeBakiyesi: TOPanel;
    OBitBtn3: TOBitBtn;
    OPanel7: TOPanel;
    OPanel25: TOPanel;
    ODBGrid1: TODBGrid;
    OPanel8: TOPanel;
    OPanel40: TOPanel;
    ImageBorc: TOimage;
    ImageTahsilat: TOimage;
    PageMain: TPageControl;
    TabBorc: TTabSheet;
    OPanel18: TOPanel;
    OPanel23: TOPanel;
    OPanel35: TOPanel;
    OPanel46: TOPanel;
    OPanel48: TOPanel;
    OPanel51: TOPanel;
    OPanel52: TOPanel;
    OPanel53: TOPanel;
    OPanel54: TOPanel;
    ODBGrid2: TODBGrid;
    PanelIslemler: TOPanel;
    AdvCircularProgress1: TAdvCircularProgress;
    GridIslem: TODBGrid;
    OPanel49: TOPanel;
    OPanel34: TOPanel;
    OPanel38: TOPanel;
    TabOdeme: TTabSheet;
    OPanel9: TOPanel;
    OPanel16: TOPanel;
    OPanel10: TOPanel;
    OPanel20: TOPanel;
    OBitBtn8: TOBitBtn;
    Image15: TImage;
    OBitBtn9: TOBitBtn;
    Image18: TImage;
    OBitBtn11: TOBitBtn;
    OBitBtn13: TOBitBtn;
    Image2: TImage;
    OBitBtn5: TOBitBtn;
    Image1: TImage;
    Image10: TImage;
    Image11: TImage;
    OPanel42: TOPanel;
    OPanel15: TOPanel;
    AdvCircularProgress2: TAdvCircularProgress;
    GridOdeme: TODBGrid;
    OPanel13: TOPanel;
    OPanel32: TOPanel;
    OPanel1: TOPanel;
    DataSetLookUpKasalar: TClientDataSet;
    DataSetLookUpBanka: TClientDataSet;
    DataSetLookUpCekPortfoy: TClientDataSet;
    DataSetLookUpSenetPortfoy: TClientDataSet;
    DataSetLookUpPoslar: TClientDataSet;
    DataSetTahsilatlar: TClientDataSet;
    DataSetTahsilatlar_DATE: TDateField;
    DataSetTahsilatlar_WALLET: TStringField;
    DataSetTahsilatlar_EXPLANATION: TStringField;
    DataSetTahsilatlar_PAYMENT_TYPE: TStringField;
    DataSetTahsilatlar_TOTAL: TFloatField;
    DataSetTahsilatlar_MONEY: TStringField;
    DataSetTahsilatlar_STATE_VALUE: TStringField;
    DataSetTahsilatlar_STATE: TStringField;
    DataSetTahsilatlar_CHECK: TStringField;
    DataSetToplamOdenen_SUM: TFloatField;
    DataSetToplamOdenen_MONEY: TStringField;
    DataSetKalann_SUM: TFloatField;
    DataSetKalann_MONEY: TStringField;
    DataSetToplamBorc_SUM: TFloatField;
    DataSetToplamBorc_MONEY: TStringField;
    DataSourceIslemToplami: TDataSource;
    DataSetIslemToplami: TClientDataSet;
    DataSetIslemToplami_SUM: TFloatField;
    DataSetIslemToplami_MONEY: TStringField;
    DataSetLookUpOdemeTipleri: TClientDataSet;
    DataSetTahsilatlar_ROWNO: TStringField;
    DataSetIslemler: TClientDataSet;
    DataSetIslemler_ROWNO: TStringField;
    DataSetIslemler_INVOICE_STATU: TStringField;
    DataSetIslemler_CHECK: TStringField;
    DataSetIslemler_DATE: TDateField;
    DataSetIslemler_OPERATION: TStringField;
    DataSetIslemler_DOCTOR: TStringField;
    DataSetIslemler_INVOICE_NO: TStringField;
    DataSetIslemler_TOTAL: TFloatField;
    DataSetIslemler_MONEY: TStringField;
    DataSetAktifHasta: TClientDataSet;
    DataSetAktifHasta_PATIENT_ID: TStringField;
    DataSetAktifHasta_PATIENT_NAME: TStringField;
    DataSetYazdirilacakOdemeler: TClientDataSet;
    DataSetLookUpDoktor: TClientDataSet;
    ActionList1: TActionList;
    ActionGenelYeni: TAction;
    ActionGenelDetay: TAction;
    ActionOdemeSil: TAction;
    ActionYazdir: TAction;
    ActionSecileniYazdir: TAction;
    ActionYaziciSablon: TAction;
    ActionKapat: TAction;
    ActionBorcListesi: TAction;
    ActionTahsilatListesi: TAction;
    ActionElleFatura: TAction;
    ActionFaturaDetayi: TAction;
    OPanel45: TOPanel;
    OLabel1: TOLabel;
    DataSetTedaviKarti: TClientDataSet;
    DataSourceTedaviKarti: TDataSource;
    OPanel59: TOPanel;
    OPanel43: TOPanel;
    OPanel58: TOPanel;
    OPanel60: TOPanel;
    OBitBtn14: TOBitBtn;
    OBitBtn6: TOBitBtn;
    OBitBtn7: TOBitBtn;
    Image3: TImage;
    OBitBtn15: TOBitBtn;
    OPanel61: TOPanel;
    OPanel62: TOPanel;
    OPanel63: TOPanel;
    OPanel64: TOPanel;
    PanelTedaviNo: TOPanel;
    OPanel44: TOPanel;
    CheckBugunYapilanlar: TOCheckBoxNoTab;
    Image5: TImage;
    OPanel39: TOPanel;
    OPanel55: TOPanel;
    OPanel67: TOPanel;
    CheckTedaviNo: TOCheckBoxNoTab;
    OBitBtn2: TOBitBtn;
    OPanel50: TOPanel;
    OPanel65: TOPanel;
    OLabel3: TOLabel;
    ODBtext1: TODBtext;
    OPanel56: TOPanel;
    OLabel4: TOLabel;
    ODBtext2: TODBtext;
    DataSetBorc: TClientDataSet;
    DataSetOdenen: TClientDataSet;
    OPanel57: TOPanel;
    OBitBtn10: TOBitBtn;
    OPanel47: TOPanel;
    Image4: TImage;
    PanelDoctor: TOPanel;
    OPanel68: TOPanel;
    OPanel69: TOPanel;
    CheckDoktor: TOCheckBoxNoTab;
    OBitBtn17: TOBitBtn;
    OPanel70: TOPanel;
    OPanel71: TOPanel;
    OLabel5: TOLabel;
    ODBtext3: TODBtext;
    DataSetDoktorKarti: TClientDataSet;
    DataSourceDoktorKarti: TDataSource;
    DataSetIslemler_OPERATION_NUMBER: TStringField;
    Image12: TImage;
    ButtonOdemeAll: TOBitBtn;
    ActionFaturaKes: TAction;
    DataSetHasta: TClientDataSet;
    DataSetAnlasmaliKurum: TClientDataSet;
    PanelAnlasmaliKurum: TOPanel;
    LabelAnlasmaliKurum: TOLabel;
    OLabel6: TOLabel;
    PanelKurumBosluk: TOPanel;
    OPanel72: TOPanel;
    OPanel73: TOPanel;
    OLabel7: TOLabel;
    KatilimPayi: TOLabel;
    OPanel74: TOPanel;
    OLabel8: TOLabel;
    KurumYuzde: TOLabel;
    DataSetIslemler_PAYMENT_STATUS: TStringField;
    DataSetIslemler_PAYMENT_STATUS_EXPLANATION: TStringField;
    Image13: TImage;
    Image14: TImage;
    OPanel66: TOPanel;
    OPanel75: TOPanel;
    PanelMahsup: TOPanel;
    OPanel26: TOPanel;
    OPanel27: TOPanel;
    OBitBtn16: TOBitBtn;
    OPanel28: TOPanel;
    GridFatura: TODBGrid;
    OPanel37: TOPanel;
    OPanel2: TOPanel;
    OBitBtn4: TOBitBtn;
    ImageLogo: TImage;
    OLabel2: TOLabel;
    LabelHastaAdii: TOLabel;
    Image17: TImage;
    DataSetIslemler_TAX: TFloatField;
    DataSetIslemler_TEETH_NO: TStringField;
    DataSetIslemler_SUBSTATION: TStringField;
    DataSetTahsilatlar_SUBSTATION: TStringField;
    DataSetLookUpSube: TClientDataSet;
    DataSetIslemler_OPERATION_STATUS: TStringField;
    DataSetIslemler_PLAN_DATE: TDateField;
    DatasetBakiye: TClientDataSet;
    FloatField1: TFloatField;
    StringField1: TStringField;
    DatasetBakiye_PAYMENT: TFloatField;
    DatasetBakiyeARREARS: TFloatField;
    LabelUyari: TLabel;
    TimerUyari: TTimer;
    DatasetYaziciBakiye: TClientDataSet;
    FloatField2: TFloatField;
    FloatField3: TFloatField;
    FloatField4: TFloatField;
    StringField2: TStringField;
    OBitBtn12: TOBitBtn;
    Image6: TImage;
    DatasetSecilenYaziciBakiye: TClientDataSet;
    FloatField5: TFloatField;
    StringField3: TStringField;
    procedure TimerUyariTimer(Sender: TObject);
    procedure ActionFaturaKesExecute(Sender: TObject);
    procedure CheckDoktorClick(Sender: TObject);
    procedure OBitBtn17Click(Sender: TObject);
    procedure OBitBtn2Click(Sender: TObject);
    procedure CheckBugunYapilanlarClick(Sender: TObject);
    procedure CheckTedaviNoClick(Sender: TObject);
    procedure OBitBtn9Click(Sender: TObject);
    procedure OBitBtn8Click(Sender: TObject);
    procedure ActionFaturaDetayiExecute(Sender: TObject);
    procedure ActionElleFaturaExecute(Sender: TObject);
    procedure ActionBorcListesiExecute(Sender: TObject);
    procedure ActionYaziciSablonExecute(Sender: TObject);
    procedure ActionSecileniYazdirExecute(Sender: TObject);
    procedure ActionYazdirExecute(Sender: TObject);
    procedure ActionTahsilatListesiExecute(Sender: TObject);
    procedure ActionOdemeSilExecute(Sender: TObject);
    procedure ActionGenelYeniExecute(Sender: TObject);
    procedure ActionGenelDetayExecute(Sender: TObject);
    procedure ActionKapatExecute(Sender: TObject);
    procedure OPanel26Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure OBitBtn1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure OBitBtn3MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure ComboTedaviNoChange(Sender: TObject);
    procedure OBitBtn4Click(Sender: TObject);
    procedure GridFaturaDblClick(Sender: TObject);
    procedure GridFaturaKeyPress(Sender: TObject; var Key: Char);
    procedure OBitBtn14Click(Sender: TObject);
    procedure GridOdemeKeyPress(Sender: TObject; var Key: Char);
    procedure GridOdemeDblClick(Sender: TObject);
    procedure TimerVeriAcTimer(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
     _Mod : String;
     _SQLMod : String;
     _AktifHastaID : String;
     AktifIslemRowNo : String;
     AktifOdemeRowNo : String;
     SQLTedaviFiltre : String;
     SQLTarihFiltre : String;
     SQLDoktorFiltre : String;
     YazdirmaSekli : String;
     ActiveTedaviNo : String;
     ActiveDoctor : String;
     KurumYuzdesi : Integer;
     _RiskTutari : Double;
     Procedure FiltreOlustur;
     Procedure VeriTabaniAc;
     Procedure VerileriGetir;
     procedure BorcHesaplaa;
     procedure TahsilatHesapla;
     procedure BakiyeHesapla;
     procedure AltIslemToplamHesapla;
     procedure YaziciHesapla;
     Function FaturayaSecilenVerileriAktar:Boolean;
     Procedure OdemeVerisiAktar;
     Procedure BorcVerisiAktar;
     Function YeniOdemeGirisi(AcilisModu : String; _Tutar : Double; _Birim : String; _Aciklama:String):Boolean;
    { Public declarations }
  end;

var
  Lib_HastaTakip_FormHastaHesap: TLib_HastaTakip_FormHastaHesap;

implementation

uses Lib_MacroDB, Lib_Macro, _Lib_Const, O_ComponentConst, Lib_HastaTakip_YeniOdemePlaniHazirla,
  _Lib_RightCode, Lib_MacroReport, Lib_HastaTakip_FaturaDetayi, _Lib_Money,
  Lib_HastaTakip_ElleFatura, _Libs_Search, Lib_HastaTakip_OdemeAl, _Lib;

{$R *.dfm}



Function TLib_HastaTakip_FormHastaHesap.YeniOdemeGirisi(AcilisModu : String; _Tutar : Double; _Birim : String; _Aciklama:String):Boolean;
  Var
   Iptal : Boolean;
begin
   Result:=False;
   Iptal:=False;
   ActiveControl:=nil;
   If DataSetTahsilatlar.Active Then AktifOdemeRowNo := DataSetTahsilatlar.FieldByName('_ROWNO').AsString;
   Lib_HastaTakip_FormYeniOdemePlaniOlustur:=TLib_HastaTakip_FormYeniOdemePlaniOlustur.Create(Application);
   Try
     KayitModu:='Insert';
     Lib_HastaTakip_FormYeniOdemePlaniOlustur.LabelAdi.Caption:=LabelHastaAdii.Caption;
     Lib_HastaTakip_FormYeniOdemePlaniOlustur._AktifHastaID:=_AktifHastaID;
     Lib_HastaTakip_FormYeniOdemePlaniOlustur.AcilisModu:=AcilisModu;
     Lib_HastaTakip_FormYeniOdemePlaniOlustur._SabitTutar:=_Tutar;
     Lib_HastaTakip_FormYeniOdemePlaniOlustur._SabitBirim:=_Birim;
     Lib_HastaTakip_FormYeniOdemePlaniOlustur._SabitAciklama:=_Aciklama;
     Lib_HastaTakip_FormYeniOdemePlaniOlustur.ShowModal;
     AktifOdemeRowNo:=Lib_HastaTakip_FormYeniOdemePlaniOlustur.AktifKayitID;
   finally
     Lib_HastaTakip_FormYeniOdemePlaniOlustur.Free;
     Lib_HastaTakip_FormYeniOdemePlaniOlustur:=nil;
   end;

   if FormKapanisModu='Tamam' then
   Begin
     Result:=True;
   end;
End;


Procedure TLib_HastaTakip_FormHastaHesap.VerileriGetir;
Begin
   _Mod := _Lib.ModOku;
   _SQLMod:='';
   if _Mod='2' then _SQLMod:=' AND FATURALIMI = '+Chr(39)+'E'+Chr(39);

   DataSetOpen(DataSetIslem,'SELECT * From TEDAVI'
                          +' Where HASTA_ID = '+Chr(39)+_AktifHastaID+Chr(39)
                          +' AND DPT = '+Chr(39)+'DT'+Chr(39)
                          +SQLTarihFiltre
                          +SQLTedaviFiltre
                          +SQLDoktorFiltre
                          +_SQLMod
                          +' Order By TARIH Desc, ROWNO desc');

   DataSetOpen(DataSetFatura,
               'SELECT *,'
                  +'IFNULL((Select Max(UNVANI) From SUBELER Where CARI_ID = FATURA.SUBE_ID),"MERKEZ") as SUBE'
                  +' From FATURA '
                  +'Where CARI_ID = '+Chr(39)+_AktifHastaID+Chr(39)
                  +' Order By TARIH Desc, ROWNO Desc');

   DataSetOpen(DataSetFaturalari,'SELECT * From FATURA '
                                +'Where CARI_ID = '+Chr(39)+_AktifHastaID+Chr(39));

   DataSetIslem.First;
   If DataSetIslem.RecordCount>0 Then
   Repeat
     DataSetFaturalari.Filtered:=False;
     DataSetFaturalari.Filter:='FATURANO = '+Chr(39)+DataSetIslem.FieldByName('FATURANO').AsString+Chr(39);
     DataSetFaturalari.Filtered:=True;
     If DataSetFaturalari.RecordCount=0 Then
     Begin
        DataSetIslem.Edit;
        DataSetIslem.FieldByName('FATURANO').AsString:='';
        DataSetIslem.FieldByName('FATURATARIHI').AsString:='';
        DataSetIslem.FieldByName('FATURALIMI').AsString:='H';
        DataSetIslem.Post;
     end;
     DataSetIslem.Next;
   until DataSetIslem.Eof;
   SaveTable_NoCursor(DataSetIslem);

   DataSetOpen(DataSetTahsilat,'Select * From CARIHAREKET Where'
                    +' KAYNAK_CARI_ID = '+Chr(39)+_AktifHastaID+Chr(39)+' AND'
                    +' KAYNAK_CARIGRUP = '+Chr(39)+'1'+Chr(39)
                    +' Order By VADETARIHI, ROWNO');

   if _Mod='2' Then
   Begin
     DataSetTahsilat.EmptyDataSet;
   end;

   OdemeVerisiAktar;
   BorcVerisiAktar;

   TahsilatHesapla;
   BorcHesaplaa;
   BakiyeHesapla;
   AltIslemToplamHesapla;

   GridOdeme.Visible:=True;
   GridIslem.Visible:=True;

   DataSetTahsilatlar.First;
   DataSetIslemler.First;

   DataSetTahsilatlar.Locate('_ROWNO',AktifOdemeRowNo,[loCaseInsensitive]);
   DataSetIslemler.Locate('_ROWNO',AktifIslemRowNo,[loCaseInsensitive]);
end;



Procedure TLib_HastaTakip_FormHastaHesap.OdemeVerisiAktar;
  Function PortFoyGetir(DataSet:TClientDataSet):String;
  Begin
     Result:=DataSetTahsilat.FieldByName('HEDEF_CARI_ID').AsString;
     DataSet.Filtered:=False;
     DataSet.Filter:='CARI_ID = '+Chr(39)+DataSetTahsilat.FieldByName('HEDEF_CARI_ID').AsString+Chr(39);
     DataSet.Filtered:=True;
     if DataSet.RecordCount>0 then Result:=DataSet.FieldByName('UNVANI').AsString;
  End;
Begin
   DataSetTahsilatlar.EmptyDataSet;
   If DataSetTahsilat.RecordCount>0 Then
   Begin
     DataSetTahsilat.First;
     Repeat
       DataSetTahsilatlar.Append;
       DataSetTahsilatlar.FieldByName('_ROWNO').AsString:=DataSetTahsilat.FieldByName('ROWNO').AsString;
       DataSetTahsilatlar.FieldByName('_DATE').AsDateTime:=DataSetTahsilat.FieldByName('VADETARIHI').AsDateTime;
       DataSetTahsilatlar.FieldByName('_WALLET').AsString:='Porföy : none';
       if DataSetTahsilat.FieldByName('HEDEF_CARIGRUP').AsString='100' then DataSetTahsilatlar.FieldByName('_WALLET').AsString:='Kasa Porföy : '+PortFoyGetir(DataSetLookUpKasalar);
       if DataSetTahsilat.FieldByName('HEDEF_CARIGRUP').AsString='101' then DataSetTahsilatlar.FieldByName('_WALLET').AsString:='Pos Portföy : '+PortFoyGetir(DataSetLookUpPoslar);
       if DataSetTahsilat.FieldByName('HEDEF_CARIGRUP').AsString='102' then DataSetTahsilatlar.FieldByName('_WALLET').AsString:='Banka Portföy : '+PortFoyGetir(DataSetLookUpBanka);
       if DataSetTahsilat.FieldByName('HEDEF_CARIGRUP').AsString='103' then DataSetTahsilatlar.FieldByName('_WALLET').AsString:='Çek Portföy : '+PortFoyGetir(DataSetLookUpCekportfoy);
       if DataSetTahsilat.FieldByName('HEDEF_CARIGRUP').AsString='104' then DataSetTahsilatlar.FieldByName('_WALLET').AsString:='Senet Portföy : '+PortFoyGetir(DataSetLookUpSenetportfoy);
       if DataSetTahsilat.FieldByName('HEDEF_CARIGRUP').AsString='105' then DataSetTahsilatlar.FieldByName('_WALLET').AsString:='Portföy : Evrak';
       if DataSetTahsilat.FieldByName('HEDEF_CARIGRUP').AsString='199' then DataSetTahsilatlar.FieldByName('_WALLET').AsString:='Portföy : none';
       DataSetTahsilatlar.FieldByName('_EXPLANATION').AsString:=DataSetTahsilat.FieldByName('ACIKLAMA').AsString;
       DataSetTahsilatlar.FieldByName('_PAYMENT_TYPE').AsString:=DataSetTahsilat.FieldByName('ISLEM_TIPI_ID').AsString;
       DataSetLookUpOdemeTipleri.Filtered:=False;
       DataSetLookUpOdemeTipleri.Filter:='ROWNO = '+Chr(39)+DataSetTahsilat.FieldByName('ISLEM_TIPI_ID').AsString+Chr(39);
       DataSetLookUpOdemeTipleri.Filtered:=True;
       if DataSetLookUpOdemeTipleri.RecordCount>0 then DataSetTahsilatlar.FieldByName('_PAYMENT_TYPE').AsString:=DataSetLookUpOdemeTipleri.FieldByName('ADI').AsString;
       DataSetTahsilatlar.FieldByName('_TOTAL').AsFloat:=DataSetTahsilat.FieldByName('ALACAK').asFloat;
       DataSetTahsilatlar.FieldByName('_MONEY').AsString:=DataSetTahsilat.FieldByName('BIRIM').AsString;
       DataSetTahsilatlar.FieldByName('_STATUS_VALUE').AsString:=DataSetTahsilat.FieldByName('DURUM').AsString;
       DataSetTahsilatlar.FieldByName('_STATUS_EXPLANATION').AsString:='Ödenmedi';
       If DataSetTahsilat.FieldByName('DURUM').AsString='True' Then DataSetTahsilatlar.FieldByName('_STATUS_EXPLANATION').AsString:='Ödendi';
       DataSetTahsilatlar.FieldByName('_SUBSTATION').AsString:='MERKEZ';
       DataSetLookUpSube.Filtered:=False;
       DataSetLookUpSube.Filter:='CARI_ID = '+Chr(39)+DataSetTahsilat.FieldByName('SUBE_ID').AsString+Chr(39);
       DataSetLookUpSube.Filtered:=True;
       if DataSetLookUpSube.RecordCount>0 then DataSetTahsilatlar.FieldByName('_SUBSTATION').AsString:=DataSetLookUpSube.FieldByName('UNVANI').AsString;
       DataSetTahsilatlar.Post;
       DataSetTahsilat.Next;
     until DataSetTahsilat.Eof;
   end;

   DataSetTahsilatlar.First;
end;

procedure TLib_HastaTakip_FormHastaHesap.OPanel26Click(Sender: TObject);
begin
  GridFatura.GridWidthAyarla;
end;

Procedure TLib_HastaTakip_FormHastaHesap.BorcVerisiAktar;
Begin
   DataSetIslemler.EmptyDataSet;
   If DataSetIslem.RecordCount>0 Then
   Begin
     DataSetIslem.First;
     Repeat
       DataSetIslemler.Append;
       DataSetIslemler.FieldByName('_ROWNO').AsString:=DataSetIslem.FieldByName('ROWNO').AsString;

       DataSetIslemler.FieldByName('_OPERATION_STATUS').AsString:='False';
       If DataSetIslem.FieldByName('TARIH').AsString<>'' Then
       Begin
         DataSetIslemler.FieldByName('_DATE').AsDateTime:=DataSetIslem.FieldByName('TARIH').AsDateTime;
         DataSetIslemler.FieldByName('_OPERATION_STATUS').AsString:='True';
       end;
       If DataSetIslem.FieldByName('PLAN_TARIHI').AsString<>'' Then DataSetIslemler.FieldByName('_PLAN_DATE').AsDateTime:=DataSetIslem.FieldByName('PLAN_TARIHI').AsDateTime;

       DataSetIslemler.FieldByName('_OPERATION').AsString:=DataSetIslem.FieldByName('ISLEM').AsString;
       DataSetIslemler.FieldByName('_TEETH_NO').AsString:=DataSetIslem.FieldByName('DIS_ID').AsString;
       DataSetIslemler.FieldByName('_DOCTOR').AsString:=DataSetIslem.FieldByName('DOKTOR_ID').AsString;
       DataSetIslemler.FieldByName('_OPERATION_NUMBER').AsString:=DataSetIslem.FieldByName('TEDAVINO').AsString;

       DataSetLookUpDoktor.Filtered:=False;
       DataSetLookUpDoktor.Filter:='CARI_ID = '+Chr(39)+DataSetIslem.FieldByName('DOKTOR_ID').AsString+Chr(39);
       DataSetLookUpDoktor.Filtered:=True;
       If DataSetLookUpDoktor.RecordCount>0 Then DataSetIslemler.FieldByName('_DOCTOR').AsString:=DataSetLookUpDoktor.FieldByName('UNVANI').AsString;

       DataSetIslemler.FieldByName('_TOTAL').AsFloat:=DataSetIslem.FieldByName('TUTAR').asFloat;
       DataSetIslemler.FieldByName('_TAX%').AsFloat:=DataSetIslem.FieldByName('KDV').asFloat;
       DataSetIslemler.FieldByName('_MONEY').AsString:=DataSetIslem.FieldByName('PARABIRIMI').AsString;
       if UpperCase(DataSetIslem.FieldByName('FATURALIMI').AsString)='E' then DataSetIslemler.FieldByName('_INVOICE_STATUS').AsString:='True'
         else DataSetIslemler.FieldByName('_INVOICE_STATUS').AsString:='False';
       DataSetIslemler.FieldByName('_INVOICE_NUMBER').AsString:=DataSetIslem.FieldByName('FATURANO').AsString;
       DataSetIslemler.FieldByName('_PAYMENT_STATUS').AsString:=DataSetIslem.FieldByName('ODENDI').AsString;
       If DataSetIslem.FieldByName('ODENDI').AsString='True' Then
       Begin
         DataSetIslemler.FieldByName('_PAYMENT_STATUS_EXPLANATION').AsString:='Ödendi';
       end else
       Begin
         DataSetIslemler.FieldByName('_PAYMENT_STATUS_EXPLANATION').AsString:='Ödenmedi';
       end;

       DataSetIslemler.FieldByName('_SUBSTATION').AsString:='MERKEZ';
       DataSetLookUpSube.Filtered:=False;
       DataSetLookUpSube.Filter:='CARI_ID = '+Chr(39)+DataSetIslem.FieldByName('SUBE_ID').AsString+Chr(39);
       DataSetLookUpSube.Filtered:=True;
       if DataSetLookUpSube.RecordCount>0 then DataSetIslemler.FieldByName('_SUBSTATION').AsString:=DataSetLookUpSube.FieldByName('UNVANI').AsString;

       DataSetIslemler.Post;
       DataSetIslem.Next;
     until DataSetIslem.Eof;
   end;

   DataSetIslemler.First;
end;

Procedure TLib_HastaTakip_FormHastaHesap.FiltreOlustur;
Begin
  SQLTedaviFiltre:='';
  SQLTarihFiltre:='';
  SQLDoktorFiltre:='';

  if CheckTedaviNo.Checked then
  Begin
    SQLTedaviFiltre:=' AND TEDAVINO = '+Chr(39)+ActiveTedaviNo+Chr(39);
  end;

  if CheckBugunYapilanlar.Checked then
  Begin
    SQLTarihFiltre:=' AND TARIH = '+Chr(39)+TarihToISOString(now)+Chr(39);
  end;

  if CheckDoktor.Checked then
  Begin
    SQLDoktorFiltre:=' AND DOKTOR_ID = '+Chr(39)+ActiveDoctor+Chr(39);
  end;

end;



procedure TLib_HastaTakip_FormHastaHesap.BorcHesaplaa;
  Function Topla(Tur : String) : Double;
  Begin
    DataSetBorc.First;
    Result:=0;
    Repeat
      Result:=Result+DataSetBorc.FieldByName('TUTAR').AsFloat;
      DataSetBorc.Next;
    Until DataSetBorc.Eof;
  End;
  Procedure Ekle(Brim : String);
  Begin
    DataSetBorc.Filtered:=False;
    DataSetBorc.Filter:='PARABIRIMI = '+Chr(39)+Brim+Chr(39);
    DataSetBorc.Filtered:=True;
    DataSetToplamBorc.Append;
    DataSetToplamBorc.FieldByName('_MONEY').AsString:=Brim;
    DataSetToplamBorc.FieldByName('_SUM').AsFloat:=Topla('BORC');
    DataSetToplamBorc.Post;
  End;
Begin
  DataSetOpen(DataSetBorc, 'SELECT TUTAR, PARABIRIMI From TEDAVI'
                          +' Where HASTA_ID = '+Chr(39)+_AktifHastaID+Chr(39)
                          +_SQLMod
                          +' AND DPT = '+Chr(39)+'DT'+Chr(39));
  DataSetToplamBorc.EmptyDataSet;
  Ekle('TL');
  Ekle('DOLAR');
  Ekle('EURO');
  Ekle('STERLIN');
end;

procedure TLib_HastaTakip_FormHastaHesap.CheckBugunYapilanlarClick(
  Sender: TObject);
begin
  if CheckBugunYapilanlar.Checked then
  Begin
    CheckTedaviNo.Checked:=False;
    CheckDoktor.Checked:=False;
    PanelTedaviNo.Height:=30;
    PanelDoctor.Height:=30;
  end;
  FiltreOlustur;
  VeriTabaniAc;
end;

procedure TLib_HastaTakip_FormHastaHesap.CheckDoktorClick(Sender: TObject);
begin
  PanelTedaviNo.Height:=30;
  PanelDoctor.Height:=30;

  if CheckDoktor.Checked then
  Begin
    CheckBugunYapilanlar.Checked:=False;
    CheckTedaviNo.Checked:=False;
    If DataSetDoktorKarti.Active Then
    Begin
      PanelDoctor.Height:=50;
      PanelTedaviNo.Height:=30;
    End;
  end;
  FiltreOlustur;
  VeriTabaniAc;

end;

procedure TLib_HastaTakip_FormHastaHesap.CheckTedaviNoClick(Sender: TObject);
begin
  PanelTedaviNo.Height:=30;
  PanelDoctor.Height:=30;

  if CheckTedaviNo.Checked then
  Begin
    CheckBugunYapilanlar.Checked:=False;
    CheckDoktor.Checked:=False;
    If DataSetTedaviKarti.Active Then
    Begin
      PanelTedaviNo.Height:=70;
      PanelDoctor.Height:=30;
    End;
  end;
  FiltreOlustur;
  VeriTabaniAc;
end;

procedure TLib_HastaTakip_FormHastaHesap.ComboTedaviNoChange(Sender: TObject);
begin
  CheckBugunYapilanlar.Checked:=False;
  CheckTedaviNo.Checked:=True;
  FiltreOlustur;
  VeriTabaniAc;
end;

procedure TLib_HastaTakip_FormHastaHesap.TahsilatHesapla;
  Function Topla(Tur : String) : Double;
  Begin
    DataSetOdenen.First;
    Result:=0;
    Repeat
      If DataSetOdenen.FieldByName('DURUM').AsString='True' Then
      Begin
        Result:=Result+DataSetOdenen.FieldByName('ALACAK').AsFloat;
      End;
      DataSetOdenen.Next;
    Until DataSetOdenen.Eof;
  End;
  Procedure Ekle(Brim : String);
  Begin
    DataSetOdenen.Filtered:=False;
    DataSetOdenen.Filter:='BIRIM = '+Chr(39)+Brim+Chr(39);
    DataSetOdenen.Filtered:=True;
    DataSetToplamOdenen.Append;
    DataSetToplamOdenen.FieldByName('_MONEY').AsString:=Brim;
    DataSetToplamOdenen.FieldByName('_SUM').AsFloat:=Topla('ALACAK');
    DataSetToplamOdenen.Post;
  End;
Begin
  DataSetOpen(DataSetOdenen,'Select ALACAK,BIRIM,DURUM From CARIHAREKET Where'
                    +' KAYNAK_CARI_ID = '+Chr(39)+_AktifHastaID+Chr(39)+' AND'
                    +' KAYNAK_CARIGRUP = '+Chr(39)+'1'+Chr(39));
  if _Mod='2' Then DataSetOdenen.EmptyDataSet;
  DataSetToplamOdenen.EmptyDataSet;
  Ekle('TL');
  Ekle('DOLAR');
  Ekle('EURO');
  Ekle('STERLIN');
end;

procedure TLib_HastaTakip_FormHastaHesap.AltIslemToplamHesapla;
  Function Topla:Double;
  Begin
    DataSetIslem.First;
    Result:=0;
    Repeat
      Result:=Result+DataSetIslem.FieldByName('TUTAR').AsFloat;
      DataSetIslem.Next;
    Until DataSetIslem.Eof;
  End;
  Procedure Ekle(Brim : String);
  Begin
    DataSetIslem.Filtered:=False;
    DataSetIslem.Filter:='PARABIRIMI = '+Chr(39)+Brim+Chr(39);
    DataSetIslem.Filtered:=True;
    DataSetIslemToplami.Append;
    DataSetIslemToplami.FieldByName('_MONEY').AsString:=Brim;
    DataSetIslemToplami.FieldByName('_SUM').AsFloat:=Topla;
    DataSetIslemToplami.Post;
  End;
Begin
  DataSetIslemToplami.EmptyDataSet;
  Ekle('TL');
  Ekle('DOLAR');
  Ekle('EURO');
  Ekle('STERLIN');
end;

procedure TLib_HastaTakip_FormHastaHesap.ActionBorcListesiExecute(
  Sender: TObject);
begin
  PageMain.ActivePage:=TabBorc;
  CheckBugunYapilanlar.Checked:=False;
  CheckTedaviNo.Checked:=False;
  FiltreOlustur;
  VeriTabaniAc;

end;

procedure TLib_HastaTakip_FormHastaHesap.ActionElleFaturaExecute(
  Sender: TObject);
begin
 if PageMain.ActivePage=TabBorc then
 Begin
  AktifIslemRowNo:=DataSetIslemler.FieldByName('_ROWNO').AsString;
  Lib_HastaTakip_FormElleFatura:=TLib_HastaTakip_FormElleFatura.Create(Application);
  Try
    Lib_HastaTakip_FormElleFatura.ImageLogo.Picture:=ImageLogo.Picture;
    Lib_HastaTakip_FormElleFatura._AktifHastaID:=_AktifHastaID;
    FormKapanisModu:='yok';
    Lib_HastaTakip_FormElleFatura.ShowModal;
  finally
    Lib_HastaTakip_FormElleFatura.Free;
    Lib_HastaTakip_FormElleFatura:=nil;
  end;

   if FormKapanisModu='Tamam' then
   Begin
     VeriTabaniAc;
   end;
 end;
end;

procedure TLib_HastaTakip_FormHastaHesap.ActionFaturaDetayiExecute(
  Sender: TObject);
 Var
  AktifFaturaID : String;
begin
   If DataSetFatura.RecordCount=0 Then Exit;

   AktifIslemRowNo := DataSetIslemler.FieldByName('_ROWNO').AsString;

   AktifFaturaID:=DataSetFatura.FieldByName('ROWNO').AsString;
   Try
     FreeAndNil(Lib_HastaTakip_FormFaturaDetayi);
     Application.CreateForm(TLib_HastaTakip_FormFaturaDetayi, Lib_HastaTakip_FormFaturaDetayi);
     KayitModu:='Detay';
     Lib_HastaTakip_FormFaturaDetayi.FaturaRowNo:=DataSetFatura.FieldByName('ROWNO').AsString;
     Lib_HastaTakip_FormFaturaDetayi.ImageLogo.Picture:=ImageLogo.Picture;
     Lib_HastaTakip_FormFaturaDetayi.DataSetKlinikk:=DataSetKlinik;
     Lib_HastaTakip_FormFaturaDetayi.ShowModal;
   finally
     FreeAndNil(Lib_HastaTakip_FormFaturaDetayi);
   end;

   if FormKapanisModu='Tamam' then
   Begin
     VeriTabaniAc;
   end;
end;

procedure TLib_HastaTakip_FormHastaHesap.ActionFaturaKesExecute(
  Sender: TObject);
begin
 if PageMain.ActivePage=TabBorc then
 Begin
    DataSetIslem.Close;

   If not UserRight(UserID, YetkiKodFatura) then Exit;

   ActiveControl:=nil;
   If DataSetIslemler.Active Then
   Begin
     AktifIslemRowNo := DataSetIslemler.FieldByName('_ROWNO').AsString;

     Lib_HastaTakip_FormFaturaDetayi:=TLib_HastaTakip_FormFaturaDetayi.Create(Application);
     Try
       if FaturayaSecilenVerileriAktar then
       Begin
         KayitModu:='Yeni';
         Lib_HastaTakip_FormFaturaDetayi.DataSetTedaviIslemleri.Data:=DataSetIslemler.Data;
         Lib_HastaTakip_FormFaturaDetayi.ImageLogo.Picture:=ImageLogo.Picture;
         Lib_HastaTakip_FormFaturaDetayi.DataSetKlinikk:=DataSetKlinik;
         Lib_HastaTakip_FormFaturaDetayi.AcilisModu:='Normal';
         Lib_HastaTakip_FormFaturaDetayi.ShowModal;
       End;
     finally
       Lib_HastaTakip_FormFaturaDetayi.Free;
       Lib_HastaTakip_FormFaturaDetayi:=nil;
     end;

     if FormKapanisModu='Tamam' then
     Begin
       VeriTabaniAc;
     end;
   end;
 end;

end;

procedure TLib_HastaTakip_FormHastaHesap.ActionGenelDetayExecute(
  Sender: TObject);
 Var
  Tamam : Boolean;
begin
 Tamam:=False;
 if PageMain.ActivePage=TabOdeme then
 Begin
   if DataSetTahsilatlar.RecordCount=0 then Exit;
   ActiveControl:=nil;
   If DataSetTahsilatlar.Active Then AktifOdemeRowNo := DataSetTahsilatlar.FieldByName('_ROWNO').AsString;

   Lib_HastaTakip_FormYeniOdemePlaniOlustur:=TLib_HastaTakip_FormYeniOdemePlaniOlustur.Create(Application);
   Try
     Lib_HastaTakip_FormYeniOdemePlaniOlustur.DetayCariROWNO:=DataSetTahsilatlar.FieldByName('_ROWNO').AsString;
     KayitModu:='Edit';
     Lib_HastaTakip_FormYeniOdemePlaniOlustur.LabelAdi.Caption:=LabelHastaAdii.Caption;
     Lib_HastaTakip_FormYeniOdemePlaniOlustur._AktifHastaID:=_AktifHastaID;
     Lib_HastaTakip_FormYeniOdemePlaniOlustur.ShowModal;
     if FormKapanisModu='Tamam' then Tamam:=True;
     AktifOdemeRowNo:=Lib_HastaTakip_FormYeniOdemePlaniOlustur.AktifKayitID;
   finally
     Lib_HastaTakip_FormYeniOdemePlaniOlustur.Free;
     Lib_HastaTakip_FormYeniOdemePlaniOlustur:=nil;
   end;

   if Tamam then
   Begin
     VeriTabaniAc;
   end;
 end;
end;

procedure TLib_HastaTakip_FormHastaHesap.ActionGenelYeniExecute(
  Sender: TObject);
 Var
  Tamam : Boolean;
Begin
  AktifIslemRowNo := DataSetIslemler.FieldByName('_ROWNO').AsString;

  {if PanelAnlasmaliKurum.Visible then
  Begin
    Lib_HastaTakip_FormOdemeAl:=TLib_HastaTakip_FormOdemeAl.Create(Application);
    Try
      Lib_HastaTakip_FormOdemeAl.Toplam:=Toplam;
      Lib_HastaTakip_FormOdemeAl.Aciklama:=Aciklama;
      Lib_HastaTakip_FormOdemeAl.Birim:=Birim;
      Lib_HastaTakip_FormOdemeAl.KurumYuzdesi:=KurumYuzdesi;
      Lib_HastaTakip_FormOdemeAl.Kurum:=LabelAnlasmaliKurum.Caption;
      Lib_HastaTakip_FormOdemeAl.ShowModal;
      if Lib_HastaTakip_FormOdemeAl.KapanisModu<>'Iptal' then Tamam:=True;
    finally
      Lib_HastaTakip_FormOdemeAl.Free;
    end;
  end else
  Begin

  end;

  if not PanelAnlasmaliKurum.Visible then
  Begin
    Result:=Lib_HastaTakip_FormHastaHesap.YeniOdemeGirisi('Sabit_Tutar',Toplam,Birim,'');
  end;}

  Tamam:=YeniOdemeGirisi( 'Normal',0,'','');

  if Tamam then
  Begin
    PageMain.ActivePage:=TabOdeme;
    ImageTahsilat.Visible:=True;
    ImageBorc.Visible:=False;
    ActiveControl:=GridOdeme;
    VeriTabaniAc;
  end;

end;

procedure TLib_HastaTakip_FormHastaHesap.ActionKapatExecute(Sender: TObject);
begin
  Close;

end;

procedure TLib_HastaTakip_FormHastaHesap.ActionOdemeSilExecute(Sender: TObject);
 Var
  AktifRow : String;
begin
  if PageMain.ActivePage=TabOdeme then
  Begin
    If not UserRight_Delete(UserID, YetkiKodHastaHesabi) then Exit;
    if Lib_Macro.MacroMessage(Message_Question,'Seçili kayýtlarý silmek istediðinizden emin misiniz ?') then
    Begin
      AktifRow:=DataSetTahsilatlar.FieldByName('_ROWNO').AsString;
      GridOdeme.Visible:=False;
      DataSetTahsilatlar.First;
      if DataSetTahsilatlar.RecordCount>0 then
      Repeat
        If DataSetTahsilatlar.FieldByName('_CHECK').AsString='True' Then
        Begin
          SendSQL_NoCursor('Delete From CARIHAREKET Where ROWNO = '+Chr(39)+DataSetTahsilatlar.FieldByName('_ROWNO').AsString+Chr(39));
        end;
        DataSetTahsilatlar.Next;
      until DataSetTahsilatlar.Eof;
      DataSetTahsilatlar.Locate('_ROWNO',AktifRow,[loCaseInsensitive]);
      VeriTabaniAc;
    end;
  end;

end;

procedure TLib_HastaTakip_FormHastaHesap.ActionSecileniYazdirExecute(
  Sender: TObject);
begin
  YazdirmaSekli:='Secilen';
  YaziciHesapla;
  DirektYazdir(AppHandle, ReportPath, 'BorcListesi.Txt',ActivePath);

end;

procedure TLib_HastaTakip_FormHastaHesap.ActionTahsilatListesiExecute(
  Sender: TObject);
begin
  PageMain.ActivePage:=TabOdeme;
  VeriTabaniAc;

end;

procedure TLib_HastaTakip_FormHastaHesap.ActionYazdirExecute(Sender: TObject);
begin
  YazdirmaSekli:='Tum';
  YaziciHesapla;
  DirektYazdir(AppHandle, ReportPath, 'BorcListesi.Txt',ActivePath);
end;

procedure TLib_HastaTakip_FormHastaHesap.ActionYaziciSablonExecute(
  Sender: TObject);
begin
  YazdirmaSekli:='Tum';
  YaziciHesapla;
  YaziciSablonayari(AppHandle, ReportPath,'BorcListesi.Txt',ActivePath);
end;

procedure TLib_HastaTakip_FormHastaHesap.BakiyeHesapla;
Begin
  DataSetKalann.EmptyDataSet;
  DataSetBakiye.EmptyDataSet;
  DataSetToplamOdenen.First;
  DataSetToplamBorc.First;
  Repeat
     DataSetKalann.Append;
     DataSetKalann.FieldByName('_SUM').AsFloat:=DataSetToplamBorc.FieldByName('_SUM').AsFloat-DataSetToplamOdenen.FieldByName('_SUM').AsFloat;
     DataSetKalann.FieldByName('_MONEY').AsString:=DataSetToplamBorc.FieldByName('_MONEY').AsString;
     DataSetKalann.Post;

     DataSetBakiye.Append;
     DataSetBakiye.FieldByName('_SUM').AsFloat:=DataSetToplamBorc.FieldByName('_SUM').AsFloat;
     DataSetBakiye.FieldByName('_PAYMENT').AsFloat:=DataSetToplamOdenen.FieldByName('_SUM').AsFloat;
     DataSetBakiye.FieldByName('_ARREARS').AsFloat:=DataSetToplamBorc.FieldByName('_SUM').AsFloat-DataSetToplamOdenen.FieldByName('_SUM').AsFloat;
     DataSetBakiye.FieldByName('_MONEY').AsString:=DataSetToplamBorc.FieldByName('_MONEY').AsString;
     DataSetBakiye.Post;

     DataSetToplamOdenen.Next;
     DataSetToplamBorc.Next;
  until DataSetToplamBorc.Eof;

  DataSetToplamOdenen.First;

  DataSetKalann.First;
  TimerUyari.Enabled:=False;
  LabelUyari.Visible:=False;
  if (_RiskTutari>0) And (DataSetKalann.FieldByName('_MONEY').AsString ='TL') Then
  Begin
    If DataSetKalann.FieldByName('_SUM').AsFloat>_RiskTutari then
    Begin
      TimerUyari.Enabled:=True;
    end;
  end;

end;


procedure TLib_HastaTakip_FormHastaHesap.TimerUyariTimer(Sender: TObject);
begin
  If not LabelUyari.Visible Then LabelUyari.Visible:=True else LabelUyari.Visible:=False;
end;

procedure TLib_HastaTakip_FormHastaHesap.TimerVeriAcTimer(Sender: TObject);
Begin
   TimerVeriAc.Enabled:=False;
   VerileriGetir;
end;

Procedure TLib_HastaTakip_FormHastaHesap.VeriTabaniAc;
Begin
   GridOdeme.Visible:=False;
   GridIslem.Visible:=False;
   TimerVeriAc.Enabled:=True;
end;

procedure TLib_HastaTakip_FormHastaHesap.YaziciHesapla;
  Function Topla : Double;
  Begin
    DataSetYazdirilacakOdemeler.First;
    Result:=0;
    Repeat
      Result:=Result+DataSetYazdirilacakOdemeler.FieldByName('_TOTAL').AsFloat;
      DataSetYazdirilacakOdemeler.Next;
    Until DataSetYazdirilacakOdemeler.Eof;
  End;
  Procedure Ekle(Brim : String);
  Begin
     DataSetYazdirilacakOdemeler.Filtered:=False;
     DataSetYazdirilacakOdemeler.Filter:='_MONEY = '+Chr(39)+Brim+Chr(39);
     DataSetYazdirilacakOdemeler.Filtered:=True;

     if DataSetYazdirilacakOdemeler.RecordCount>0 then
     Begin
       DatasetSecilenYaziciBakiye.Append;
       DatasetSecilenYaziciBakiye.FieldByName('_MONEY').AsString:=Brim;
       DatasetSecilenYaziciBakiye.FieldByName('_SUM').AsFloat:=Topla;
       DatasetSecilenYaziciBakiye.Post;
     End;
     DataSetYazdirilacakOdemeler.Filtered:=False;
   End;
Begin
  ReportDataSetDelete(ActivePath);

  DataSetOpen(DataSetKartHasta,'SELECT * From KARTHASTA WHERE HASTA_ID = '+Chr(39)+_AktifHastaID+Chr(39));

  DataSetAktifHasta.EmptyDataSet;
  DataSetAktifHasta.Append;
  DataSetAktifHasta.FieldByName('_PATIENT_ID').AsString:=DataSetKartHasta.FieldByName('HASTA_ID').AsString;
  DataSetAktifHasta.FieldByName('_PATIENT_NAME').AsString:=DataSetKartHasta.FieldByName('UNVANI').AsString;
  DataSetAktifHasta.Post;

  DatasetYaziciBakiye.Data:=DatasetBakiye.Data;
  DataSetYazdirilacakOdemeler.Data:=DataSetTahsilatlar.Data;

  if YazdirmaSekli='Secilen' then
  Begin
    if DataSetYazdirilacakOdemeler.RecordCount>0 then
    Begin
      DataSetYazdirilacakOdemeler.First;
      Repeat
        If DataSetYazdirilacakOdemeler.FieldByName('_CHECK').AsString='True' Then DataSetYazdirilacakOdemeler.Next else DataSetYazdirilacakOdemeler.Delete;
      until DataSetYazdirilacakOdemeler.Eof;
    end;
  end;

  DatasetYaziciBakiye.First;
  Repeat
    if (DatasetYaziciBakiye.FieldByName('_SUM').AsFloat=0) And
       (DatasetYaziciBakiye.FieldByName('_PAYMENT').AsFloat=0) And
       (DatasetYaziciBakiye.FieldByName('_ARREARS').AsFloat=0) Then
    Begin
      DatasetYaziciBakiye.Delete;
    end else DatasetYaziciBakiye.Next;
  until DatasetYaziciBakiye.Eof;


  DatasetSecilenYaziciBakiye.Close;
  DatasetSecilenYaziciBakiye.Open;
  DatasetSecilenYaziciBakiye.EmptyDataSet;
  Ekle('TL');
  Ekle('DOLAR');
  Ekle('EURO');
  Ekle('STERLIN');

  XMLDataSetKaydet(DataSetKlinik, ImageLogo.Picture.Graphic, ActivePath,DataSetAktifHasta,2);

  if YazdirmaSekli='Tum' then
  Begin
    XMLDataSetKaydet(DataSetKlinik, ImageLogo.Picture.Graphic, ActivePath,DataSetIslemler,3);
    XMLDataSetKaydet(DataSetKlinik, ImageLogo.Picture.Graphic, ActivePath,DatasetYaziciBakiye,5);
  end;

  if YazdirmaSekli='Secilen' then
  Begin
    XMLDataSetKaydet(DataSetKlinik, ImageLogo.Picture.Graphic, ActivePath,DatasetSecilenYaziciBakiye,5);
  end;

  XMLDataSetKaydet(DataSetKlinik, ImageLogo.Picture.Graphic, ActivePath,DataSetYazdirilacakOdemeler,7);
end;


Function TLib_HastaTakip_FormHastaHesap.FaturayaSecilenVerileriAktar : Boolean;
 Var
   Sayac : Integer;
   EvrakNo : String;
   Sayi : Integer;
   KDVHARIC,KDVTUTARI,TUTARKARSILIK,KDVHARICKARSILIK : Double;
   TKDVHARIC,TKDVTUTARI,TTUTAR, TUTAR : Double;
Begin

   Result:=True;
   FormKapanisModu:='Iptal';

   Lib_HastaTakip_FormFaturaDetayi.ButtonSil.Enabled:=False;

   DataSetOpen(Lib_HastaTakip_FormFaturaDetayi.DataSetKur,'Select * From KUR WHERE ROWNO = '+Chr(39)+'0'+Chr(39));
   DataSetOpen(Lib_HastaTakip_FormFaturaDetayi.DataSetFatura,'SELECT * From FATURA Where ROWNO = '+Chr(39)+'0'+Chr(39));
   DataSetOpen(Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay,'SELECT * From FATURADETAY Where EVRAKNO = '+Chr(39)+'0'+Chr(39));
   DataSetOpen(Lib_HastaTakip_FormFaturaDetayi.DataSetKartHasta,'SELECT * From KARTHASTA Where HASTA_ID = '+Chr(39)+_AktifHastaID+Chr(39));

   DataSetIslemler.First;
   For Sayac:=1 To DataSetIslemler.RecordCount Do
   Begin
     If (DataSetIslemler.FieldByName('_CHECK').AsString='True') And
        (DataSetIslemler.FieldByName('_INVOICE_STATUS').AsString='True') Then
     Begin
        Lib_Macro.MacroMessage(Message_Attention,'Seçimleriniz içerisinde zaten faturalanmýþ iþlemler var !#Lütfen doðru seçim yapýnýz...');
        Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.Cancel;
        Result := False;
        Exit;
     end;
     DataSetIslemler.Next;
   end;

   Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.Insert;
   EvrakNo:=NewRowNo;
   Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('ROWNO').AsString:=EvrakNo;
   Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('SUBE_ID').AsString:=AktifSube_ID;
   Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('SILINDI').AsString:='False';
   Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('KAYITTARIHI').AsString:=DateToStr(Date);
   Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('KAYDEDEN').AsString:=UserName;
   Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('CARI_ID').AsString:=_AktifHastaID;
   Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('UNVANI').AsString:=Lib_HastaTakip_FormFaturaDetayi.DataSetKartHasta.FieldByName('UNVANI').AsString;
   Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('ADISOYADI').AsString:=Lib_HastaTakip_FormFaturaDetayi.DataSetKartHasta.FieldByName('UNVANI').AsString;
   Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('TARIH').AsString:=DateToStr(Date);
   Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('SAAT').AsString:=TimeToStr(Time);
   Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('ADRES').AsString:=Lib_HastaTakip_FormFaturaDetayi.DataSetKartHasta.FieldByName('ADRESI').AsString;
   Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('IL').AsString:=Lib_HastaTakip_FormFaturaDetayi.DataSetKartHasta.FieldByName('IL').AsString;
   Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('ILCE').AsString:=Lib_HastaTakip_FormFaturaDetayi.DataSetKartHasta.FieldByName('ILCE').AsString;
   Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('TEL').AsString:=Lib_HastaTakip_FormFaturaDetayi.DataSetKartHasta.FieldByName('EVTELEFONU').AsString;
   Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('FAX').AsString:=Lib_HastaTakip_FormFaturaDetayi.DataSetKartHasta.FieldByName('FAX').AsString;
   Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('VERGINO').AsString:=Lib_HastaTakip_FormFaturaDetayi.DataSetKartHasta.FieldByName('TCNO').AsString;

   Sayi:=0;
   if DataSetIslemler.RecordCount>0 Then
   Begin
     DataSetIslemler.First;
     For Sayac:=1 To DataSetIslemler.RecordCount Do
     Begin
       If (DataSetIslemler.FieldByName('_CHECK').AsString='True') Then
       Begin
         Inc(Sayi);
         Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.Append;
         Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('EVRAKNO').AsString:=EvrakNo;
         Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('CINS').AsString:=DataSetIslemler.FieldByName('_OPERATION').AsString;
         Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('DISNO').AsString:=DataSetIslemler.FieldByName('_TEETH_NO').AsString;
         Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('MIKTAR').AsString:='1';
         Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('BIRIM').AsString:='Adet';
         Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('KDV').AsFloat:=DataSetIslemler.FieldByName('_TAX%').AsFloat;
         Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('FIYAT').AsString:=DataSetIslemler.FieldByName('_TOTAL').AsString;
         KDVHARIC:=(DataSetIslemler.FieldByName('_TOTAL').AsFloat*100)/(100+DataSetIslemler.FieldByName('_TAX%').AsFloat);
         Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('KDVHARIC').AsFloat:=KDVHARIC;
         Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('PARABIRIMI').AsString:=DataSetIslemler.FieldByName('_MONEY').AsString;
         TUTAR:=Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('MIKTAR').AsFloat*DataSetIslemler.FieldByName('_TOTAL').AsFloat;
         Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('TUTAR').AsFloat:=TUTAR;
         Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('FIYATKARSILIK').AsFloat:=ParaCevir(DataSetKur,DataSetIslemler.FieldByName('_MONEY').AsString,TUTAR);
         TTUTAR:=TTUTAR+TUTAR;
         Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('KDVHARICKARSILIK').AsFloat:=ParaCevir(DataSetKur,DataSetIslemler.FieldByName('_MONEY').AsString,KDVHARIC);
         TKDVHARIC:=TKDVHARIC+KDVHARIC;
         Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('KBIRIM').AsString:=ActiveMoney;
         Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('SILINDI').AsString:='False';
         Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('KAYDEDEN').AsString:=UserName;
         Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('KAYITTARIHI').AsDateTime:=Date;
         Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.Post;
       End;
       DataSetIslemler.Next;
     End;
   end;
   Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.First;

   Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('TOPLAMTUTAR').AsFloat:=TTUTAR;
   Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.Post;
   Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.Edit;
   Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('TOPLAMTUTAR_YAZIILE').AsString:=SayiYaziKurus(TTUTAR,'TÜRK LÝRASI','KURUÞ',2);
   Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('TOPLAMKDV').AsFloat:=TTUTAR-TKDVHARIC;
   Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('KDVHARIC').AsFloat:=TKDVHARIC;
   Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('PARABIRIMI').AsString:=ActiveMoney;

   If Sayi=0 Then
   Begin
      Lib_Macro.MacroMessage(Message_Attention,'Yeni Faturalandýrýlacak Ýþlem Veya Ýþlemler Seçilmemiþ!');
      Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.Cancel;
      Result := False;
   End;

end;

procedure TLib_HastaTakip_FormHastaHesap.FormCreate(Sender: TObject);
begin
  DataSetTahsilatlar.CreateDataSet;
  DataSetIslemler.CreateDataSet;
  DataSetToplamOdenen.CreateDataSet;
  DataSetToplamBorc.CreateDataSet;
  DataSetKalann.CreateDataSet;
  DataSetBakiye.CreateDataSet;
  DataSetIslemToplami.CreateDataSet;
  DataSetAktifHasta.CreateDataSet;
  DatasetYaziciBakiye.CreateDataSet;
  DatasetSecilenYaziciBakiye.CreateDataSet;
end;

procedure TLib_HastaTakip_FormHastaHesap.FormShow(Sender: TObject);
 Var
  Sayac : Integer;
  i : Integer;
  EkSt : String;
Begin
  PageMain.ActivePage:=TabBorc;
  ImageBorc.Visible:=True;
  ImageTahsilat.Visible:=False;
  SQLTedaviFiltre:='';
  SQLTarihFiltre:='';
  SQLDoktorFiltre:='';

  DataSetOpen(DatasetKlinik,'Select * From KARTKLINIK WHERE ROWNO = '+Chr(39)+'0'+Chr(39));
  Try ImageLogo.Picture.LoadFromFile(ImagePath+'\Logo.Bmp');Except End;
  DataSetOpen(DataSetKur,'Select * From KUR WHERE ROWNO = '+Chr(39)+'0'+Chr(39));

  DataSetOpen(DataSetLookUpKasalar,'Select * From KASALAR');
  DataSetOpen(DataSetLookUpBanka,'Select * From BANKALAR');
  DataSetOpen(DataSetLookUpPoslar,'Select * From POSLAR');
  DataSetOpen(DataSetLookUpCekportfoy,'Select * From CEK_PORTFOYLERI');
  DataSetOpen(DataSetLookUpSenetportfoy,'Select * From SENET_PORTFOYLERI');
  DataSetOpen(DataSetLookUpOdemeTipleri,'Select * From ODEME_SEKILLERI');
  DataSetOpen(DataSetLookUpDoktor,'Select * From KARTDOKTOR');
  DataSetOpen(DataSetLookUpSube,'Select * From SUBELER');

  ActiveControl:=nil;
  ActiveTedaviNo:='0';
  PanelTedaviNo.Height:=30;
  PanelDoctor.Height:=30;

  DataSetOpen(DataSetHasta,'Select * From KARTHASTA Where HASTA_ID = '+Chr(39)+_AktifHastaID+Chr(39));
  _RiskTutari:=DataSetHasta.FieldByName('RISK_TUTARI').AsFloat;

  If Trim(DataSetHasta.FieldByName('KURUMREFERANSI').AsString)<>'' Then
  Begin
    DataSetOpen(DataSetAnlasmaliKurum,'SELECT * From KARTANLASMALIKURUM WHERE CARI_ID = '+Chr(39)+DataSetHasta.FieldByName('KURUMREFERANSI').AsString+Chr(39));
    LabelAnlasmaliKurum.Caption:=DataSetAnlasmaliKurum.FieldByName('UNVANI').AsString;
    If DataSetAnlasmaliKurum.RecordCount>0 Then
    Begin
      KurumYuzdesi:=0;
      Try KurumYuzdesi:=DataSetAnlasmaliKurum.FieldByName('KURUM_YUZDESI').AsInteger; Except end;
      KurumYuzde.Caption:=IntToStr(KurumYuzdesi);
      KatilimPayi.Caption:=IntToStr(100-KurumYuzdesi);
      PanelAnlasmaliKurum.Visible:=True;
      PanelKurumBosluk.Visible:=True;
    end;
  end;

  VerileriGetir;
end;

procedure TLib_HastaTakip_FormHastaHesap.GridOdemeDblClick(Sender: TObject);
begin
  ActionGenelDetayExecute(Self);
end;

procedure TLib_HastaTakip_FormHastaHesap.GridOdemeKeyPress(Sender: TObject;
  var Key: Char);
begin
   if Key=Chr(13) then
   Begin
     ActionGenelDetayExecute(Self);
   end;
end;

procedure TLib_HastaTakip_FormHastaHesap.OBitBtn14Click(Sender: TObject);
begin
  ActionGenelYeniExecute(Self);
end;

procedure TLib_HastaTakip_FormHastaHesap.OBitBtn17Click(Sender: TObject);
begin

  If _Libs_Search.DoktorBul(DataSetDoktorKarti,AktifSube_ID) Then
  Begin
    PanelTedaviNo.Height:=30;
    PanelDoctor.Height:=50;
    CheckTedaviNo.Checked:=False;
    CheckBugunYapilanlar.Checked:=False;
    CheckDoktor.Checked:=True;
    ActiveDoctor := DataSetDoktorKarti.FieldByName('CARI_ID').AsString;
    FiltreOlustur;
    VeriTabaniAc;
  end;

end;

procedure TLib_HastaTakip_FormHastaHesap.OBitBtn1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  ImageTahsilat.Visible:=True;
  ImageBorc.Visible:=False;
end;

procedure TLib_HastaTakip_FormHastaHesap.OBitBtn2Click(Sender: TObject);
begin
  If TedaviSec(DataSetTedaviKarti,_AktifHastaID,'T') Then
  Begin
    PanelTedaviNo.Height:=70;
    PanelDoctor.Height:=30;
    CheckTedaviNo.Checked:=True;
    CheckBugunYapilanlar.Checked:=False;
    CheckDoktor.Checked:=False;
    ActiveTedaviNo := DataSetTedaviKarti.FieldByName('_NUMARA').AsString;
    FiltreOlustur;
    VeriTabaniAc;
  end;
end;

procedure TLib_HastaTakip_FormHastaHesap.OBitBtn3MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  ImageTahsilat.Visible:=False;
  ImageBorc.Visible:=True;

end;

procedure TLib_HastaTakip_FormHastaHesap.OBitBtn4Click(Sender: TObject);
begin
  HastaDetayiGoster(_AktifHastaID);

end;

procedure TLib_HastaTakip_FormHastaHesap.OBitBtn8Click(Sender: TObject);
begin
  ActionGenelYeniExecute(Self);
end;

procedure TLib_HastaTakip_FormHastaHesap.OBitBtn9Click(Sender: TObject);
begin
  ActionGenelDetayExecute(Self);
end;

procedure TLib_HastaTakip_FormHastaHesap.GridFaturaDblClick(Sender: TObject);
begin
  ActionFaturaDetayiExecute(Self);
end;

procedure TLib_HastaTakip_FormHastaHesap.GridFaturaKeyPress(Sender: TObject;
  var Key: Char);
begin
  if Key=Chr(13) Then ActionFaturaDetayiExecute(Self);
end;

end.
