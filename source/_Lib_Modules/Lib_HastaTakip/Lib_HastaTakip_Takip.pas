unit Lib_HastaTakip_Takip;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, OBitBtn, StdCtrls, ODBMemo, Buttons, ORadioButton, OLabel, ExtCtrls,
  OPanel, DB, DBClient, ActnList, XPStyleActnCtrls, ActnMan;

type
  TLib_HastaTakip_FormTakip = class(TOForm)
    DataSourceDurum: TDataSource;
    DataSetDurum: TClientDataSet;
    OPanel3: TOPanel;
    OPanel7: TOPanel;
    OLabel7: TOLabel;
    R1: TORadioButton;
    R2: TORadioButton;
    R3: TORadioButton;
    R4: TORadioButton;
    R5: TORadioButton;
    OPanel2: TOPanel;
    ODBMemo2: TODBMemo;
    OPanel9: TOPanel;
    OBitBtn4: TOBitBtn;
    OBitBtn1: TOBitBtn;
    OPanel6: TOPanel;
    LabelBaslik: TOLabel;
    OLabel1: TOLabel;
    OBitBtn3: TOBitBtn;
    OPanel4: TOPanel;
    OPanel5: TOPanel;
    ActionList1: TActionList;
    ActionKaydet: TAction;
    ActionKapat: TAction;
    OPanel1: TOPanel;
    OPanel10: TOPanel;
    OPanel8: TOPanel;
    OPanel12: TOPanel;
    OPanel13: TOPanel;
    OPanel16: TOPanel;
    OPanel17: TOPanel;
    OPanel18: TOPanel;
    OPanel19: TOPanel;
    OPanel20: TOPanel;
    OPanel22: TOPanel;
    OPanel23: TOPanel;
    OPanel25: TOPanel;
    OPanel26: TOPanel;
    OPanel11: TOPanel;
    OPanel14: TOPanel;
    OPanel15: TOPanel;
    OPanel21: TOPanel;
    OPanel24: TOPanel;
    OPanel27: TOPanel;
    LabelAktarilanSTERLIN: TOLabel;
    LabelYapilanSTERLIN: TOLabel;
    LabelKalanSTERLIN: TOLabel;
    LabelBorcTL: TOLabel;
    LabelBorcKalanSTERLIN: TOLabel;
    DataSetHesap: TClientDataSet;
    LabelBorcEURo: TOLabel;
    LabelBorcDOLAR: TOLabel;
    LabelBorcSTERLIN: TOLabel;
    LabelOdenenSTERLIN: TOLabel;
    LabelOdenenEURO: TOLabel;
    LabelOdenenDOLAR: TOLabel;
    LabelOdenenTL: TOLabel;
    LabelBorcKalanEURO: TOLabel;
    LabelBorcKalanDOLAR: TOLabel;
    LabelBorcKalanTL: TOLabel;
    LabelAktarilanEURO: TOLabel;
    LabelAktarilanDOLAR: TOLabel;
    LabelAktarilanTL: TOLabel;
    LabelYapilanEURO: TOLabel;
    LabelYapilanDOLAR: TOLabel;
    LabelYapilanTL: TOLabel;
    LabelKalanEURO: TOLabel;
    LabelKalanDOLAR: TOLabel;
    LabelKalanTL: TOLabel;
    procedure ActionKapatExecute(Sender: TObject);
    procedure ActionKaydetExecute(Sender: TObject);
    procedure OPanel6Click(Sender: TObject);
    procedure OBitBtn3Click(Sender: TObject);
    procedure OBitBtn2Click(Sender: TObject);
    procedure Edit1Change(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    BakiyeTL : Double;
    BakiyeDOLAR : Double;
    BakiyeEURO : Double;
    BakiyeSTERLIN : Double;
    OdenenTL : Double;
    OdenenDOLAR : Double;
    OdenenEURO : Double;
    OdenenSTERLIN : Double;

    AktarilanTL : Double;
    AktarilanDolar : Double;
    AktarilanEuro : Double;
    AktarilanSterlin : Double;

    YapilanTL : Double;
    YapilanDolar : Double;
    YapilanEuro : Double;
    YapilanSterlin : Double;
    { Public declarations }
  end;

var
  Lib_HastaTakip_FormTakip: TLib_HastaTakip_FormTakip;

implementation

uses O_ComponentConst, Lib_MacroDB, Lib_Macro, _Libs_Search, _Lib_Const, _Lib_RightCode;

{$R *.dfm}

procedure TLib_HastaTakip_FormTakip.ActionKapatExecute(Sender: TObject);
begin
  Close;
end;

procedure TLib_HastaTakip_FormTakip.ActionKaydetExecute(Sender: TObject);
begin
  If not UserRight_Update(UserID, YetkiKodTedaviDurumu) then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'Tedavi Durumu Kaydetme Yetkiniz Yok');
    Exit;
  end;

  DataSetDurum.Edit;
  DataSetDurum.FieldByName('TEDAVIDURUMU').AsString:='';
  DataSetDurum.FieldByName('HASTA_ID').AsString:=AktifHastaID;
  If R1.Checked Then DataSetDurum.FieldByName('TEDAVIDURUMU').AsString:='1';
  If R2.Checked Then DataSetDurum.FieldByName('TEDAVIDURUMU').AsString:='2';
  If R3.Checked Then DataSetDurum.FieldByName('TEDAVIDURUMU').AsString:='3';
  If R4.Checked Then DataSetDurum.FieldByName('TEDAVIDURUMU').AsString:='4';
  If R5.Checked Then DataSetDurum.FieldByName('TEDAVIDURUMU').AsString:='5';
  DataSetDurum.Post;
  SaveTable(DataSetDurum);
  DataSetDurum.Close;
  FormKapanisModu:='Tamam';
  Close;

end;

procedure TLib_HastaTakip_FormTakip.Edit1Change(Sender: TObject);
begin;
end;

procedure TLib_HastaTakip_FormTakip.FormShow(Sender: TObject);
begin
   FormKapanisModu:='Iptal';

   DataSetOpen(DataSetDurum,'Select * From KARTHASTA Where'
                  +' HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39));
   DataSetDurum.Edit;
   R1.Checked:=False;
   R2.Checked:=False;
   R3.Checked:=False;
   R4.Checked:=False;
   R5.Checked:=False;
   If DataSetDurum.FieldByName('TEDAVIDURUMU').AsString='1' Then R1.Checked:=True;
   If DataSetDurum.FieldByName('TEDAVIDURUMU').AsString='2' Then R2.Checked:=True;
   If DataSetDurum.FieldByName('TEDAVIDURUMU').AsString='3' Then R3.Checked:=True;
   If DataSetDurum.FieldByName('TEDAVIDURUMU').AsString='4' Then R4.Checked:=True;
   If DataSetDurum.FieldByName('TEDAVIDURUMU').AsString='5' Then R5.Checked:=True;


   DataSetOpen(DataSetHesap,'Select SUM(TUTAR) From TEDAVI Where'
                  +' HASTA_ID ='+Chr(39)+AktifHastaID+Chr(39)
                  +' AND DPT ='+Chr(39)+'DT'+Chr(39)
                  +' AND PARABIRIMI ='+Chr(39)+'TL'+Chr(39));
   BakiyeTL:=DataSetHesap.Fields[0].AsFloat;


   DataSetOpen(DataSetHesap,'Select SUM(TUTAR) From TEDAVI Where'
                  +' HASTA_ID ='+Chr(39)+AktifHastaID+Chr(39)
                  +' AND DPT ='+Chr(39)+'DT'+Chr(39)
                  +' AND PARABIRIMI ='+Chr(39)+'DOLAR'+Chr(39));
   BakiyeDOLAR:=DataSetHesap.Fields[0].AsFloat;

   DataSetOpen(DataSetHesap,'Select SUM(TUTAR) From TEDAVI Where'
                  +' HASTA_ID ='+Chr(39)+AktifHastaID+Chr(39)
                  +' AND DPT ='+Chr(39)+'DT'+Chr(39)
                  +' AND PARABIRIMI ='+Chr(39)+'EURO'+Chr(39));
   BakiyeEURO:=DataSetHesap.Fields[0].AsFloat;

   DataSetOpen(DataSetHesap,'Select SUM(TUTAR) From TEDAVI Where'
                  +' HASTA_ID ='+Chr(39)+AktifHastaID+Chr(39)
                  +' AND DPT ='+Chr(39)+'DT'+Chr(39)
                  +' AND PARABIRIMI ='+Chr(39)+'STERLIN'+Chr(39));
   BakiyeSTERLIN:=DataSetHesap.Fields[0].AsFloat;

   {-------------------------}
   DataSetOpen(DataSetHesap,'Select SUM(ALACAK) From CARIHAREKET Where'
                    +' KAYNAK_CARI_ID = '+Chr(39)+AktifHastaID+Chr(39)
                    +' AND KAYNAK_CARIGRUP = '+Chr(39)+'1'+Chr(39)
                    +' AND DURUM = '+Chr(39)+'True'+Chr(39)
                    +' AND BIRIM = '+Chr(39)+'TL'+Chr(39));
   OdenenTL:=DataSetHesap.Fields[0].AsFloat;

   DataSetOpen(DataSetHesap,'Select SUM(ALACAK) From CARIHAREKET Where'
                    +' KAYNAK_CARI_ID = '+Chr(39)+AktifHastaID+Chr(39)
                    +' AND KAYNAK_CARIGRUP = '+Chr(39)+'1'+Chr(39)
                    +' AND DURUM = '+Chr(39)+'True'+Chr(39)
                    +' AND BIRIM = '+Chr(39)+'DOLAR'+Chr(39));
   OdenenDOLAR:=DataSetHesap.Fields[0].AsFloat;

   DataSetOpen(DataSetHesap,'Select SUM(ALACAK) From CARIHAREKET Where'
                    +' KAYNAK_CARI_ID = '+Chr(39)+AktifHastaID+Chr(39)
                    +' AND KAYNAK_CARIGRUP = '+Chr(39)+'1'+Chr(39)
                    +' AND DURUM = '+Chr(39)+'True'+Chr(39)
                    +' AND BIRIM = '+Chr(39)+'EURO'+Chr(39));
   OdenenEURO:=DataSetHesap.Fields[0].AsFloat;

   DataSetOpen(DataSetHesap,'Select SUM(ALACAK) From CARIHAREKET Where'
                    +' KAYNAK_CARI_ID = '+Chr(39)+AktifHastaID+Chr(39)
                    +' AND KAYNAK_CARIGRUP = '+Chr(39)+'1'+Chr(39)
                    +' AND DURUM = '+Chr(39)+'True'+Chr(39)
                    +' AND BIRIM = '+Chr(39)+'STERLIN'+Chr(39));
   OdenenSTERLIN:=DataSetHesap.Fields[0].AsFloat;


   LabelBorcTL.Caption:=DoubleToString(DoubleToDouble_Two(BakiyeTL),MacroFormat)+' TL';
   LabelBorcDOLAR.Caption:=DoubleToString(DoubleToDouble_Two(BakiyeDOLAR),MacroFormat)+' DOLAR';
   LabelBorcEURO.Caption:=DoubleToString(DoubleToDouble_Two(BakiyeEURO),MacroFormat)+' EURO';
   LabelBorcSTERLIN.Caption:=DoubleToString(DoubleToDouble_Two(BakiyeSTERLIN),MacroFormat)+' STERLIN';

   LabelOdenenTL.Caption:=DoubleToString(DoubleToDouble_Two(OdenenTL),MacroFormat)+' TL';
   LabelOdenenDOLAR.Caption:=DoubleToString(DoubleToDouble_Two(OdenenDOLAR),MacroFormat)+' DOLAR';
   LabelOdenenEURO.Caption:=DoubleToString(DoubleToDouble_Two(OdenenEURO),MacroFormat)+' EURO';
   LabelOdenenSTERLIN.Caption:=DoubleToString(DoubleToDouble_Two(OdenenSTERLIN),MacroFormat)+' STERLIN';

   LabelBorcKalanTL.Caption:=DoubleToString(DoubleToDouble_Two(BakiyeTL-OdenenTL),MacroFormat)+' TL';
   LabelBorcKalanDOLAR.Caption:=DoubleToString(DoubleToDouble_Two(BakiyeDOLAR-OdenenDOLAR),MacroFormat)+' DOLAR';
   LabelBorcKalanEURO.Caption:=DoubleToString(DoubleToDouble_Two(BakiyeEURO-OdenenEURO),MacroFormat)+' EURO';
   LabelBorcKalanSTERLIN.Caption:=DoubleToString(DoubleToDouble_Two(BakiyeSTERLIN-OdenenSTERLIN),MacroFormat)+' STERLIN';

   if (DoubleToDouble_Two(BakiyeTL-OdenenTL))<=0 then LabelBorcKalanTL.Tag:=3;
   if (DoubleToDouble_Two(BakiyeDOLAR-OdenenDOLAR))<=0 then LabelBorcKalanDOLAR.Tag:=3;
   if (DoubleToDouble_Two(BakiyeEURO-OdenenEURO))<=0 then LabelBorcKalanEURO.Tag:=3;
   if (DoubleToDouble_Two(BakiyeSTERLIN-OdenenSTERLIN))<=0 then LabelBorcKalanSTERLIN.Tag:=3;

   AktarilanTL := BakiyeTL;
   AktarilanDOLAR := BakiyeDOLAR;
   AktarilanEURO := BakiyeEURO;
   AktarilanSTERLIN := BakiyeSTERLIN;

   DataSetOpen(DataSetHesap,'Select SUM(TUTAR) From TEDAVI Where'
                  +' HASTA_ID ='+Chr(39)+AktifHastaID+Chr(39)
                  +' AND DPT ='+Chr(39)+'DT'+Chr(39)
                  +' AND DURUM ='+Chr(39)+'True'+Chr(39)
                  +' AND PARABIRIMI ='+Chr(39)+'TL'+Chr(39));
   YapilanTL:=DataSetHesap.Fields[0].AsFloat;

   DataSetOpen(DataSetHesap,'Select SUM(TUTAR) From TEDAVI Where'
                  +' HASTA_ID ='+Chr(39)+AktifHastaID+Chr(39)
                  +' AND DPT ='+Chr(39)+'DT'+Chr(39)
                  +' AND DURUM ='+Chr(39)+'True'+Chr(39)
                  +' AND PARABIRIMI ='+Chr(39)+'DOLAR'+Chr(39));
   YapilanDOLAR:=DataSetHesap.Fields[0].AsFloat;

   DataSetOpen(DataSetHesap,'Select SUM(TUTAR) From TEDAVI Where'
                  +' HASTA_ID ='+Chr(39)+AktifHastaID+Chr(39)
                  +' AND DPT ='+Chr(39)+'DT'+Chr(39)
                  +' AND DURUM ='+Chr(39)+'True'+Chr(39)
                  +' AND PARABIRIMI ='+Chr(39)+'EURO'+Chr(39));
   YapilanEURO:=DataSetHesap.Fields[0].AsFloat;

   DataSetOpen(DataSetHesap,'Select SUM(TUTAR) From TEDAVI Where'
                  +' HASTA_ID ='+Chr(39)+AktifHastaID+Chr(39)
                  +' AND DPT ='+Chr(39)+'DT'+Chr(39)
                  +' AND DURUM ='+Chr(39)+'True'+Chr(39)
                  +' AND PARABIRIMI ='+Chr(39)+'STERLIN'+Chr(39));
   YapilanSTERLIN:=DataSetHesap.Fields[0].AsFloat;

   LabelAktarilanTL.Caption:=DoubleToString(DoubleToDouble_Two(AktarilanTL),MacroFormat)+' TL';
   LabelAktarilanDOLAR.Caption:=DoubleToString(DoubleToDouble_Two(AktarilanDOLAR),MacroFormat)+' DOLAR';
   LabelAktarilanEURO.Caption:=DoubleToString(DoubleToDouble_Two(AktarilanEURO),MacroFormat)+' EURO';
   LabelAktarilanSTERLIN.Caption:=DoubleToString(DoubleToDouble_Two(AktarilanSTERLIN),MacroFormat)+' STERLIN';

   LabelYapilanTL.Caption:=DoubleToString(DoubleToDouble_Two(YapilanTL),MacroFormat)+' TL';
   LabelYapilanDOLAR.Caption:=DoubleToString(DoubleToDouble_Two(YapilanDOLAR),MacroFormat)+' DOLAR';
   LabelYapilanEURO.Caption:=DoubleToString(DoubleToDouble_Two(YapilanEURO),MacroFormat)+' EURO';
   LabelYapilanSTERLIN.Caption:=DoubleToString(DoubleToDouble_Two(YapilanSTERLIN),MacroFormat)+' STERLIN';

   LabelKalanTL.Caption:=DoubleToString(DoubleToDouble_Two(AktarilanTL-YapilanTL),MacroFormat)+' TL';
   LabelKalanDOLAR.Caption:=DoubleToString(DoubleToDouble_Two(AktarilanDOLAR-YapilanDOLAR),MacroFormat)+' DOLAR';
   LabelKalanEURO.Caption:=DoubleToString(DoubleToDouble_Two(AktarilanEURO-YapilanEURO),MacroFormat)+' EURO';
   LabelKalanSTERLIN.Caption:=DoubleToString(DoubleToDouble_Two(AktarilanSTERLIN-YapilanSTERLIN),MacroFormat)+' STERLIN';

   if (DoubleToDouble_Two(AktarilanTL-YapilanTL))<=0 then LabelKalanTL.Tag:=3;
   if (DoubleToDouble_Two(AktarilanDOLAR-YapilanDOLAR))<=0 then LabelKalanDOLAR.Tag:=3;
   if (DoubleToDouble_Two(AktarilanEURO-YapilanEURO))<=0 then LabelKalanEURO.Tag:=3;
   if (DoubleToDouble_Two(AktarilanSTERLIN-YapilanSTERLIN))<=0 then LabelKalanSTERLIN.Tag:=3;

end;


procedure TLib_HastaTakip_FormTakip.OBitBtn2Click(Sender: TObject);
 Var
  GeciciTarih    : TDate;
  KontrolPeryodu : Integer;
  Sayac          : Integer;
  Yil,Ay,Gun     :   Word;
begin
  DataSetDurum.Edit;
  DataSetDurum.FieldByName('SONISLEMTARIHI').AsString:=DateToStr(Date);
end;

procedure TLib_HastaTakip_FormTakip.OBitBtn3Click(Sender: TObject);
begin
  HastaDetayiGoster(AktifHastaID);
end;

procedure TLib_HastaTakip_FormTakip.OPanel6Click(Sender: TObject);
begin
  R2.Checked:=True;
end;

end.
