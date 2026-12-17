unit Lib_Tedavi_Main;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, stdctrls, DateUtils, _CGWindow, ExtCtrls, OPanel, Oimage, OBitBtn, AdvCircularProgress,
  OEdit, ActnList, XPStyleActnCtrls, ActnMan, DBCtrls, DB, DBClient, OLabel,
  Grids, DBGrids, ODBGrid, Buttons, AdvOfficeButtons, Mask, ODBEdit, OCheckBox,
  OCombo, ODBtext;

type
  TLib_Tedavi_Form_Main = class(TCGForm)
    OPanel1: TOPanel;
    PanelBarrrrr: TOPanel;
    Panel_Tedavi: TOPanel;
    OPanel3: TOPanel;
    PAnelAnaMenu: TOPanel;
    Diagnoz: TOBitBtn;
    ButtonPlanlama: TOBitBtn;
    Tedavi: TOBitBtn;
    ButtonIzlem: TOBitBtn;
    ActionManager1: TActionManager;
    Esc: TAction;
    F8: TAction;
    F9: TAction;
    F4: TAction;
    F2: TAction;
    F5: TAction;
    F10: TAction;
    ActionSablon: TAction;
    ActionHastaDetay: TAction;
    ActionYeni: TAction;
    ActionDoktorSec: TAction;
    DataSetKartHasta: TClientDataSet;
    DataSourceHasta: TDataSource;
    TimerActive: TTimer;
    TimerShow: TTimer;
    DataSourceIslem: TDataSource;
    DataSetIslem: TClientDataSet;
    PanelSecilenIslem: TOPanel;
    SecilenAktifIslem: TOLabel;
    OLabel11: TOLabel;
    DataSetDiagNoCad: TClientDataSet;
    DataSetIslemListesi: TClientDataSet;
    DataSet_Doktor: TClientDataSet;
    TimerTedaviVeriAc: TTimer;
    DataSourceIslemListesi: TDataSource;
    DataSetAktifIslem: TClientDataSet;
    TimerHareket: TTimer;
    DataSetYeni: TClientDataSet;
    DataSetIslemler: TClientDataSet;
    DataSourceIslemler: TDataSource;
    DataSetModel: TClientDataSet;
    ImageF2_1: TImage;
    ImageF2_2: TImage;
    ImageF2_3: TImage;
    OPanel5: TOPanel;
    PanelMenu: TOPanel;
    OPanel7: TOPanel;
    OPanel8: TOPanel;
    OPanel9: TOPanel;
    OPanel13: TOPanel;
    OPanel15: TOPanel;
    OLabel2: TOLabel;
    OPanel16: TOPanel;
    OPanel10: TOPanel;
    OPanel11: TOPanel;
    OLabel1: TOLabel;
    OPanel12: TOPanel;
    OPanel14: TOPanel;
    OPanel17: TOPanel;
    OBitBtn12: TOBitBtn;
    OPanel20: TOPanel;
    OPanel91: TOPanel;
    OPanel65: TOPanel;
    OPanel67: TOPanel;
    PanelDoktorSec: TOPanel;
    OPanel18: TOPanel;
    ButtonDoktorSec: TOBitBtn;
    OPanel19: TOPanel;
    OPanel21: TOPanel;
    OPanel26: TOPanel;
    PanelIslem: TOPanel;
    PanelGurup1: TOPanel;
    PanelGurup11: TOPanel;
    PanelGurup2: TOPanel;
    ButtonTedaviEndodonti: TOBitBtn;
    PanelGurup22: TOPanel;
    PanelGurup3: TOPanel;
    ButtonCerrahiListesi: TOBitBtn;
    PanelGurup33: TOPanel;
    PanelGurup4: TOPanel;
    OBitBtn5: TOBitBtn;
    PanelGurup44: TOPanel;
    PanelGurup5: TOPanel;
    OBitBtn6: TOBitBtn;
    PanelGurup55: TOPanel;
    PanelGurup6: TOPanel;
    OBitBtn7: TOBitBtn;
    PanelGurup66: TOPanel;
    PanelGurup7: TOPanel;
    OBitBtn8: TOBitBtn;
    PanelGurup77: TOPanel;
    PanelGurup0: TOPanel;
    PanelGurup00: TOPanel;
    PanelGridIslem: TOPanel;
    GridIslem: TODBGrid;
    OPanel23: TOPanel;
    OPanel22: TOPanel;
    PanelUstYuva: TOPanel;
    PanelHesap: TOPanel;
    PanelDisler: TOPanel;
    OPanel34: TOPanel;
    OBitBtn13: TOBitBtn;
    Image17: TImage;
    MemoAyar: TListBox;
    OPanel36: TOPanel;
    PanelDisTool: TOPanel;
    Button3DNormal: TOBitBtn;
    ButtonF2: TOBitBtn;
    ButtonCene: TOBitBtn;
    BSut: TOBitBtn;
    BEriskin: TOBitBtn;
    OPanel37: TOPanel;
    Panel3DCene: TOPanel;
    TekDis: TOPanel;
    OPanel35: TOPanel;
    OPanel42: TOPanel;
    L18: TOLabel;
    L17: TOLabel;
    L15: TOLabel;
    L16: TOLabel;
    L11: TOLabel;
    L12: TOLabel;
    L13: TOLabel;
    L14: TOLabel;
    L28: TOLabel;
    L27: TOLabel;
    L26: TOLabel;
    L25: TOLabel;
    L24: TOLabel;
    L23: TOLabel;
    L22: TOLabel;
    L21: TOLabel;
    L48: TOLabel;
    L47: TOLabel;
    L46: TOLabel;
    L45: TOLabel;
    L44: TOLabel;
    L43: TOLabel;
    L42: TOLabel;
    L41: TOLabel;
    L31: TOLabel;
    L32: TOLabel;
    L33: TOLabel;
    L34: TOLabel;
    L35: TOLabel;
    L36: TOLabel;
    L37: TOLabel;
    L38: TOLabel;
    R18: TOCheckBox;
    R17: TOCheckBox;
    R16: TOCheckBox;
    R15: TOCheckBox;
    R14: TOCheckBox;
    R13: TOCheckBox;
    R11: TOCheckBox;
    R48: TOCheckBox;
    R47: TOCheckBox;
    R46: TOCheckBox;
    R45: TOCheckBox;
    R44: TOCheckBox;
    R43: TOCheckBox;
    R42: TOCheckBox;
    R41: TOCheckBox;
    R31: TOCheckBox;
    R32: TOCheckBox;
    R33: TOCheckBox;
    R34: TOCheckBox;
    R35: TOCheckBox;
    R36: TOCheckBox;
    R37: TOCheckBox;
    R38: TOCheckBox;
    R21: TOCheckBox;
    R22: TOCheckBox;
    R23: TOCheckBox;
    R24: TOCheckBox;
    R25: TOCheckBox;
    R26: TOCheckBox;
    R27: TOCheckBox;
    R28: TOCheckBox;
    OPanel54: TOPanel;
    OPanel55: TOPanel;
    R12: TOCheckBox;
    OPanel38: TOPanel;
    PanelTekdis: TOPanel;
    OPanel39: TOPanel;
    OLabel3: TOLabel;
    OLabel6: TOLabel;
    OPanel40: TOPanel;
    OPanel45: TOPanel;
    AktifDisNo: TLabel;
    OPanel46: TOPanel;
    OPanel47: TOPanel;
    OPanel48: TOPanel;
    PanelAgiz: TOPanel;
    PanelCeneYuvasi: TPanel;
    OPanel50: TOPanel;
    ComboALt: TAdvOfficeCheckBox;
    ComboUst: TAdvOfficeCheckBox;
    ComboTransp: TAdvOfficeCheckBox;
    CIntro: TAdvOfficeCheckBox;
    OPanel51: TOPanel;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    ButtonAgizTamEkran: TSpeedButton;
    SpeedButton5: TSpeedButton;
    SpeedButton6: TSpeedButton;
    OPanel52: TOPanel;
    Panel3DPano: TOPanel;
    Panel3DPanoo: TOPanel;
    PanelYapilanIslemler: TOPanel;
    OPanel25: TOPanel;
    PanelIslemBaslik: TOPanel;
    PanelTedaviIslemleri: TOPanel;
    DataSetReportt: TClientDataSet;
    PanelF2: TOPanel;
    OPanel4: TOPanel;
    F2K: TImage;
    F2_3: TImage;
    F2_2: TImage;
    F2_1: TImage;
    F2_1T: TImage;
    F2_2T: TImage;
    F2_3T: TImage;
    F2_1B: TImage;
    OLabel16: TOLabel;
    OLabel19: TOLabel;
    Panel3: TPanel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label11: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label24: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Panel7: TPanel;
    Label38: TLabel;
    Label39: TLabel;
    Label40: TLabel;
    Label49: TLabel;
    Label50: TLabel;
    Label51: TLabel;
    Label52: TLabel;
    Label53: TLabel;
    Label54: TLabel;
    Label55: TLabel;
    Label56: TLabel;
    Label58: TLabel;
    Label59: TLabel;
    Label60: TLabel;
    Label61: TLabel;
    Label62: TLabel;
    OPanel53: TOPanel;
    OLabel15: TOLabel;
    ButtonGizle: TOBitBtn;
    Image2: TImage;
    DataSourceDiagnoCat: TDataSource;
    TimerIntro1: TTimer;
    TimerIntro2: TTimer;
    TimerTrans: TTimer;
    TimerIntro3: TTimer;
    TimerIntro4: TTimer;
    OPanel32: TOPanel;
    PanelIslemler: TOPanel;
    OPanel28: TOPanel;
    OPanel33: TOPanel;
    OPanel56: TOPanel;
    GridIslemler: TODBGrid;
    PanelDisNotlar: TOPanel;
    DataSetDisNotlari: TClientDataSet;
    PanelDisNotlari: TOPanel;
    OPanel49: TOPanel;
    OBitBtn4: TOBitBtn;
    OPanel58: TOPanel;
    OLabel4: TOLabel;
    OPanel59: TOPanel;
    OPanel60: TOPanel;
    PanelPano: TOPanel;
    PanelCene: TOPanel;
    ImageDisNotu: TImage;
    OBitBtn10: TOBitBtn;
    GridPanel1: TGridPanel;
    AdvCircularProgress5: TAdvCircularProgress;
    TimerDisMenusuDegistir: TTimer;
    _DataSet: TClientDataSet;
    _DataSet_ROWNO: TStringField;
    _DataSet_DATE: TDateField;
    _DataSet_DOCTOR: TStringField;
    _DataSet_TEETH: TStringField;
    _DataSet_YUZEY: TStringField;
    _DataSet_OPERATION: TStringField;
    _DataSet_TOTAL: TFloatField;
    _DataSet_MONEY: TStringField;
    _DataSet_STATUS: TStringField;
    OPanel2: TOPanel;
    Panel_Grid_Tedavi: TOPanel;
    DataSetTedaviNumaralari: TClientDataSet;
    GridPanel2: TGridPanel;
    AdvCircularProgress1: TAdvCircularProgress;
    PanelBar: TOPanel;
    PanelNumaralar: TOPanel;
    OPanel57: TOPanel;
    ComboTedaviNoo: TOCombo;
    DisNo: TOLabel;
    IslemMesaji: TOLabel;
    ODBtext1: TODBtext;
    ODBtext2: TODBtext;
    ODBtext3: TODBtext;
    LabelDoktor: TOLabel;
    OLabel5: TOLabel;
    OBitBtn9: TOBitBtn;
    ComboTedaviNumaralari: TOCombo;
    GridPlan: TODBGrid;
    ButtonYazdir: TOBitBtn;
    ButtonSablon: TOBitBtn;
    GridTedavi: TODBGrid;
    GridDiagnoz: TODBGrid;
    LookUpDoktor: TClientDataSet;
    Image3: TImage;
    DataSetPirim: TClientDataSet;
    OPanel24: TOPanel;
    OPanel29: TOPanel;
    OPanel43: TOPanel;
    PanelTekDisAyar: TOPanel;
    OPanel44: TOPanel;
    OPanel61: TOPanel;
    OPanel62: TOPanel;
    ODBEdit1: TODBEdit;
    ODBEdit2: TODBEdit;
    ODBEdit3: TODBEdit;
    OBitBtn54: TOBitBtn;
    OBitBtn53: TOBitBtn;
    OPanel63: TOPanel;
    OPanel64: TOPanel;
    OPanel66: TOPanel;
    OBitBtn56: TOBitBtn;
    OBitBtn57: TOBitBtn;
    OBitBtn59: TOBitBtn;
    OBitBtn58: TOBitBtn;
    OPanel68: TOPanel;
    OPanel69: TOPanel;
    OPanel70: TOPanel;
    OPanel71: TOPanel;
    OPanel72: TOPanel;
    OPanel73: TOPanel;
    OPanel74: TOPanel;
    OPanel75: TOPanel;
    OPanel76: TOPanel;
    OPanel77: TOPanel;
    OPanel78: TOPanel;
    OPanel79: TOPanel;
    OPanel80: TOPanel;
    OPanel81: TOPanel;
    ODBEdit6: TODBEdit;
    ODBEdit5: TODBEdit;
    ODBEdit4: TODBEdit;
    EditKonumX: TODBEdit;
    ODBEdit8: TODBEdit;
    ODBEdit7: TODBEdit;
    OBitBtn45: TOBitBtn;
    OBitBtn47: TOBitBtn;
    OBitBtn60: TOBitBtn;
    OBitBtn48: TOBitBtn;
    OBitBtn61: TOBitBtn;
    OBitBtn62: TOBitBtn;
    OBitBtn49: TOBitBtn;
    OBitBtn50: TOBitBtn;
    OBitBtn64: TOBitBtn;
    OBitBtn63: TOBitBtn;
    OBitBtn65: TOBitBtn;
    OBitBtn66: TOBitBtn;
    OLabel8: TOLabel;
    OLabel9: TOLabel;
    OLabel18: TOLabel;
    OPanel41: TOPanel;
    OBitBtn16: TOBitBtn;
    ButtonDiagnozListesi: TOBitBtn;
    OBitBtn2: TOBitBtn;
    DataSetReport: TClientDataSet;
    DataSetReport_DATE: TDateField;
    DataSetReport_DOCTOR: TStringField;
    DataSetReport_TEETH: TStringField;
    DataSetReport_TEETH_AREA: TStringField;
    DataSetReport_OPERATION: TStringField;
    DataSetReport_TOTAL: TFloatField;
    DataSetReport_MONEY: TStringField;
    _DataSetReport: TClientDataSet;
    DataSetReportHasta: TClientDataSet;
    DataSetReportHasta_PATIENT_NAME: TStringField;
    DoktorTarifesi: TClientDataSet;
    DoktorTarifeTipi: TClientDataSet;
    DataSetTedaviAdlari: TClientDataSet;
    ComboTedaviAdlari: TOCombo;
    OPanel30: TOPanel;
    OPanel31: TOPanel;
    PanelButton: TOPanel;
    ButtonSil: TOBitBtn;
    Image4: TImage;
    DetayButton: TOBitBtn;
    Image7: TImage;
    ButtonAktar: TOBitBtn;
    ButtonHesapOzetii: TOBitBtn;
    Image8: TImage;
    DataSetKurum: TClientDataSet;
    DataSetReport_Toplam: TClientDataSet;
    DataSetReport_Toplam_TOTAL: TFloatField;
    DataSetReport_Toplam_MONEY: TStringField;
    SecilenAktifIslemAciklama: TOLabel;
    Oimage1: TOimage;
    DataSetTedaviKart: TClientDataSet;
    OBitBtn1: TOBitBtn;
    ButtonAnemnez: TOBitBtn;
    DataSetAnemnez: TClientDataSet;
    ImageAnemnez: TImage;
    DataSet_Ayarlar: TClientDataSet;
    BoslukButtonAktari: TImage;
    ActionAyar: TAction;
    BoslukTumunuSil: TImage;
    OBitBtn3: TOBitBtn;
    ButtonTumunuSil: TOBitBtn;
    Image1: TImage;
    procedure OPanel34Click(Sender: TObject);
    procedure GridTedaviTitleClick(Column: TColumn);
    procedure ButtonTumunuSilClick(Sender: TObject);
    procedure ActionAyarExecute(Sender: TObject);
    procedure ButtonAnemnezClick(Sender: TObject);
    procedure OBitBtn1Click(Sender: TObject);
    procedure ButtonRVGClick(Sender: TObject);
    procedure F2Execute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ComboTedaviNooChange(Sender: TObject);
    procedure TimerDisMenusuDegistirTimer(Sender: TObject);
    procedure PanelTekDisAyarResize(Sender: TObject);
    procedure PanelCeneResize(Sender: TObject);
    procedure PanelPanoResize(Sender: TObject);
    procedure ButtonGizleClick(Sender: TObject);
    procedure OBitBtn13Click(Sender: TObject);
    procedure ButtonIzlemClick(Sender: TObject);
    procedure ActionYeniExecute(Sender: TObject);
    procedure R48Click(Sender: TObject);
    procedure R48MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure ButtonAgizTamEkranClick(Sender: TObject);
    procedure SpeedButton5Click(Sender: TObject);
    procedure SpeedButton6Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure TimerIntro4Timer(Sender: TObject);
    procedure TimerIntro3Timer(Sender: TObject);
    procedure TimerTransTimer(Sender: TObject);
    procedure TimerIntro2Timer(Sender: TObject);
    procedure TimerIntro1Timer(Sender: TObject);
    procedure CIntroClick(Sender: TObject);
    procedure ComboTranspClick(Sender: TObject);
    procedure ComboUstClick(Sender: TObject);
    procedure ComboALtClick(Sender: TObject);
    procedure OBitBtn65Click(Sender: TObject);
    procedure OBitBtn66Click(Sender: TObject);
    procedure OBitBtn64Click(Sender: TObject);
    procedure OBitBtn63Click(Sender: TObject);
    procedure OBitBtn49Click(Sender: TObject);
    procedure OBitBtn50Click(Sender: TObject);
    procedure OBitBtn61Click(Sender: TObject);
    procedure OBitBtn62Click(Sender: TObject);
    procedure OBitBtn60Click(Sender: TObject);
    procedure OBitBtn48Click(Sender: TObject);
    procedure OBitBtn45Click(Sender: TObject);
    procedure OBitBtn47Click(Sender: TObject);
    procedure OBitBtn59Click(Sender: TObject);
    procedure OBitBtn58Click(Sender: TObject);
    procedure OBitBtn56Click(Sender: TObject);
    procedure OBitBtn57Click(Sender: TObject);
    procedure OBitBtn54Click(Sender: TObject);
    procedure OBitBtn53Click(Sender: TObject);
    procedure OBitBtn16Click(Sender: TObject);
    procedure OBitBtn10Click(Sender: TObject);
    procedure ActionSablonExecute(Sender: TObject);
    procedure F10Execute(Sender: TObject);
    procedure F8Execute(Sender: TObject);
    procedure F5Execute(Sender: TObject);
    procedure GridListeKeyPress(Sender: TObject; var Key: Char);
    procedure GridListeDblClick(Sender: TObject);
    procedure F4Execute(Sender: TObject);
    procedure F9Execute(Sender: TObject);
    procedure PanelTekDisAyarMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure PanelTekDisAyarMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure PanelTekDisAyarMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure PanelCeneMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure PanelCeneMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure PanelCeneMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure PanelPanoMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure PanelPanoMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure PanelPanoMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure TimerHareketTimer(Sender: TObject);
    procedure GridIslemCellClick(Column: TColumn);
    procedure OBitBtn8Click(Sender: TObject);
    procedure OBitBtn7Click(Sender: TObject);
    procedure OBitBtn6Click(Sender: TObject);
    procedure OBitBtn5Click(Sender: TObject);
    procedure ButtonCerrahiListesiClick(Sender: TObject);
    procedure ButtonTedaviEndodontiClick(Sender: TObject);
    procedure OBitBtn2Click(Sender: TObject);
    procedure ButtonDiagnozListesiClick(Sender: TObject);
    procedure ButtonDoktorSecClick(Sender: TObject);
    procedure ActionDoktorSecExecute(Sender: TObject);
    procedure ActionHastaDetayExecute(Sender: TObject);
    procedure TimerTedaviVeriAcTimer(Sender: TObject);
    procedure DiagnozClick(Sender: TObject);
    procedure ButtonPlanlamaClick(Sender: TObject);
    procedure TedaviClick(Sender: TObject);
    procedure ButtonF2Click(Sender: TObject);
    procedure BSutClick(Sender: TObject);
    procedure BEriskinClick(Sender: TObject);
    procedure Button3DNormalClick(Sender: TObject);
    procedure ButtonCeneClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure TimerActiveTimer(Sender: TObject);
    procedure TimerShowTimer(Sender: TObject);
    procedure EscExecute(Sender: TObject);

  private
    { Private declarations }
  public
    Disler : String;

    IslemTarihi : TDateTime;
    TedaviNumarasi : Integer;
    PlanNumarasi : Integer;
    TedaviAdi : String;
    PlanAdii : String;

    YeniNumara : Integer;

    IslemTuru : String;
    TiklananDisNumarasi : String;
    Bolge : String;
    AktifRenk : TColor;
    YuzSayisi : Byte;
    DragStart: TPoint;
    AktifRowNo : String;
    AktifIslemTuru:String;
    DisNotu : Array [1..64] of TOBitBtn;

    AktifDoktorID : String;
    DoktorPirimi : Integer;
    DoktorPirimTipii : String;

    TARIFEADI : String;
    TARIFETUTAR : String;
    TARIFEKDV   : String;
    TARIFEPARABIRIMI : String;
    INDIRIMORANI : String;

    TedaviTutarlariGizle : Boolean;
    YetkiDoktorSec : Boolean;

    DisMenusu:Integer;

    Kayit_Yetki_Koduu : String;

    Acilis_Menusu : String;

    Plandan_Islenen_Yapilmadi_Olsunn : Boolean;
    Dogrudan_Islenen_Yapilmadi_Olsun : Boolean;
    Dogrudan_Islenen_Tedavilerin_Yapilma_Tarihi_Bos_Olsun : Boolean;
    Plandan_Aktarilmayan_Farkli_Renki : Boolean;

    _Mod : String;

    Procedure TedaviAyarlariGetir;
    Procedure TedaviAc;
    Procedure PlanAc;
    Procedure DiagnozAc;
    Procedure TumIslemleriAc;
    Procedure DisNotlariAc;
    Procedure YaziciHazirla;
    Procedure PanoAc;
    Procedure F2FormAc;
    Procedure CeneAc;
    Function TedaviDetayGoster(AktifRowNo : String) : Boolean;
    Procedure IslemTablariniKapat;
    Procedure ButunGruplariKapat;
    Procedure GurupAc(No : Integer; IslemGurubu : Integer);
    Procedure DisNotuFormuAc(DisNo:String);
    Procedure TutarlariGizle;
    Procedure TutarlariGoster;
    Procedure KayitGir;
    Procedure Konumlandir(Durum:String;Artis:Double);
    Function F2BolgeselKontrol(DisNo : String):Boolean;
    Procedure SonIslemTarihiniGir;
    Procedure DisKlik(DisNo : String; Mode:String);
    Procedure ComboSifirla;
    procedure ButtonDisNotuClick(Sender: TObject);
    Procedure IslemVeriAc;
    Procedure ComboTedaviNumaralariEkle;
    Procedure BosNumaraAl;
    Procedure LookUpVeriAktar;
    Procedure IslemleriAc;
    Procedure Set_AktifDoktor;
    Function TedaviNoAc(_Mod : String; _No : Integer):Boolean;
    { Public declarations }
  end;

var
  Lib_Tedavi_Form_Main: TLib_Tedavi_Form_Main;

implementation

uses O_ComponentConst, _Lib_Modules, _Lib_Const, Lib_Macro, Lib_MacroDB, _Libs_Search,
  _Komut3D, _OpenGL, Lib_MacroReport,
  _OBJLoader, Lib_Tedavi_BolgeSec, _Lib_RightCode, Lib_Tedavi_DisSec,
  Lib_Tedavi_Hakkinda, Lib_Tedavi_3DAyar, Lib_Tedavi_DisNotlari,
  Lib_Tedavi_TedaviAyar, Lib_Tedavi_PlanHesap, Lib_Tedavi_TedaviyeAktar,
  Lib_Tedavi_TedaviDetayi, Lib_Tedavi_TedaviNotlari, DataSets,
  Lib_Tedavi_TedaviAdiGirisi, Lib_Tedavi_Calistir, _Lib;

{$R *.dfm}


procedure TLib_Tedavi_Form_Main.ComboTedaviNooChange(Sender: TObject);
begin
  Try
    If IslemTuru='T' Then
    Begin
     TedaviNumarasi:=StrToInt(ComboTedaviNumaralari.Items[ComboTedaviNoo.ItemIndex]);
     TedaviAdi:=Trim(ComboTedaviAdlari.Items[ComboTedaviNoo.ItemIndex]);
    end;
    If IslemTuru='P' Then
    Begin
     PlanNumarasi:=StrToInt(ComboTedaviNumaralari.Items[ComboTedaviNoo.ItemIndex]);
     PlanAdii:=Trim(ComboTedaviAdlari.Items[ComboTedaviNoo.ItemIndex]);
    end;
    IslemVeriAc;
  Except
  end;
end;

Function TLib_Tedavi_Form_Main.TedaviNoAc(_Mod : String; _No : Integer):Boolean;
 Var
  Tamam : Boolean;
  _Ad : String;
begin
  Result:=False;
  Tamam:=False;
  _Ad:='';
  Lib_Tedavi_Form_TedaviAdiGirisi:=TLib_Tedavi_Form_TedaviAdiGirisi.Create(Application);
  Try
    Lib_Tedavi_Form_TedaviAdiGirisi._KayitModu:=_Mod;
    Lib_Tedavi_Form_TedaviAdiGirisi._TarihStart:='none';
    Lib_Tedavi_Form_TedaviAdiGirisi._TarihStop:='none';
    if DataSetIslem.RecordCount>0 then
    Begin
      DataSetIslem.Last;
      Lib_Tedavi_Form_TedaviAdiGirisi._TarihStart:=Lib_MacroDB.TarihToString(DataSetIslem.FieldByName('TARIH').AsDateTime, MacroFormat);
      DataSetIslem.First;
      Lib_Tedavi_Form_TedaviAdiGirisi._TarihStop:=Lib_MacroDB.TarihToString(DataSetIslem.FieldByName('TARIH').AsDateTime, MacroFormat);
    end;
    
    If IslemTuru='P' Then
    Begin
      Lib_Tedavi_Form_TedaviAdiGirisi.AcilisModu:='P';
      Lib_Tedavi_Form_TedaviAdiGirisi.LabelBaslik.Caption:='Plan No : ';
      Lib_Tedavi_Form_TedaviAdiGirisi.Caption:='PLAN ADI';
      Lib_Tedavi_Form_TedaviAdiGirisi.LabelBaslik.Caption:='Plan No';
      Lib_Tedavi_Form_TedaviAdiGirisi.LabelField.Caption:='Plan Adý';
      Lib_Tedavi_Form_TedaviAdiGirisi._TedaviNo:=PlanNumarasi;
    End;
    If IslemTuru='T' Then
    Begin
      Lib_Tedavi_Form_TedaviAdiGirisi.AcilisModu:='T';
      Lib_Tedavi_Form_TedaviAdiGirisi.Caption:='TEDAVÝ ADI';
      Lib_Tedavi_Form_TedaviAdiGirisi.LabelBaslik.Caption:='Tedavi No : ';
      Lib_Tedavi_Form_TedaviAdiGirisi.LabelBaslik.Caption:='Tedavi No';
      Lib_Tedavi_Form_TedaviAdiGirisi.LabelField.Caption:='Tedavi Adý';
      Lib_Tedavi_Form_TedaviAdiGirisi._TedaviNo:=TedaviNumarasi;
    end;
    Lib_Tedavi_Form_TedaviAdiGirisi.ShowModal;
    if Lib_Tedavi_Form_TedaviAdiGirisi.KapanisModu then Tamam:=True;
    _Ad:=Lib_Tedavi_Form_TedaviAdiGirisi._Adi;
  finally
    Lib_Tedavi_Form_TedaviAdiGirisi.Free;
    Lib_Tedavi_Form_TedaviAdiGirisi:=nil;
  end;

  if Tamam then
  Begin
    Result:=True;
    If IslemTuru='P' Then
    Begin
      PlanAdii:=Trim(_Ad);
    end;
    If IslemTuru='T' Then
    Begin
      TedaviAdi:=Trim(_Ad);
    end;
    IslemVeriAc;
  end;
end;


Procedure TLib_Tedavi_Form_Main.Set_AktifDoktor;
Begin
   LabelDoktor.Caption:=DataSet_Doktor.FieldByName('UNVANI').AsString;
   AktifDoktorID:=DataSet_Doktor.FieldByName('CARI_ID').AsString;

   DataSetOpen(DataSetPirim,'Select * From PERSONEL_ISLEM Where CARI_ID = '+Chr(39)+AktifDoktorID+Chr(39));

   DoktorPirimi:=0;
   DoktorPirimTipii:='0';

   if DataSet_Doktor.FieldByName('PIRIMSEKLI').AsString='01' then
   Begin
     DoktorPirimTipii:='01';
     DoktorPirimi:=DataSet_Doktor.FieldByName('PRIMYUZDE').AsInteger;
   end;

   if DataSet_Doktor.FieldByName('PIRIMSEKLI').AsString='02' then
   Begin
     DoktorPirimTipii:='02';
     DoktorPirimi:=0;
   end;

   if DataSet_Doktor.FieldByName('PIRIMSEKLI').AsString='03' then
   Begin
     DoktorPirimTipii:='03';
     DoktorPirimi:=0;
   end;

   if DataSet_Doktor.FieldByName('CALISMASEKLI').AsString='01' then
   Begin
     DoktorPirimi:=0;
     DoktorPirimTipii:='0';
   end;

   DataSetOpen(DoktorTarifeTipi,'Select * From KARTDOKTOR Where CARI_ID = '+Chr(39)+AktifDoktorID+Chr(39));
   DataSetOpen(DoktorTarifesi,'Select * From PERSONEL_ISLEM Where CARI_ID = '+Chr(39)+AktifDoktorID+Chr(39));

end;


Procedure TLib_Tedavi_Form_Main.IslemleriAc;
Begin
  if IslemTuru='D' then DiagnozAc;
  if IslemTuru='P' then PlanAc;
  if IslemTuru='T' then TedaviAc;

  YapilanIslemModelleriniOlustur;
  TumModelleriBas;
  TumIslemleriAc;
  DisNotlariAc;

  if IslemTuru='D' then
  Begin
    ButtonDiagnozListesiClick(Self);
  end;

  Panel_Grid_Tedavi.Visible:=True;

  Try ActiveControl:=GridTedavi; Except End;
  Try ActiveControl:=GridPlan; Except End;
  Try ActiveControl:=GridDiagnoz; Except End;
end;


Procedure TLib_Tedavi_Form_Main.LookUpVeriAktar;
Begin
   if DataSetIslem.RecordCount>0 then
   Begin
     DataSetIslem.First;
     Repeat
       DataSetIslem.Edit;
       DataSetIslem.FieldByName('DOKTOR').AsString:='none';
       LookUpDoktor.Filtered:=False;
       LookUpDoktor.Filter:='CARI_ID = '+Chr(39)+DataSetIslem.FieldByName('DOKTOR_ID').AsString+Chr(39);
       LookUpDoktor.Filtered:=True;
       if LookUpDoktor.RecordCount>0 then DataSetIslem.FieldByName('DOKTOR').AsString:='Doktor : '+LookUpDoktor.FieldByName('UNVANI').AsString;

       if DataSetIslem.FieldByName('DURUM').AsString<>'False' then DataSetIslem.FieldByName('DURUM').AsString:='True';
       if DataSetIslem.FieldByName('TARIH').AsString='' then DataSetIslem.FieldByName('DURUM').AsString:='False';
       if DataSetIslem.FieldByName('TARIH').AsString<>'' then DataSetIslem.FieldByName('DURUM').AsString:='True';
       if DataSetIslem.FieldByName('PLAN_TARIHI').AsString='' then DataSetIslem.FieldByName('PLAN_TARIHI').AsString:=DataSetIslem.FieldByName('TARIH').AsString;
       DataSetIslem.Post;
       DataSetIslem.Next;
     until DataSetIslem.Eof;
   end;
end;


Procedure TLib_Tedavi_Form_Main.BosNumaraAl;
 Var
  _Numara:Integer;
  _BosNumara : Integer;
  _Sayac : Integer;
Begin
  IslemTarihi:=Date;

  _BosNumara:=0;
  If ComboTedaviNumaralari.Items.Count>0 Then
  Begin
    _Numara:=StrToInt(ComboTedaviNumaralari.Items[_Sayac]);
    if _Numara=1 then
    Begin
      for _Sayac := 0 to ComboTedaviNumaralari.Items.Count-1  do
      Begin
        if StrToInt(ComboTedaviNumaralari.Items[_Sayac])<>_Numara then
        Begin
          if StrToInt(ComboTedaviNumaralari.Items[_Sayac])>_Numara+1 then _BosNumara:=_Numara+1;
          _Numara:=StrToInt(ComboTedaviNumaralari.Items[_Sayac]);
        end;
      end;
      if _BosNumara=0 then _BosNumara:=_Numara+1;
    end else _BosNumara:=1;
  end;

  if _BosNumara=0 then
  Begin
    _BosNumara:=1;
  end;

  YeniNumara:=_BosNumara;
end;


Procedure TLib_Tedavi_Form_Main.ComboTedaviNumaralariEkle;
  Var
   _TedaviNo : Integer;
   _ItemIndex : Integer;
   Sayac : Integer;
   _TedaviString : String;

   _Tur : String;
   _IslemNumarasii : Integer;
   _TedaviAdiLabel : String;
   _Adi : String;
   _BosMod : Boolean;

   _TedaviAdi : string;
   _Sayac : Integer;
   _Item : String;
   _TarihStart : String;
   _TarihStop : String;
   _Aktif : String;
Begin
   if IslemTuru='T' then
   Begin
     DataSetOpen(DataSetTedaviNumaralari,'SELECT * From TEDAVI_KARTLARI'
                         +' Where HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39)
                         +' And KART_TIPI = '+Chr(39)+IslemTuru+Chr(39)
                         +' Order By TEDAVINO');
     _Tur := 'DT';
     _IslemNumarasii:=TedaviNumarasi;
     _TedaviAdiLabel := 'Tedavi'
   end;
   if IslemTuru='P' then
   Begin
     _Tur := 'DP';
     _IslemNumarasii:=PlanNumarasi;
     _TedaviAdiLabel := 'Plan'
   end;

   If _IslemNumarasii<=0 Then _IslemNumarasii:=1;

   DataSetOpen(DataSetTedaviKart,'SELECT * From TEDAVI_KARTLARI'
                       +' Where HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39)
                       +' And KART_TIPI = '+Chr(39)+IslemTuru+Chr(39)
                       +' Order By TEDAVINO');

   DataSetOpen(DataSetTedaviNumaralari,'SELECT TEDAVINO, TARIH From TEDAVI'
                         +' Where HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39)
                         +' AND DPT = '+Chr(39)+_Tur+Chr(39)
                         +' Order By TEDAVINO, TARIH ');


   ComboTedaviNumaralari.Clear;
   ComboTedaviAdlari.Clear;
   ComboTedaviNoo.Items.Clear;

   for Sayac := 1 to 99 do
   Begin
     DataSetTedaviKart.Filtered:=False;
     DataSetTedaviKart.Filter:='TEDAVINO ='+IntToStr(Sayac);
     DataSetTedaviKart.Filtered:=True;

     DataSetTedaviNumaralari.Filtered:=False;
     DataSetTedaviNumaralari.Filter:='TEDAVINO ='+IntToStr(Sayac);
     DataSetTedaviNumaralari.Filtered:=True;

     _TedaviString:=IntToStr(Sayac);
     if Length(IntToStr(Sayac))=1 then _TedaviString:='0'+IntToStr(Sayac);

     _Item:=_TedaviAdiLabel+' No: ['+_TedaviString+']';

     _TedaviAdi:='none';
     _TarihStart:='none';
     _TarihStop:='none';

     if DataSetTedaviKart.RecordCount>0 then
     Begin
       If Trim(DataSetTedaviKart.FieldByName('TEDAVI_ADI').AsString)<>'' Then _TedaviAdi:=Trim(DataSetTedaviKart.FieldByName('TEDAVI_ADI').AsString);
     end;

     if DataSetTedaviNumaralari.RecordCount>0 then
     Begin
       DataSetTedaviNumaralari.First;
       _TarihStart:=Lib_MAcroDB.TarihToString(DataSetTedaviNumaralari.FieldByName('TARIH').AsDateTime, MacroFormat);
       DataSetTedaviNumaralari.Last;
       _TarihStop:=Lib_MAcroDB.TarihToString(DataSetTedaviNumaralari.FieldByName('TARIH').AsDateTime, MacroFormat);
     end;

     _Aktif:='';
     If DataSetTedaviKart.FieldByName('AKTIF').AsString='True' Then _Aktif:='*';

     if (_TarihStart<>'none') or (_TedaviAdi<>'none') then
     Begin
       _Item:=_Aktif+_TedaviAdiLabel+' No: ['+_TedaviString+']'+'  Baþlangýç: '+_TarihStart+'  Bitiþ: '+_TarihStop+' Adý: '+_TedaviAdi;
     end;

     ComboTedaviNumaralari.Items.Add(IntToStr(Sayac));
     ComboTedaviAdlari.Items.Add(_TedaviAdi);

     ComboTedaviNoo.Items.Add(_Item);
   end;
   ComboTedaviNoo.ItemIndex:=_IslemNumarasii-1;

   if IslemTuru='T' then
   Begin
     TedaviNumarasi:=_IslemNumarasii;
   end;
   if IslemTuru='P' then
   Begin
     PlanNumarasi:=_IslemNumarasii;
   end;
End;

Procedure TLib_Tedavi_Form_Main.IslemVeriAc;
Begin
  Panel_Grid_Tedavi.Visible:=False;
  TimerTedaviVeriAc.Enabled:=True;
end;

Procedure TLib_Tedavi_Form_Main.TedaviAc;
  Var
   _Sayac : Integer;
   _SQLMod : String;
Begin
   IslemTuru:='T';

   Kayit_Yetki_Koduu:=YetkiKodTedavi;

   PanelGurup0.Visible:=False;

   ButtonAktar.Enabled:=False;

   ButtonHesapOzetii.Enabled:=True;
   DetayButton.Enabled:=True;
   PanelIslemBaslik.Caption:='YAPILAN ÝÞLEMLER';

   ButtonPlanlama.MacroButtonStyle:=Macro_BsTabOff;
   Tedavi.MacroButtonStyle:=Macro_BsTabOff;
   Diagnoz.MacroButtonStyle:=Macro_BsTabOff;
   ButtonIzlem.MacroButtonStyle:=Macro_BsTabOff;
   Tedavi.MacroButtonStyle:=Macro_BsTabOn;

   GridPlan.Visible:=False;
   GridDiagnoz.Visible:=False;
   GridTedavi.Visible:=True;

   PanelNumaralar.Visible:=True;

   ComboTedaviNumaralariEkle;

   _SQLMod:='';
   if _Lib.ModOku='2' then _SQLMod:=' AND FATURALIMI = '+Chr(39)+'E'+Chr(39);

   DataSetOpen(DataSetModel,'SELECT * From TEDAVI WHERE HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39)+
                         _SQLMod+
                         ' ORDER BY TARIH, ROWNO');

   DataSetOpen(DataSetIslem,'SELECT * From TEDAVI WHERE HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39)+
                         ' AND DPT = '+Chr(39)+'DT'+Chr(39)+
                         ' AND TEDAVINO = '+IntToStr(TedaviNumarasi)+
                         _SQLMod+
                         ' ORDER BY TARIH Desc, ROWNO Desc');
   LookUpVeriAktar;

   DataSetIslem.First;
   DataSetIslem.Locate('ROWNO',AktifRowNo,[loCaseInsensitive]);


end;

Procedure TLib_Tedavi_Form_Main.PlanAc;
  Var
   _Sayac : Integer;
Begin

   IslemTuru:='P';

   Kayit_Yetki_Koduu:=YetkiKodPlan;

   PanelGurup0.Visible:=False;

   ButtonAktar.Enabled:=True;

   ButtonHesapOzetii.Enabled:=True;
   DetayButton.Enabled:=True;
   PanelDisler.Visible:=True;
   PanelIslemBaslik.Caption:='PLANLANAN ÝÞLEMLER';

   ButtonPlanlama.MacroButtonStyle:=Macro_BsTabOff;
   Tedavi.MacroButtonStyle:=Macro_BsTabOff;
   Diagnoz.MacroButtonStyle:=Macro_BsTabOff;
   ButtonIzlem.MacroButtonStyle:=Macro_BsTabOff;
   ButtonPlanlama.MacroButtonStyle:=Macro_BsTabOn;

   GridPlan.Visible:=True;
   GridDiagnoz.Visible:=False;
   GridTedavi.Visible:=False;

   PanelNumaralar.Visible:=True;

   ComboTedaviNumaralariEkle;

   DataSetOpen(DataSetIslem,'SELECT * From TEDAVI WHERE HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39)+
                         ' AND DPT = '+Chr(39)+'DP'+Chr(39)+
                         ' AND TEDAVINO = '+IntToStr(PlanNumarasi)+
                         ' ORDER BY TARIH Desc, ROWNO Desc');

   DataSetOpen(DataSetModel,'SELECT * From TEDAVI WHERE HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39)+
                         ' ORDER BY TARIH, ROWNO');

   LookUpVeriAktar;
                         
   DataSetIslem.First;
   DataSetIslem.Locate('ROWNO',AktifRowNo,[loCaseInsensitive]);

end;

procedure TLib_Tedavi_Form_Main.R48Click(Sender: TObject);
begin
   SecilenDisiGoster;

end;

procedure TLib_Tedavi_Form_Main.R48MouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
ComboSifirla;

end;

Procedure TLib_Tedavi_Form_Main.DiagnozAc;
  Var
   _Sayac : Integer;
Begin
   IslemTuru:='D';

   Kayit_Yetki_Koduu:=YetkiKodDiagnoz;

   PanelGurup0.Visible:=True;

   ButtonAktar.Enabled:=False;

   ButtonHesapOzetii.Enabled:=False;
   PanelDisler.Visible:=True;
   ButtonPlanlama.MacroButtonStyle:=Macro_BsTabOff;
   PanelIslemBaslik.Caption:='DÝAGNOZ ÝÞLEMLERÝ';
   Tedavi.MacroButtonStyle:=Macro_BsTabOff;
   Diagnoz.MacroButtonStyle:=Macro_BsTabOff;
   ButtonIzlem.MacroButtonStyle:=Macro_BsTabOff;
   Diagnoz.MacroButtonStyle:=Macro_BsTabOn;

   GridPlan.Visible:=False;
   GridDiagnoz.Visible:=True;
   GridTedavi.Visible:=False;

   PanelNumaralar.Visible:=False;

   DataSetOpen(DataSetIslem,'SELECT * From TEDAVI WHERE HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39)+
                         ' AND DPT = '+Chr(39)+'D'+Chr(39)+
                         ' ORDER BY TARIH Desc, ROWNO Desc');

   DataSetOpen(DataSetModel,'SELECT * From TEDAVI WHERE HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39)+
                         ' ORDER BY TARIH, ROWNO');

   LookUpVeriAktar;

   DataSetIslem.First;                      
   DataSetIslem.Locate('ROWNO',AktifRowNo,[loCaseInsensitive]);                         

end;

Procedure TLib_Tedavi_Form_Main.TumIslemleriAc;
 Var
  _SQLMod : String;
Begin
   _SQLMod:='';
   if _Lib.ModOku='2' then _SQLMod:=' AND FATURALIMI = '+Chr(39)+'E'+Chr(39);

   DataSetOpen(DataSetIslemler,'SELECT * From TEDAVI WHERE HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39)+
                         ' AND DPT = '+Chr(39)+'DT'+Chr(39)+
                         _SQLMod+
                         ' ORDER BY TEDAVINO Desc, ROWNO Desc');

end;

Procedure TLib_Tedavi_Form_Main.DisNotlariAc;
 var
  Sayac: Integer;
  Say : Integer;
  Bulundu : Boolean;
  DisNo  : String;
  DisNumarasi : String;
Begin
  DataSetOpen(DataSetDisNotlari,'Select * From DISNOTLARI Where '+
                  'HASTAID = '+Chr(39)+AktifHastaID+Chr(39)+
                  ' Order By DISNO');

  for Sayac := 1 to 64 do
  Begin
    Try
      DisNotu[Sayac].Free;
      DisNotu[Sayac]:=nil;
    Except
    end;
  end;

  DataSetDisNotlari.Last;
  Sayac:=0;
  if DataSetDisNotlari.RecordCount>0 then
  Repeat
    DisNo:=DataSetDisNotlari.FieldByName('DISNO').AsString+'#';
    DisNumarasi:=DataSetDisNotlari.FieldByName('DISNO').AsString;
    Bulundu:=False;
    if Sayac>0 then
    for Say := 1 to Sayac do
    Begin
      if DisNo=DisNotu[Say].Caption then Bulundu:=True;
    end;
    if not Bulundu then
    Begin
      inc(Sayac);
      DisNotu[Sayac]:=TOBitBtn.Create(PanelDisNotlari);
      DisNotu[Sayac].Name:='DisNotu'+DisNumarasi;
      DisNotu[Sayac].Align:=AlLeft;
      DisNotu[Sayac].OnClick:=ButtonDisNotuClick;
      DisNotu[Sayac].Width:=44;
      DisNotu[Sayac].Picture:=ImageDisNotu.Picture;
      DisNotu[Sayac].Caption:=DisNo;
      DisNotu[Sayac].Parent:=PanelDisNotlari;
      DisNotu[Sayac].MacroButtonStyle:=Macro_BsTabOff;
      DisNotu[Sayac].Show;
      DisNotu[Sayac].Refresh;
    end;
    DataSetDisNotlari.Prior;
  until DataSetDisNotlari.Bof;


end;


Procedure TLib_Tedavi_Form_Main.YaziciHazirla;
 Var
  Islem : String;

procedure AltIslemToplamHesapla;
  Function Topla:Double;
  Begin
    _DataSetReport.First;
    Result:=0;
    Repeat
      Result:=Result+_DataSetReport.FieldByName('TUTAR').AsFloat;
      _DataSetReport.Next;
    Until _DataSetReport.Eof;
  End;
  Procedure Ekle(Brim : String);
  Begin
    _DataSetReport.Filtered:=False;
    _DataSetReport.Filter:='PARABIRIMI = '+Chr(39)+Brim+Chr(39);
    _DataSetReport.Filtered:=True;
    DataSetReport_Toplam.Append;
    DataSetReport_Toplam.FieldByName('_MONEY').AsString:=Brim;
    DataSetReport_Toplam.FieldByName('_TOTAL').AsFloat:=Topla;
    DataSetReport_Toplam.Post;
  End;
Begin
  DataSetReport_Toplam.EmptyDataSet;
  Ekle('TL');
  Ekle('DOLAR');
  Ekle('EURO');
  Ekle('STERLIN');
end;

Begin
   DataSetReport_Toplam.EmptyDataSet;

   If IslemTuru='T' Then
   Begin
     DataSetOpen(_DataSetReport,'SELECT * From TEDAVI WHERE HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39)+
                         ' AND DPT = '+Chr(39)+'DT'+Chr(39)+
                         ' ORDER BY TEDAVINO, TARIH Desc, ROWNO Desc');

     AltIslemToplamHesapla;
     _DataSetReport.Filtered:=False;
   end;


   If IslemTuru='P' Then
   Begin
     DataSetOpen(_DataSetReport,'SELECT * From TEDAVI WHERE HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39)+
                         ' AND DPT = '+Chr(39)+'DP'+Chr(39)+
                         ' AND TEDAVINO = '+IntToStr(PlanNumarasi)+
                         ' ORDER BY TARIH Desc, ROWNO Desc');
     AltIslemToplamHesapla;
     _DataSetReport.Filtered:=False;
   end;

   DataSetReport.EmptyDataSet;

   if _DataSetReport.RecordCount>0 then
   Begin
      _DataSetReport.First;
     Repeat
       DataSetReport.Append;
       DataSetReport.FieldByName('_DATE').AsDateTime:=_DataSetReport.FieldByName('TARIH').AsDateTime;
       DataSetReport.FieldByName('_DOCTOR').AsString:=_DataSetReport.FieldByName('DOKTOR_ID').AsString;

       LookUpDoktor.Filtered:=False;
       LookUpDoktor.Filter:='CARI_ID = '+Chr(39)+_DataSetReport.FieldByName('DOKTOR_ID').AsString+Chr(39);
       LookUpDoktor.Filtered:=True;
       if LookUpDoktor.RecordCount>0 then DataSetReport.FieldByName('_DOCTOR').AsString:='Doktor : '+LookUpDoktor.FieldByName('UNVANI').AsString;

       DataSetReport.FieldByName('_TEETH').AsString:=_DataSetReport.FieldByName('DIS_ID').AsString;
       DataSetReport.FieldByName('_TEETH_AREA').AsString:=_DataSetReport.FieldByName('YAPILANBOLGE').AsString;
       DataSetReport.FieldByName('_OPERATION').AsString:=_DataSetReport.FieldByName('ISLEM').AsString;
       DataSetReport.FieldByName('_TOTAL').AsFloat:=_DataSetReport.FieldByName('TUTAR').AsFloat;
       DataSetReport.FieldByName('_MONEY').AsString:=_DataSetReport.FieldByName('PARABIRIMI').AsString;
       DataSetReport.Post;

      _DataSetReport.Next;
     until _DataSetReport.Eof;
   end;

  DataSetReport.First;


  DataSetReportHasta.EmptyDataSet;

  DataSetReportHasta.Append;
  DataSetReportHasta.FieldByName('_PATIENT_NAME').AsString:=DataSetKartHasta.FieldByName('UNVANI').AsString;
  DataSetReportHasta.Post;

  ReportDataSetDelete(ActivePath);
  XMLDataSetKaydet(FormData.DataSetIsyeri,FormData.ImageLogo.Picture.Graphic, ActivePath,  DataSetKartHasta,2);
  XMLDataSetKaydet(FormData.DataSetIsyeri,FormData.ImageLogo.Picture.Graphic, ActivePath,  DataSetReportHasta,3);
  ResimAlaniEkle(ActivePath, 3,'_F2K_IMAGE',F2K.Picture.Graphic);
  XMLDataSetKaydet(FormData.DataSetIsyeri,FormData.ImageLogo.Picture.Graphic, ActivePath,DataSetReport,4);
  XMLDataSetKaydet(FormData.DataSetIsyeri,FormData.ImageLogo.Picture.Graphic, ActivePath,DataSetReport_Toplam,5);

End;


procedure TLib_Tedavi_Form_Main.F10Execute(Sender: TObject);
begin
  YaziciHazirla;
  If IslemTuru='P' Then DirektYazdir(AppHandle,ReportPath,'_Treatment_Plan.Txt',ActivePath);
  If IslemTuru='T' Then DirektYazdir(AppHandle,ReportPath,'_Treatment.Txt',ActivePath);
  If IslemTuru='D' Then DirektYazdir(AppHandle,ReportPath,'_Diagnoz.Txt',ActivePath);
end;

Function TLib_Tedavi_Form_Main.F2BolgeselKontrol(DisNo : String):Boolean;
Begin
  Result:=False;
  If DataSetAktifIslem.FieldByName('BOLGESEL').AsInteger>0 Then
  Begin
    YuzSayisi:=DataSetAktifIslem.FieldByName('BOLGESEL').AsInteger;
    PanelSecilenIslem.Visible:=False;
    Lib_Tedavi_Form_BolgeSec:=TLib_Tedavi_Form_BolgeSec.Create(Application);
    Try
      Lib_Tedavi_Form_BolgeSec.Bolge:='';
      Lib_Tedavi_Form_BolgeSec.TiklamaSayisi:=YuzSayisi;
      Lib_Tedavi_Form_BolgeSec.DisNo:=StrToInt(DisNo);
      Lib_Tedavi_Form_BolgeSec.Left:=Mouse.CursorPos.X;
      Lib_Tedavi_Form_BolgeSec.Top:=Mouse.CursorPos.Y;
      Lib_Tedavi_Form_BolgeSec.ShowModal;
      if Lib_Tedavi_Form_BolgeSec.KapanisModu='Tamam' then Result := True;
      Bolge:=Lib_Tedavi_Form_BolgeSec.Bolge;
    finally
      Lib_Tedavi_Form_BolgeSec.Free;
      Lib_Tedavi_Form_BolgeSec:=nil;
    end;
    PanelSecilenIslem.Visible:=True;
  end else Result:=True;
End;


procedure TLib_Tedavi_Form_Main.F2Execute(Sender: TObject);
 Var
  _Numara : Integer;
begin
  if PanelNumaralar.Visible=False then Exit;

  TimerHareket.Enabled:=False;
  PanelSecilenIslem.Visible:=False;
  
  if DataSetIslem.RecordCount=0 then
  Begin
    BosNumaraAl;
    if ComboTedaviNoo.Items.Count=1 Then
    Begin
      YeniNumara:=1;
    end;
    TedaviNoAc('insert',YeniNumara);
    Exit;
  end;

  if IslemTuru='T' then _Numara:=TedaviNumarasi;
  if IslemTuru='P' then _Numara:=PlanNumarasi;

  TedaviNoAc('edit',_Numara);
end;


Procedure TLib_Tedavi_Form_Main.SonIslemTarihiniGir;
 Var
  KontrolPeryodu,Sayac : Integer;
  GeciciTarih : TDate;
Begin
  //Son Yapýlan Ýþlem Tarihini Gir---------------------------------------------
  //If IslemTuru='T' Then
  Begin
    DataSetKartHasta.Edit;
    GeciciTarih:=Date;
    DataSetKartHasta.FieldByName('SONISLEMTARIHI').AsString:=DateToStr(GeciciTarih);
    KontrolPeryodu:=0;
    if DataSetKartHasta.FieldByName('KONTROLPERYODU').AsString<>'' then
    Begin
      Try
        KontrolPeryodu:=StrToInt(DataSetKartHasta.FieldByName('KONTROLPERYODU').AsString);
        If KontrolPeryodu>0 Then
        For Sayac:=1 To KontrolPeryodu Do
        Begin
          GeciciTarih:=IncDay(GeciciTarih,DaysInMonth(GeciciTarih));
        End;
        If DataSetKartHasta.FieldByName('KONTROLPERYODU').AsString<>'' Then DataSetKartHasta.FieldByName('SONKONTROLTARIHI').AsString:=DateToStr(GeciciTarih);
      Except
      end;
    end;
    DataSetKartHasta.Post;
    SaveTable_NoCursor(DataSetKartHasta);
  end;
  //----------------------------------------------------------------------------
end;

procedure TLib_Tedavi_Form_Main.SpeedButton1Click(Sender: TObject);
begin
   Zoom[1]:=Zoom[1]+1;
   If Zoom[1]>-8 Then Zoom[1]:=-8;
   CeneGoster(PanelCene,1,Ax[1],Ay[1],0,0,zoom[1],AltAci,UstAci);

end;

procedure TLib_Tedavi_Form_Main.SpeedButton2Click(Sender: TObject);
begin
   Zoom[1]:=Zoom[1]-1;
   If Zoom[1]>-8 Then Zoom[1]:=-8;
   CeneGoster(PanelCene,1,Ax[1],Ay[1],0,0,zoom[1],AltAci,UstAci);

end;

procedure TLib_Tedavi_Form_Main.SpeedButton5Click(Sender: TObject);
begin
   AltAci:=AltAci-2;
   If AltAci<-10 Then AltAci:=-10;
   CeneGoster(PanelCene,1,Ax[1],Ay[1],0,0,zoom[1],AltAci,UstAci);

end;

procedure TLib_Tedavi_Form_Main.SpeedButton6Click(Sender: TObject);
begin
   AltAci:=AltAci+1;
   if AltAci>14 Then AltAci:=14;
   CeneGoster(PanelCene,1,Ax[1],Ay[1],0,0,zoom[1],AltAci,UstAci);

end;

Procedure TLib_Tedavi_Form_Main.DisKlik(DisNo : String; Mode:String);

 Var
  KDV , Toplam ,Tutar, SonTutar, ListeTutar : Real;
  Masraf : Double;
  ListeParaBirimi,DPT : String;
  TNo : Integer;
  KontrolPeryodu : Integer;
  Yil,Ay,Gun : Word;
  GeciciTarih : TDate;
  Sayac : Integer;
  Islem : String;
Begin

  If PanelSecilenIslem.Visible=False Then Exit;

  if not Lib_MacroDB.UserRight_Insert(UserID, Kayit_Yetki_Koduu) then
  Begin
   If PanelSecilenIslem.Visible Then
   Begin
    TimerHareket.Enabled:=False;
    PanelSecilenIslem.Visible:=False;
   end;
   Exit;
  end;

  if DataSetIslem.FieldByName('KORUMA').AsString='True' then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'Kesinleþtirilmiþ ve korumaya alýnmýþ sayfaya yeni iþlem ekleyemessiniz !');
    TimerHareket.Enabled:=False;
    PanelSecilenIslem.Visible:=False;
    Exit;
  end;


  if Trim(LabelDoktor.Caption)='' then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'Ýþlem yapan doktoru seçmediniz !');
    TimerHareket.Enabled:=False;
    PanelSecilenIslem.Visible:=False;
    Exit;
  end;

  If IslemTuru = 'T' Then
  Begin
    if ExistRecord('Select * From TEDAVI WHERE HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39)+
                         ' AND DPT = '+Chr(39)+'DT'+Chr(39)+
                         ' AND ISLEMID = '+Chr(39)+DataSetAktifIslem.FieldByName('ISLEM_ID').AsString+Chr(39)+
                         ' AND DIS_ID like '+Chr(39)+'%'+DisNo+'%'+Chr(39)) then
    Begin
      If not Lib_Macro.MacroMessage(Message_Question,'Ayný iþlem uygulanmýþ !#Devam etmek istiyor musnuz ?') Then
      Begin
        TimerHareket.Enabled:=False;
        PanelSecilenIslem.Visible:=False;
        Exit;
      end;
    end;
  end;

  If IslemTuru = 'P' Then
  Begin
    if ExistRecord('Select * From TEDAVI WHERE HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39)+
                         ' AND DPT = '+Chr(39)+'DP'+Chr(39)+
                         ' AND TEDAVINO = '+IntToStr(PlanNumarasi)+
                         ' AND ISLEMID = '+Chr(39)+DataSetAktifIslem.FieldByName('ISLEM_ID').AsString+Chr(39)+
                         ' AND DIS_ID like '+Chr(39)+'%'+DisNo+'%'+Chr(39)) then
    Begin
      If not Lib_Macro.MacroMessage(Message_Question,'Ayný iþlem uygulanmýþ !#Devam etmek istiyor musnuz ?') Then
      Begin
        TimerHareket.Enabled:=False;
        PanelSecilenIslem.Visible:=False;
        Exit;
      end;
    end;
  end;

  If IslemTuru <> 'D' Then
  Begin
    If IslemTuru = 'T' Then if TedaviNumarasi=0 then Begin BosNumaraAl; TedaviNumarasi:=YeniNumara; End;
    If IslemTuru = 'P' Then if PlanNumarasi=0 then Begin BosNumaraAl; PlanNumarasi:=YeniNumara; End;
    YeniNumara:=0;
  end;

  If IslemTuru = 'T' Then TNo:=TedaviNumarasi;
  If IslemTuru = 'P' Then TNo:=PlanNumarasi;
  If IslemTuru = 'D' Then TNo:=0;

  Bolge:='';
  If not F2BolgeselKontrol(DisNo) Then Exit;

  If DataSetAktifIslem.FieldByName('DIS_SECIMI').AsInteger=2 Then
  Begin
    TimerHareket.Enabled:=False;
    PanelSecilenIslem.Visible:=False;
    Try
      Lib_Tedavi_Form_DisSec:=TLib_Tedavi_Form_DisSec.Create(Application);
      Lib_Tedavi_Form_DisSec.DisNumaralari:=DisNo;
      Lib_Tedavi_Form_DisSec.ShowModal;
      PanelSecilenIslem.Visible:=True;
      TimerHareket.Enabled:=True;
      DisNo:=Lib_Tedavi_Form_DisSec.DisNumaralari;
    finally
      FreeAndNil(Lib_Tedavi_Form_DisSec);
    end;
    If DisNo='Exit' Then Exit;
  End;


  If DataSetAktifIslem.FieldByName('DIS_SECIMI').AsInteger=3 Then
  Begin
    If (StrToInt(DisNo)>=11) And (StrToInt(DisNo)<=28) Then
       DisNo:='11,12,13,14,15,16,17,18,21,22,23,24,25,26,27,28'

    else If (StrToInt(DisNo)>=31) And (StrToInt(DisNo)<=48) Then
       DisNo:='31,32,33,34,35,36,37,38,41,42,43,44,45,46,47,48';
  End;

  If DataSetAktifIslem.FieldByName('DIS_SECIMI').AsInteger=4 Then
  Begin
    If (StrToInt(DisNo)>=51) And (StrToInt(DisNo)<=85) Then
       DisNo:='51,52,53,54,55,61,62,63,64,65,71,72,73,74,75,81,82,83,84,85';

    If (StrToInt(DisNo)>=11) And (StrToInt(DisNo)<=48) Then
       DisNo:='11,12,13,14,15,16,17,18,21,22,23,24,25,26,27,28,31,32,33,34,35,36,37,38,41,42,43,44,45,46,47,48';
  end;

  If DataSetAktifIslem.FieldByName('DIS_SECIMI').AsInteger=0 Then
  Begin
    DisNo:='';
  end;

  If PanelSecilenIslem.Visible Then
  Begin
    DataSetOpen(DataSetYeni,'Select * From TEDAVI WHERE ROWNO = '+Chr(39)+'0'+Chr(39));
    DataSetYeni.Insert;
    AktifRowNo:=NewRowNo;
    DataSetYeni.FieldByName('ROWNO').AsString:=AktifRowNo;
    DataSetYeni.FieldByName('SUBE_ID').AsString:=AktifSube_ID;
    DataSetYeni.FieldByName('TEDAVINO').AsString:=IntToStr(TNo);
    If IslemTuru = 'T' Then DataSetYeni.FieldByName('TEDAVIADI').AsString:=Trim(TedaviAdi);
    If IslemTuru = 'P' Then DataSetYeni.FieldByName('TEDAVIADI').AsString:=Trim(PlanAdii);
    DataSetYeni.FieldByName('HASTA_ID').AsString:=AktifHastaID;
    DataSetYeni.FieldByName('DOKTOR_ID').AsString:=AktifDoktorID;
    DataSetYeni.FieldByName('TARIH').AsString:=DateToStr(Date);
    DataSetYeni.FieldByName('PLAN_TARIHI').AsString:=DateToStr(Date);
    //If Dogrudan_Islenen_Tedavilerin_Plan_Tarihi_Bos_Olsun Then DataSetYeni.FieldByName('PLAN_TARIHI').AsString:='';

    If IslemTuru = 'T' Then
    Begin
      If Dogrudan_Islenen_Tedavilerin_Yapilma_Tarihi_Bos_Olsun Then DataSetYeni.FieldByName('TARIH').AsString:='';
    end;

    DataSetYeni.FieldByName('DURUM').AsString:='True';
    If Dogrudan_Islenen_Yapilmadi_Olsun Then DataSetYeni.FieldByName('DURUM').AsString:='False';
    DataSetYeni.FieldByName('SAAT').AsString:=TimeToStr(Time);
    DataSetYeni.FieldByName('SUTDAIMI').AsString:='0';
    DataSetYeni.FieldByName('ISLEM').AsString:=SecilenAktifIslem.Caption;
    DataSetYeni.FieldByName('ISLEMID').AsString:=DataSetAktifIslem.FieldByName('ISLEM_ID').AsString;

    DataSetYeni.FieldByName('SURE').AsString:=DataSetAktifIslem.FieldByName('TAHMINI_ISLEM_SURESI').AsString;
    if Trim(DataSetAktifIslem.FieldByName('TAHMINI_ISLEM_SURESI').AsString)='' then DataSetYeni.FieldByName('SURE').AsInteger:=20;

    DataSetYeni.FieldByName('DIS_DURUMU').AsString:=DataSetAktifIslem.FieldByName('TAHMINI_DIS_DURUMU').AsString;
    if Trim(DataSetAktifIslem.FieldByName('TAHMINI_DIS_DURUMU').AsString)='' then DataSetYeni.FieldByName('DIS_DURUMU').AsString:='9';

    If IslemTuru = 'T' Then Islem:='DT';
    If IslemTuru = 'P' Then Islem:='DP';
    If IslemTuru = 'D' Then Islem:='D';
    DataSetYeni.FieldByName('DPT').AsString:=Islem;
    DataSetYeni.FieldByName('MODELADI').AsString:=DatasetAktifIslem.FieldByName('MODELADI').AsString;
    If DatasetAktifIslem.FieldByName('MODELADI').AsString='CAMIONOMER' Then Bolge:='MODBL';
    DataSetYeni.FieldByName('DIS_ID').AsString:=DisNo;
    DataSetYeni.FieldByName('YAPILANBOLGE').AsString:=Bolge;
    DataSetYeni.FieldByName('F2STYLE').AsString:=DatasetAktifIslem.FieldByName('BOLGESEL').AsString;

    ListeTutar :=DataSetAktifIslem.FieldByName(TARIFETUTAR).AsFloat;
    KDV := DataSetAktifIslem.FieldByName(TARIFEKDV).AsFloat;
    ListeParaBirimi :=DataSetAktifIslem.FieldByName(TARIFEPARABIRIMI).AsString;
    Masraf:=DataSetAktifIslem.FieldByName(TARIFETUTAR+'_MASRAF').AsFloat;

    if DoktorTarifeTipi.FieldByName('TARIFE_TIPI').AsString='02' then
    Begin
      DoktorTarifesi.Filtered:=False;
      DoktorTarifesi.Filter:='ISLEM_ID = '+Chr(39)+DataSetAktifIslem.FieldByName('ISLEM_ID').AsString+Chr(39);
      DoktorTarifesi.Filtered:=True;
      If DoktorTarifesi.RecordCount>0 Then
      Begin
        If DoktorTarifesi.FieldByName('TUTAR').AsFloat>0 Then
        Begin
          ListeTutar :=DoktorTarifesi.FieldByName('TUTAR').AsFloat;
          ListeParaBirimi := DoktorTarifesi.FieldByName('PARABIRIMI').AsString;
        end;
        If DoktorTarifesi.FieldByName('MASRAF').AsFloat>0 Then Masraf:=DoktorTarifesi.FieldByName('MASRAF').AsFloat;
        If DoktorTarifesi.FieldByName('KDV').AsFloat>0 Then KDV := DoktorTarifesi.FieldByName('KDV').AsFloat;
      end;
    end;

    DataSetYeni.FieldByName('LISTETUTAR').AsFloat:=ListeTutar;
    DataSetYeni.FieldByName('LISTEPARABIRIMI').AsString:=ListeParaBirimi;
    DataSetYeni.FieldByName('KDV').AsFloat:=KDV;
    //Tutar := ParaCevir(ListeParaBirimi,ListeTutar-(ListeTutar*StrToInt(INDIRIMORANI)/100));
    Tutar := ListeTutar-(ListeTutar*StrToInt(INDIRIMORANI)/100);
    DataSetYeni.FieldByName('TUTAR').AsFloat:=Tutar;

    DataSetYeni.FieldByName('MASRAF').AsFloat:=Masraf;


    DataSetYeni.FieldByName('PIRIM_YUZDESI').AsInteger:=DoktorPirimi;
    DataSetYeni.FieldByName('DOKTOR_PRIM_TIPI').AsString:=DoktorPirimTipii;

    If DoktorPirimTipii = '02' Then
    Begin
       DataSetYeni.FieldByName('PIRIM_YUZDESI').AsInteger:=0;
       DataSetPirim.Filtered:=False;
       DataSetPirim.Filter:='ISLEM_ID = '+Chr(39)+DataSetAktifIslem.FieldByName('ISLEM_ID').AsString+Chr(39);
       DataSetPirim.Filtered:=True;
       if DataSetPirim.RecordCount>0 then
       Begin
         DataSetYeni.FieldByName('PIRIM_YUZDESI').AsInteger:=DataSetPirim.FieldByName('PRIM_YUZDESI').AsInteger;
       end;
    end;

    If DoktorPirimTipii = '03' Then
    Begin
       DataSetYeni.FieldByName('PIRIM').AsInteger:=0;
       DataSetPirim.Filtered:=False;
       DataSetPirim.Filter:='ISLEM_ID = '+Chr(39)+DataSetAktifIslem.FieldByName('ISLEM_ID').AsString+Chr(39);
       DataSetPirim.Filtered:=True;
       if DataSetPirim.RecordCount>0 then
       Begin
         DataSetYeni.FieldByName('PIRIM').AsFloat:=DataSetPirim.FieldByName('PRIM_TUTARI').AsFloat;
       end;
    end;

    DataSetYeni.FieldByName('PARABIRIMI').AsString:=ListeParaBirimi;
    DataSetYeni.FieldByName('INDIRIMORANI').AsString:=INDIRIMORANI;
    DataSetYeni.FieldByName('SILINDI').AsString:='False';
    DataSetYeni.FieldByName('KAYITTARIHI').AsString:=DATETOSTR(DATE);
    DataSetYeni.FieldByName('KAYDEDEN').AsString:=UserName;
    DataSetYeni.Post;
    //Kaydet----------------------------------------------------------------------------
    SaveTable(DatasetYeni);
    SonIslemTarihiniGir;
    TimerHareket.Enabled:=False;
    PanelSecilenIslem.Visible:=False;
    if Mode='2' then
    Begin
      TimerHareket.Enabled:=True;
      PanelSecilenIslem.Visible:=True;
    end;

    IslemleriAc;
    //----------------------------------------------------------------------------------
  End;

End;


Procedure TLib_Tedavi_Form_Main.IslemTablariniKapat;
Begin
   If ButtonDiagnozListesi.MacroButtonStyle=Macro_BsTabOn Then
   Begin
     ButtonDiagnozListesi.MacroButtonStyle:=Macro_BsToolMenu;
     ButtonDiagnozListesi.Refresh;
   End;

   If OBitBtn2.MacroButtonStyle=Macro_BsTabOn Then
   Begin
     OBitBtn2.MacroButtonStyle:=Macro_BsToolMenu;
     OBitBtn2.Refresh;
   End;

   If ButtonTedaviEndodonti.MacroButtonStyle=Macro_BsTabOn Then
   Begin
     ButtonTedaviEndodonti.MacroButtonStyle:=Macro_BsToolMenu;
     ButtonTedaviEndodonti.Refresh;
   End;

   If ButtonCerrahiListesi.MacroButtonStyle=Macro_BsTabOn Then
   Begin
     ButtonCerrahiListesi.MacroButtonStyle:=Macro_BsToolMenu;
     ButtonCerrahiListesi.Refresh;
   End;

   If OBitBtn5.MacroButtonStyle=Macro_BsTabOn Then
   Begin
     OBitBtn5.MacroButtonStyle:=Macro_BsToolMenu;
     OBitBtn5.Refresh;
   End;

   If OBitBtn6.MacroButtonStyle=Macro_BsTabOn Then
   Begin
     OBitBtn6.MacroButtonStyle:=Macro_BsToolMenu;
     OBitBtn6.Refresh;
   End;

   If OBitBtn7.MacroButtonStyle=Macro_BsTabOn Then
   Begin
     OBitBtn7.MacroButtonStyle:=Macro_BsToolMenu;
     OBitBtn7.Refresh;
   End;

   If OBitBtn8.MacroButtonStyle=Macro_BsTabOn Then
   Begin
     OBitBtn8.MacroButtonStyle:=Macro_BsToolMenu;
     OBitBtn8.Refresh;
   End;
End;

procedure TLib_Tedavi_Form_Main.OBitBtn10Click(Sender: TObject);
begin
  Lib_Tedavi_Form_Hakkinda:=TLib_Tedavi_Form_Hakkinda.Create(Application);
  Try
    Lib_Tedavi_Form_Hakkinda.ShowModal;
  finally
    Lib_Tedavi_Form_Hakkinda.Free;
    Lib_Tedavi_Form_Hakkinda:=nil;
  end;

end;

procedure TLib_Tedavi_Form_Main.ButtonTumunuSilClick(Sender: TObject);
begin
  if IslemTuru='D' then Exit;

  If not Lib_Macro.MacroMessage(Message_Question,'Grubun tümünü silmek istediðinizden emin misiniz ?') Then Exit;

  TimerHareket.Enabled:=False;
  PanelSecilenIslem.Visible:=False;

  if DataSetIslem.FieldByName('KORUMA').AsString='True' then
  Begin
     If Lib_Macro.MacroMessage(Message_Attention,'Kayit korumalý sayfada !#Öncelikle korumayý kaldýrmalýsýnýz...') Then
     Begin
       Exit;
     end;
  end;

  if not Lib_MacroDB.UserRight_Delete(UserID,Kayit_Yetki_Koduu) then Exit;


  if IslemTuru='T' then
  Begin
    SendSQL('DELETE FROM TEDAVI WHERE HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39)+
                         ' AND DPT = '+Chr(39)+'DT'+Chr(39)+
                         ' AND TEDAVINO = '+IntToStr(TedaviNumarasi));
  end;

  if IslemTuru='P' then
  Begin
    SendSQL('DELETE FROM TEDAVI WHERE HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39)+
                         ' AND DPT = '+Chr(39)+'DP'+Chr(39)+
                         ' AND TEDAVINO = '+IntToStr(PlanNumarasi));
  end;


  DataSetIslem.EmptyDataSet;

  if DataSetIslem.RecordCount=0 then 
  Begin
    if IslemTuru='T' then TedaviAdi:='';
    if IslemTuru='P' then PlanAdii:='';
  end;

  IslemVeriAc;

end;

procedure TLib_Tedavi_Form_Main.OBitBtn13Click(Sender: TObject);
begin
  Lib_Tedavi_Form_3DAyar:=TLib_Tedavi_Form_3DAyar.Create(Application);
  Try
    Lib_Tedavi_Form_3DAyar.ShowModal;
  finally
    Lib_Tedavi_Form_3DAyar.Free;
    Lib_Tedavi_Form_3DAyar:=nil;
  end;
  TumModelleriBas;

end;

Procedure TLib_Tedavi_Form_Main.DisNotuFormuAc(DisNo:String);
Begin
    Lib_Tedavi_Form_DisNotlari:=TLib_Tedavi_Form_DisNotlari.Create(Application);
    Try
      Lib_Tedavi_Form_DisNotlari.LabelDisNo.Caption:=DisNo;
      Lib_Tedavi_Form_DisNotlari.ShowModal;
      DisNotlariAc;
    finally
      Lib_Tedavi_Form_DisNotlari.Free;
      Lib_Tedavi_Form_DisNotlari:=nil;
    end;
end;

Procedure TLib_Tedavi_Form_Main.TutarlariGizle;
 Var
  Sayac : Integer;
Begin
  for Sayac:=0 to GridTedavi.FieldCount-1 do
  Begin
    If GridTedavi.Columns[Sayac].FieldName='TUTAR' Then GridTedavi.Columns[Sayac].Visible:=False;
    If GridTedavi.Columns[Sayac].FieldName='MASRAF' Then GridTedavi.Columns[Sayac].Visible:=False;
    If GridTedavi.Columns[Sayac].FieldName='PARABIRIMI' Then GridTedavi.Columns[Sayac].Visible:=False;
    GridTedavi.GridWidthAyarla;
  end;

  for Sayac:=0 to GridPlan.FieldCount-1 do
  Begin
    If GridPlan.Columns[Sayac].FieldName='TUTAR' Then GridPlan.Columns[Sayac].Visible:=False;
    If GridPlan.Columns[Sayac].FieldName='MASRAF' Then GridPlan.Columns[Sayac].Visible:=False;
    If GridPlan.Columns[Sayac].FieldName='PARABIRIMI' Then GridPlan.Columns[Sayac].Visible:=False;
    GridPlan.GridWidthAyarla;
  end;

end;

Procedure TLib_Tedavi_Form_Main.TutarlariGoster;
 Var
  Sayac : Integer;
Begin
  for Sayac:=0 to GridTedavi.FieldCount-1 do
  Begin
    If GridTedavi.Columns[Sayac].FieldName='TUTAR' Then GridTedavi.Columns[Sayac].Visible:=True;
    If GridTedavi.Columns[Sayac].FieldName='MASRAF' Then GridTedavi.Columns[Sayac].Visible:=True;
    If GridTedavi.Columns[Sayac].FieldName='PARABIRIMI' Then GridTedavi.Columns[Sayac].Visible:=True;
    GridTedavi.GridWidthAyarla;
  end;

  for Sayac:=0 to GridPlan.FieldCount-1 do
  Begin
    If GridPlan.Columns[Sayac].FieldName='TUTAR' Then GridPlan.Columns[Sayac].Visible:=True;
    If GridPlan.Columns[Sayac].FieldName='MASRAF' Then GridPlan.Columns[Sayac].Visible:=True;
    If GridPlan.Columns[Sayac].FieldName='PARABIRIMI' Then GridPlan.Columns[Sayac].Visible:=True;
    GridPlan.GridWidthAyarla;
  end;
end;


Procedure TLib_Tedavi_Form_Main.KayitGir;
Begin
    DataSetDiagnoCad.Edit;
    DatasetDiagnoCad.FieldByName('HASTA_ID').AsString:=AktifHastaID;
    DatasetDiagnoCad.FieldByName('DISNO').AsString:=IntToStr(SecilenDis);
    DatasetDiagnoCad.FieldByName('SILINDI').AsString:='False';
    DataSetDiagnoCad.Post;
End;

procedure TLib_Tedavi_Form_Main.OBitBtn16Click(Sender: TObject);
begin
    KayitGir;
    SaveTable(DatasetDiagnoCad);
    DiagnoCadOlustur;
    CeneGoster(PanelCene,1,Ax[1],Ay[1],0,0,zoom[1],AltAci,UstAci);
end;

procedure TLib_Tedavi_Form_Main.OBitBtn1Click(Sender: TObject);
begin
  ShowGoruntuler;
end;

procedure TLib_Tedavi_Form_Main.ButtonGizleClick(Sender: TObject);
begin
  if not Lib_MacroDB.UserRight(UserID,YetkiKodTedaviFiyatSakla) then Exit;

  Lib_Tedavi_Form_TedaviAyar:=TLib_Tedavi_Form_TedaviAyar.Create(Application);
  Try
    Lib_Tedavi_Form_TedaviAyar._Mod:='G';
    Lib_Tedavi_Form_TedaviAyar.ShowModal;
    TutarlariGoster;
    If Lib_Tedavi_Form_TedaviAyar.TedaviTutarlariGizle Then
    Begin
     TutarlariGizle;
    end;
  finally
    Lib_Tedavi_Form_TedaviAyar.Free;
    Lib_Tedavi_Form_TedaviAyar:=nil;
  end;
end;

procedure TLib_Tedavi_Form_Main.OBitBtn2Click(Sender: TObject);
begin
   IslemTablariniKapat;
   OBitBtn2.MacroButtonStyle:=Macro_BsTabOn;
   OBitBtn2.Refresh;
   ButunGruplariKapat;
   GurupAc(1,1);
end;

procedure TLib_Tedavi_Form_Main.ButtonAnemnezClick(Sender: TObject);
begin
  ShowAnemnez;
end;

procedure TLib_Tedavi_Form_Main.ButtonTedaviEndodontiClick(Sender: TObject);
begin
   IslemTablariniKapat;
   ButtonTedaviEndodonti.MacroButtonStyle:=Macro_BsTabOn;
   ButtonTedaviEndodonti.Refresh;
   ButunGruplariKapat;
   GurupAc(2,2);
end;

procedure TLib_Tedavi_Form_Main.OBitBtn45Click(Sender: TObject);
begin
Konumlandir('BUYUKX',0.05);

end;

procedure TLib_Tedavi_Form_Main.OBitBtn47Click(Sender: TObject);
begin
Konumlandir('BUYUKX',-0.05);

end;

procedure TLib_Tedavi_Form_Main.OBitBtn48Click(Sender: TObject);
begin
Konumlandir('BUYUKY',-0.05);

end;

procedure TLib_Tedavi_Form_Main.OBitBtn49Click(Sender: TObject);
begin
Konumlandir('KONUMX',0.2);

end;

Procedure TLib_Tedavi_Form_Main.Konumlandir(Durum:String;Artis:Double);
Begin

KayitGir;
DataSetDiagnoCad.Edit;

If not (DataSetDiagnoCad.FieldByName(DURUM).AsString='') Then
Begin
     DataSetDiagnoCad.FieldByName(DURUM).AsFloat:=
                DataSetDiagnoCad.FieldByName(DURUM).AsFloat+Artis;
End else DataSetDiagnoCad.FieldByName(DURUM).AsFloat:=0;

DataSetDiagnoCad.Post;


If Durum='KONUMX' Then KisiDisKonumX[SecilenDis]:=DataSetDiagnoCad.FieldByName(DURUM).AsFloat;
If Durum='KONUMY' Then KisiDisKonumY[SecilenDis]:=DataSetDiagnoCad.FieldByName(DURUM).AsFloat;
If Durum='KONUMZ' Then KisiDisKonumZ[SecilenDis]:=DataSetDiagnoCad.FieldByName(DURUM).AsFloat;

If Durum='ACIX' Then KisiDisDonX[SecilenDis]:=DataSetDiagnoCad.FieldByName(DURUM).AsFloat;
If Durum='ACIY' Then KisiDisDonY[SecilenDis]:=DataSetDiagnoCad.FieldByName(DURUM).AsFloat;
If Durum='ACIZ' Then KisiDisDonZ[SecilenDis]:=DataSetDiagnoCad.FieldByName(DURUM).AsFloat;

If Durum='BUYUKX' Then KisiDisBoyutX[SecilenDis]:=DataSetDiagnoCad.FieldByName(DURUM).AsFloat+1;
If Durum='BUYUKY' Then KisiDisBoyutY[SecilenDis]:=DataSetDiagnoCad.FieldByName(DURUM).AsFloat+1;
If Durum='BUYUKZ' Then KisiDisBoyutZ[SecilenDis]:=DataSetDiagnoCad.FieldByName(DURUM).AsFloat+1;

//Ceneyi Goster
CeneGoster(PanelCene,1,Ax[1],Ay[1],0,0,zoom[1],AltAci,UstAci);

End;

procedure TLib_Tedavi_Form_Main.OBitBtn50Click(Sender: TObject);
begin
Konumlandir('KONUMX',-0.2);

end;

procedure TLib_Tedavi_Form_Main.OBitBtn53Click(Sender: TObject);
begin
  Konumlandir('ACIX',-4);

end;

procedure TLib_Tedavi_Form_Main.OBitBtn54Click(Sender: TObject);
begin
Konumlandir('ACIX',4);

end;

procedure TLib_Tedavi_Form_Main.OBitBtn56Click(Sender: TObject);
begin
Konumlandir('ACIY',4);

end;

procedure TLib_Tedavi_Form_Main.OBitBtn57Click(Sender: TObject);
begin
Konumlandir('ACIY',-4);

end;

procedure TLib_Tedavi_Form_Main.OBitBtn58Click(Sender: TObject);
begin
Konumlandir('ACIZ',-4);

end;

procedure TLib_Tedavi_Form_Main.OBitBtn59Click(Sender: TObject);
begin
Konumlandir('ACIZ',4);

end;

procedure TLib_Tedavi_Form_Main.OBitBtn5Click(Sender: TObject);
begin
   IslemTablariniKapat;
   OBitBtn5.MacroButtonStyle:=Macro_BsTabOn;
   OBitBtn5.Refresh;
   ButunGruplariKapat;
   GurupAc(4,4);
end;

procedure TLib_Tedavi_Form_Main.OBitBtn60Click(Sender: TObject);
begin
Konumlandir('BUYUKY',0.05);

end;

procedure TLib_Tedavi_Form_Main.OBitBtn61Click(Sender: TObject);
begin
Konumlandir('BUYUKZ',0.05);

end;

procedure TLib_Tedavi_Form_Main.OBitBtn62Click(Sender: TObject);
begin
Konumlandir('BUYUKZ',-0.05);

end;

procedure TLib_Tedavi_Form_Main.OBitBtn63Click(Sender: TObject);
begin
Konumlandir('KONUMY',-0.2);

end;

procedure TLib_Tedavi_Form_Main.OBitBtn64Click(Sender: TObject);
begin
Konumlandir('KONUMY',0.2);

end;

procedure TLib_Tedavi_Form_Main.OBitBtn65Click(Sender: TObject);
begin
Konumlandir('KONUMZ',-0.2);

end;

procedure TLib_Tedavi_Form_Main.OBitBtn66Click(Sender: TObject);
begin
Konumlandir('KONUMZ',-0.2);

end;

procedure TLib_Tedavi_Form_Main.OBitBtn6Click(Sender: TObject);
begin
   IslemTablariniKapat;
   OBitBtn6.MacroButtonStyle:=Macro_BsTabOn;
   OBitBtn6.Refresh;
   ButunGruplariKapat;
   GurupAc(5,6);
end;

procedure TLib_Tedavi_Form_Main.OBitBtn7Click(Sender: TObject);
begin
   IslemTablariniKapat;
   OBitBtn7.MacroButtonStyle:=Macro_BsTabOn;
   OBitBtn7.Refresh;
   ButunGruplariKapat;
   GurupAc(6,7);
end;

procedure TLib_Tedavi_Form_Main.OBitBtn8Click(Sender: TObject);
begin
   IslemTablariniKapat;
   OBitBtn8.MacroButtonStyle:=Macro_BsTabOn;
   OBitBtn8.Refresh;
   ButunGruplariKapat;
   GurupAc(7,3);
end;

procedure TLib_Tedavi_Form_Main.OPanel34Click(Sender: TObject);
begin
TumModelleriBas;
end;

Procedure TLib_Tedavi_Form_Main.ButunGruplariKapat;
Var
  Boyut : Integer;
Begin
  Boyut := 27;
  PanelGurup1.Height:=Boyut;
  PanelGurup2.Height:=Boyut;
  PanelGurup3.Height:=Boyut;
  PanelGurup4.Height:=Boyut;
  PanelGurup5.Height:=Boyut;
  PanelGurup6.Height:=Boyut;
  PanelGurup7.Height:=Boyut;
  PanelGurup0.Height:=Boyut;
End;

Procedure TLib_Tedavi_Form_Main.GurupAc(No : Integer; IslemGurubu : Integer);
Var
  Boyut : Integer;
Begin
  DataSetIslemListesi.Filter:='ISLEMGURUBU = '+Chr(39)+IntTostr(IslemGurubu)+Chr(39);
  DataSetIslemListesi.Filtered:=True;

  Boyut:=PanelIslem.Height-161;
  If IslemTuru='D' Then Boyut:=PanelIslem.Height-188;

  If No = 0 Then
  Begin
   PanelGridIslem.Parent:=PanelGurup00;
   PanelGurup0.Height:=Boyut;
  End;

  If No = 1 Then
  Begin
   PanelGridIslem.Parent:=PanelGurup11;
   PanelGurup1.Height:=Boyut;
  End;

  If No = 2 Then
  Begin
   PanelGridIslem.Parent:=PanelGurup22;
   PanelGurup2.Height:=Boyut;
  End;

  If No = 3 Then
  Begin
   PanelGridIslem.Parent:=PanelGurup33;
   PanelGurup3.Height:=Boyut;
  End;

  If No = 4 Then
  Begin
   PanelGridIslem.Parent:=PanelGurup44;
   PanelGurup4.Height:=Boyut;
  End;

  If No = 5 Then
  Begin
   PanelGridIslem.Parent:=PanelGurup55;
   PanelGurup5.Height:=Boyut;
  End;

  If No = 6 Then
  Begin
   PanelGridIslem.Parent:=PanelGurup66;
   PanelGurup6.Height:=Boyut;
  End;

  If No = 7 Then
  Begin
   PanelGridIslem.Parent:=PanelGurup77;
   PanelGurup7.Height:=Boyut;
  End;

End;


procedure TLib_Tedavi_Form_Main.DiagnozClick(Sender: TObject);
begin
  IslemTuru:='D';
  IslemVeriAc;
end;

procedure TLib_Tedavi_Form_Main.TedaviClick(Sender: TObject);
begin
  IslemTuru:='T';
  IslemVeriAc;
end;



procedure TLib_Tedavi_Form_Main.F4Execute(Sender: TObject);
begin
  If DataSetIslem.RecordCount=0 Then Exit;

  TimerHareket.Enabled:=False;
  PanelSecilenIslem.Visible:=False;

  AktifRowNo:=DataSetIslem.FieldByName('ROWNO').AsString;
  If TedaviDetayGoster(AktifRowNo) Then
  Begin
    IslemVeriAc;
  end;
end;

procedure TLib_Tedavi_Form_Main.F5Execute(Sender: TObject);
 Var
  Tamam : Boolean;
  Sayac:Integer;
  _SQLMod : String;
begin
exit;

  if not ButtonHesapOzetii.Visible then Exit;

  if not Lib_MacroDB.UserRight(UserID, YetkiKodTedaviHesapOzeti) then Exit;

  If Copy(Macro_Xml,1,9)='SaglikNet' Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'SAÐLIK NET Paketinde bulunmamaktadýr');
    Exit;
  end;

  if not ButtonHesapOzetii.Enabled then Exit;

  TimerHareket.Enabled:=False;
  PanelSecilenIslem.Visible:=False;

  Tamam := False;

  AktifRowno:=DataSetIslem.FieldByName('ROWNO').AsString;

  Lib_Tedavi_Form_PlanHesap:=TLib_Tedavi_Form_PlanHesap.Create(Application);
  Try

    Lib_Tedavi_Form_PlanHesap.EditTutar.Text:='';

    for Sayac:=0 To Lib_Tedavi_Form_PlanHesap.ParaBirimi.Items.Count-1 do
    Begin
      if Lib_Tedavi_Form_PlanHesap.ParaBirimi.Items[Sayac]=ActiveMoney then Lib_Tedavi_Form_PlanHesap.ParaBirimi.ItemIndex:=Sayac;
    end;

    If IslemTuru='P' Then
    Begin
      Lib_Tedavi_Form_PlanHesap.AcilisModu:='P';
      Lib_Tedavi_Form_PlanHesap.LabelBaslik.Caption:='Plan No : ';
      Lib_Tedavi_Form_PlanHesap.LabelNo.Caption:=IntToStr(PlanNumarasi);
      Lib_Tedavi_Form_PlanHesap._TedaviNo:=PlanNumarasi;
      Lib_Tedavi_Form_PlanHesap.LabelIndirim.Caption:=INDIRIMORANI;
      Lib_Tedavi_Form_PlanHesap.HastaIndirimOrani :=StrToInt(INDIRIMORANI);

      DataSetOpen(Lib_Tedavi_Form_PlanHesap.DataSetTedavi,'SELECT *, (Select "True") as CHECKBOX From TEDAVI'
                              +' WHERE HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39)
                              +' AND TEDAVINO = '+IntToStr(PlanNumarasi)
                              +' AND DPT = '+Chr(39)+'DP'+Chr(39)
                              +' ORDER BY TARIH Desc, ROWNO Desc');
      Lib_Tedavi_Form_PlanHesap.ShowModal;
      If Lib_Tedavi_Form_PlanHesap.KapanisModu='Tamam' Then Tamam:=True;
    End;
    If IslemTuru='T' Then
    Begin
      Lib_Tedavi_Form_PlanHesap.AcilisModu:='T';
      Lib_Tedavi_Form_PlanHesap.LabelBaslik.Caption:='Tedavi No : ';
      Lib_Tedavi_Form_PlanHesap.LabelNo.Caption:=IntToStr(TedaviNumarasi);
      Lib_Tedavi_Form_PlanHesap._TedaviNo:=TedaviNumarasi;
      Lib_Tedavi_Form_PlanHesap.LabelIndirim.Caption:=INDIRIMORANI;
      Lib_Tedavi_Form_PlanHesap.HastaIndirimOrani :=StrToInt(INDIRIMORANI);

      _SQLMod:='';
      if _Lib.ModOku='2' then _SQLMod:=' AND FATURALIMI = '+Chr(39)+'E'+Chr(39);

      DataSetOpen(Lib_Tedavi_Form_PlanHesap.DataSetTedavi,'SELECT *, (Select "True") as CHECKBOX From TEDAVI'
                              +' WHERE HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39)
                              +' AND TEDAVINO = '+IntToStr(TedaviNumarasi)
                              +' AND DPT = '+Chr(39)+'DT'+Chr(39)
                              +_SQLMod
                              +' ORDER BY TARIH Desc, ROWNO Desc');
      Lib_Tedavi_Form_PlanHesap.ShowModal;
      If Lib_Tedavi_Form_PlanHesap.KapanisModu='Tamam' Then Tamam:=True;
    End;
  finally
    Lib_Tedavi_Form_PlanHesap.Free;
    Lib_Tedavi_Form_PlanHesap:=nil;
  end;


   if Tamam then
   Begin
     IslemVeriAc;
   end;




end;

procedure TLib_Tedavi_Form_Main.F8Execute(Sender: TObject);
  Var Tamam : Boolean;
    AktarilanTedaviNumarasi : String;
    Statu : Integer;
begin
  Tamam:=False;
  If ButtonAktar.Enabled Then
  Begin
   if not Lib_MacroDB.UserRight(UserID,YetkiKodPlanAktar) then Exit;

   TimerHareket.Enabled:=False;
   PanelSecilenIslem.Visible:=False;

   Lib_Tedavi_Form_TedaviyeAktar:=TLib_Tedavi_Form_TedaviyeAktar.Create(Application);
   Try
     Lib_Tedavi_Form_TedaviyeAktar.DataSetPlan.Data:=DataSetIslem.Data;
     Lib_Tedavi_Form_TedaviyeAktar.DataSetPlan.CommandText:=DataSetIslem.CommandText;

     Lib_Tedavi_Form_TedaviyeAktar.Plandan_Islenen_Yapilmadi_Olsun:=Plandan_Islenen_Yapilmadi_Olsunn;
     Lib_Tedavi_Form_TedaviyeAktar.Dogrudan_Islenen_Yapilmadi_Olsun:=Dogrudan_Islenen_Yapilmadi_Olsun;
     Lib_Tedavi_Form_TedaviyeAktar.Dogrudan_Islenen_Tedavilerin_Yapilma_Tarihi_Bos_Olsun:=Dogrudan_Islenen_Tedavilerin_Yapilma_Tarihi_Bos_Olsun;

     Lib_Tedavi_Form_TedaviyeAktar.ShowModal;

     AktarilanTedaviNumarasi:= Lib_Tedavi_Form_TedaviyeAktar.AktarilanNo;
     Statu:=Lib_Tedavi_Form_TedaviyeAktar._Statu;
     If Lib_Tedavi_Form_TedaviyeAktar.KapanisModu='Tamam' Then Tamam:=True;
   finally
     Lib_Tedavi_Form_TedaviyeAktar.Free;
     Lib_Tedavi_Form_TedaviyeAktar:=nil;
   end;

   if Tamam then
   Begin
     If Statu=0 Then
     Begin
       IslemTuru:='T';
       TedaviNumarasi:=StrToInt(AktarilanTedaviNumarasi);
       SonIslemTarihiniGir;
     end;
     If Statu=1 Then
     Begin
       IslemTuru:='P';
       PlanNumarasi:=StrToInt(AktarilanTedaviNumarasi);
     end;

     IslemVeriAc;
   end;

  End;


end;

procedure TLib_Tedavi_Form_Main.F9Execute(Sender: TObject);
begin
  TimerHareket.Enabled:=False;
  PanelSecilenIslem.Visible:=False;

  if DataSetIslem.FieldByName('KORUMA').AsString='True' then
  Begin
     If Lib_Macro.MacroMessage(Message_Attention,'Kayit korumalý sayfada !#Öncelikle korumayý kaldýrmalýsýnýz...') Then
     Begin
       Exit;
     end;
  end;

  if not Lib_MacroDB.UserRight_Delete(UserID,Kayit_Yetki_Koduu) then Exit;

  DeleteTable(DataSetIslem);

  if DataSetIslem.RecordCount=0 then 
  Begin
    if IslemTuru='T' then TedaviAdi:='';
    if IslemTuru='P' then PlanAdii:='';
  end;

  IslemVeriAc;
end;

procedure TLib_Tedavi_Form_Main.PanelCeneMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
    DragStart := Point(X, Y);
    Donuyor:=True;

end;

procedure TLib_Tedavi_Form_Main.PanelCeneMouseMove(Sender: TObject; Shift: TShiftState; X,
  Y: Integer);
begin
  if Donuyor Then
  begin
    AX[1] := AX[1] + Y - DragStart.Y;
    AY[1] := AY[1] + X - DragStart.X;
    DragStart := Point(X, Y);
    CeneGoster(PanelCene,1,Ax[1],Ay[1],0,0,zoom[1],AltAci,UstAci);
  end;

end;

procedure TLib_Tedavi_Form_Main.PanelCeneMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
    Donuyor:=False;

end;

procedure TLib_Tedavi_Form_Main.PanelCeneResize(Sender: TObject);
begin
  CeneGoster(PanelCene,1,Ax[1],Ay[1],0,0,zoom[1],AltAci,UstAci);
end;

procedure TLib_Tedavi_Form_Main.PanelPanoMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  If PanelSecilenIslem.Visible=False Then
  Begin
      DragStart := Point(X, Y);
      Donuyor:=True;
  End;

  if AktifIslemTuru='Not' then
  Begin
    TimerHareket.Enabled:=False;
    PanelSecilenIslem.Visible:=False;
    DisNotuFormuAc(TiklananDisNumarasi);
    AktifIslemTuru:='none';
    Exit;
  end;

  if Button=mbRight then DisKlik(TiklananDisNumarasi,'2') else DisKlik(TiklananDisNumarasi,'1');

end;

procedure TLib_Tedavi_Form_Main.PanelPanoMouseMove(Sender: TObject; Shift: TShiftState; X,
  Y: Integer);
begin
  Begin
    if Donuyor Then
    begin
      AX[10] := AX[10] + Y - DragStart.Y;
      AY[10] := AY[10] + X - DragStart.X;
      DragStart := Point(X, Y);
      PanoGoster(PanelPano,10,Ax[10],Ay[10],0,0,zoom[10],AltAci,UstAci);
    end;
  end;


 if Disler='E' then
 Begin
  if Y<Round(PanelPano.Height/2)-2 then
  Begin
    if (X>Round(PanelPano.Width*0.0461)) And (x<Round(PanelPano.Width*0.1051)) then TiklananDisNumarasi:='18';
    if (X>Round(PanelPano.Width*0.1051)) And (x<Round(PanelPano.Width*0.1729)) then TiklananDisNumarasi:='17';
    if (X>Round(PanelPano.Width*0.1729)) And (x<Round(PanelPano.Width*0.2507)) then TiklananDisNumarasi:='16';
    if (X>Round(PanelPano.Width*0.2507)) And (x<Round(PanelPano.Width*0.3011)) then TiklananDisNumarasi:='15';
    if (X>Round(PanelPano.Width*0.3011)) And (x<Round(PanelPano.Width*0.3487)) then TiklananDisNumarasi:='14';
    if (X>Round(PanelPano.Width*0.3487)) And (x<Round(PanelPano.Width*0.4005)) then TiklananDisNumarasi:='13';
    if (X>Round(PanelPano.Width*0.4005)) And (x<Round(PanelPano.Width*0.4466)) then TiklananDisNumarasi:='12';
    if (X>Round(PanelPano.Width*0.4466)) And (x<Round(PanelPano.Width*0.5000)) then TiklananDisNumarasi:='11';

    if (X<PanelPano.Width-Round(PanelPano.Width*0.0461)) And (x>PanelPano.Width-Round(PanelPano.Width*0.1051)) then TiklananDisNumarasi:='28';
    if (X<PanelPano.Width-Round(PanelPano.Width*0.1051)) And (x>PanelPano.Width-Round(PanelPano.Width*0.1729)) then TiklananDisNumarasi:='27';
    if (X<PanelPano.Width-Round(PanelPano.Width*0.1729)) And (x>PanelPano.Width-Round(PanelPano.Width*0.2507)) then TiklananDisNumarasi:='26';
    if (X<PanelPano.Width-Round(PanelPano.Width*0.2507)) And (x>PanelPano.Width-Round(PanelPano.Width*0.3011)) then TiklananDisNumarasi:='25';
    if (X<PanelPano.Width-Round(PanelPano.Width*0.3011)) And (x>PanelPano.Width-Round(PanelPano.Width*0.3487)) then TiklananDisNumarasi:='24';
    if (X<PanelPano.Width-Round(PanelPano.Width*0.3487)) And (x>PanelPano.Width-Round(PanelPano.Width*0.4005)) then TiklananDisNumarasi:='23';
    if (X<PanelPano.Width-Round(PanelPano.Width*0.4005)) And (x>PanelPano.Width-Round(PanelPano.Width*0.4466)) then TiklananDisNumarasi:='22';
    if (X<PanelPano.Width-Round(PanelPano.Width*0.4466)) And (x>PanelPano.Width-Round(PanelPano.Width*0.5000)) then TiklananDisNumarasi:='21';
  end;

  if Y>PanelPano.Height-Round(PanelPano.Height/2)-2 then
  Begin
    if (X>Round(PanelPano.Width*0.0446)) And (x<Round(PanelPano.Width*0.1167)) then TiklananDisNumarasi:='48';
    if (X>Round(PanelPano.Width*0.1167)) And (x<Round(PanelPano.Width*0.1959)) then TiklananDisNumarasi:='47';
    if (X>Round(PanelPano.Width*0.1959)) And (x<Round(PanelPano.Width*0.2737)) then TiklananDisNumarasi:='46';
    if (X>Round(PanelPano.Width*0.2737)) And (x<Round(PanelPano.Width*0.3198)) then TiklananDisNumarasi:='45';
    if (X>Round(PanelPano.Width*0.3198)) And (x<Round(PanelPano.Width*0.3688)) then TiklananDisNumarasi:='44';
    if (X>Round(PanelPano.Width*0.3688)) And (x<Round(PanelPano.Width*0.4178)) then TiklananDisNumarasi:='43';
    if (X>Round(PanelPano.Width*0.4178)) And (x<Round(PanelPano.Width*0.4582)) then TiklananDisNumarasi:='42';
    if (X>Round(PanelPano.Width*0.4582)) And (x<Round(PanelPano.Width*0.5000)) then TiklananDisNumarasi:='41';

    if (X<PanelPano.Width-Round(PanelPano.Width*0.0446)) And (x>PanelPano.Width-Round(PanelPano.Width*0.1167)) then TiklananDisNumarasi:='38';
    if (X<PanelPano.Width-Round(PanelPano.Width*0.1167)) And (x>PanelPano.Width-Round(PanelPano.Width*0.1959)) then TiklananDisNumarasi:='37';
    if (X<PanelPano.Width-Round(PanelPano.Width*0.1959)) And (x>PanelPano.Width-Round(PanelPano.Width*0.2737)) then TiklananDisNumarasi:='36';
    if (X<PanelPano.Width-Round(PanelPano.Width*0.2737)) And (x>PanelPano.Width-Round(PanelPano.Width*0.3198)) then TiklananDisNumarasi:='35';
    if (X<PanelPano.Width-Round(PanelPano.Width*0.3198)) And (x>PanelPano.Width-Round(PanelPano.Width*0.3688)) then TiklananDisNumarasi:='34';
    if (X<PanelPano.Width-Round(PanelPano.Width*0.3688)) And (x>PanelPano.Width-Round(PanelPano.Width*0.4178)) then TiklananDisNumarasi:='33';
    if (X<PanelPano.Width-Round(PanelPano.Width*0.4178)) And (x>PanelPano.Width-Round(PanelPano.Width*0.4582)) then TiklananDisNumarasi:='32';
    if (X<PanelPano.Width-Round(PanelPano.Width*0.4582)) And (x>PanelPano.Width-Round(PanelPano.Width*0.5000)) then TiklananDisNumarasi:='31';
  end;
 End;

 if Disler='S' then
 Begin
  if Y<Round(PanelPano.Height/2)-2 then
  Begin
    if (X>Round(PanelPano.Width*0.2190)) And (x<Round(PanelPano.Width*0.2867)) then TiklananDisNumarasi:='55';
    if (X>Round(PanelPano.Width*0.2867)) And (x<Round(PanelPano.Width*0.3472)) then TiklananDisNumarasi:='54';
    if (X>Round(PanelPano.Width*0.3472)) And (x<Round(PanelPano.Width*0.4034)) then TiklananDisNumarasi:='53';
    if (X>Round(PanelPano.Width*0.4034)) And (x<Round(PanelPano.Width*0.4466)) then TiklananDisNumarasi:='52';
    if (X>Round(PanelPano.Width*0.4466)) And (x<Round(PanelPano.Width*0.5000)) then TiklananDisNumarasi:='51';

    if (X<PanelPano.Width-Round(PanelPano.Width*0.2190)) And (x>PanelPano.Width-Round(PanelPano.Width*0.2867)) then TiklananDisNumarasi:='65';
    if (X<PanelPano.Width-Round(PanelPano.Width*0.2867)) And (x>PanelPano.Width-Round(PanelPano.Width*0.3472)) then TiklananDisNumarasi:='64';
    if (X<PanelPano.Width-Round(PanelPano.Width*0.3472)) And (x>PanelPano.Width-Round(PanelPano.Width*0.4034)) then TiklananDisNumarasi:='63';
    if (X<PanelPano.Width-Round(PanelPano.Width*0.4034)) And (x>PanelPano.Width-Round(PanelPano.Width*0.4466)) then TiklananDisNumarasi:='62';
    if (X<PanelPano.Width-Round(PanelPano.Width*0.4466)) And (x>PanelPano.Width-Round(PanelPano.Width*0.5000)) then TiklananDisNumarasi:='61';
  end;

  if Y>PanelPano.Height-Round(PanelPano.Height/2)-2 then
  Begin
    if (X>Round(PanelPano.Width*0.2262)) And (x<Round(PanelPano.Width*0.3040)) then TiklananDisNumarasi:='85';
    if (X>Round(PanelPano.Width*0.3040)) And (x<Round(PanelPano.Width*0.3746)) then TiklananDisNumarasi:='84';
    if (X>Round(PanelPano.Width*0.3746)) And (x<Round(PanelPano.Width*0.4250)) then TiklananDisNumarasi:='83';
    if (X>Round(PanelPano.Width*0.4250)) And (x<Round(PanelPano.Width*0.4639)) then TiklananDisNumarasi:='82';
    if (X>Round(PanelPano.Width*0.4639)) And (x<Round(PanelPano.Width*0.5000)) then TiklananDisNumarasi:='81';

    if (X<PanelPano.Width-Round(PanelPano.Width*0.2262)) And (x>PanelPano.Width-Round(PanelPano.Width*0.3040)) then TiklananDisNumarasi:='75';
    if (X<PanelPano.Width-Round(PanelPano.Width*0.3040)) And (x>PanelPano.Width-Round(PanelPano.Width*0.3746)) then TiklananDisNumarasi:='74';
    if (X<PanelPano.Width-Round(PanelPano.Width*0.3746)) And (x>PanelPano.Width-Round(PanelPano.Width*0.4250)) then TiklananDisNumarasi:='73';
    if (X<PanelPano.Width-Round(PanelPano.Width*0.4250)) And (x>PanelPano.Width-Round(PanelPano.Width*0.4639)) then TiklananDisNumarasi:='72';
    if (X<PanelPano.Width-Round(PanelPano.Width*0.4639)) And (x>PanelPano.Width-Round(PanelPano.Width*0.5000)) then TiklananDisNumarasi:='71';

  end;
 end;

 DisNo.Caption:=Trim(TiklananDisNumarasi);

end;

procedure TLib_Tedavi_Form_Main.PanelPanoMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  Donuyor:=False;
end;

procedure TLib_Tedavi_Form_Main.PanelPanoResize(Sender: TObject);
begin
  PanoGoster(PanelPano,10,Ax[10],Ay[10],0,0,zoom[10],AltAci,UstAci);
end;

procedure TLib_Tedavi_Form_Main.PanelTekDisAyarMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
    DragStart := Point(X, Y);
    Donuyor:=True;

end;

procedure TLib_Tedavi_Form_Main.PanelTekDisAyarMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  if Donuyor Then
  begin
    AX[2] := AX[2] + Y - DragStart.Y;
    AY[2] := AY[2] + X - DragStart.X;
    DragStart := Point(X, Y);
    DisleriGoster(2);
  end;

end;

procedure TLib_Tedavi_Form_Main.PanelTekDisAyarMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  Donuyor:=False;

end;

procedure TLib_Tedavi_Form_Main.PanelTekDisAyarResize(Sender: TObject);
begin
  DisleriGoster(2);
end;

Procedure TLib_Tedavi_Form_Main.PanoAc;
Begin
  PanelUstYuva.Align:=AlTop;

  PanelDisler.Width:=Trunc(Width*55/100);
  PanelUstYuva.Height:=Trunc(PanelDisler.Width*43/100)+100;

  if Screen.Width<=1100 then
  Begin
    PanelIslemler.Visible:=False;
    PanelDisler.Width:=Self.PanelUstYuva.Width-8;
    PanelUstYuva.Height:=420;
  end;

  PanelHesap.Visible:=True;

  Button3DNormal.MacroButtonStyle:=Macro_BsTabOn;
  ButtonCene.MacroButtonStyle:=Macro_BsTaboff;
  ButtonF2.MacroButtonStyle:=Macro_BsTabOff;
  PanelYapilanIslemler.Visible:=True;
  Panel3DPano.Visible:=True;
  Panel3DCene.Visible:=False;
  PanelF2.Visible:=False;

  glMatrixMode(GL_PROJECTION);        // Change Matrix Mode to Projection
  glLoadIdentity();                   // Reset View
  gluPerspective(70, 1, 1, 1000);  // Do the perspective calculations. Last value = max clipping depth
  glMatrixMode(GL_MODELVIEW) ;         // Return to the modelview matrix
  glLoadIdentity();
  DonusumleriSifirla;
  YapilanIslemModelleriniOlustur;
  TumModelleriBas;

end;

Procedure TLib_Tedavi_Form_Main.F2FormAc;
Begin
  PanelUstYuva.Align:=AlTop;
  PanelDisler.Width:=748;
  PanelUstYuva.Height:=390;

  PanelYapilanIslemler.Visible:=True;

  Button3DNormal.MacroButtonStyle:=Macro_BsTabOff;
  ButtonCene.MacroButtonStyle:=Macro_BsTaboff;
  ButtonF2.MacroButtonStyle:=Macro_BsTabOn;
  Panel3DPano.Visible:=False;
  Panel3DCene.Visible:=False;
  PanelF2.Visible:=True;

end;

Procedure TLib_Tedavi_Form_Main.CeneAc;
Begin
 PanelYapilanIslemler.Visible:=False;

 PanelUstYuva.Align:=AlClient;

 PanelDisler.Width:=Trunc(Width*60/100);
 If Self.PanelIslemler.Visible=False Then
 Begin
   PanelDisler.Width:=Self.PanelUstYuva.Width-8;
 end;

 ButtonCene.MacroButtonStyle:=Macro_BsTabOn;
 Button3DNormal.MacroButtonStyle:=Macro_BsTabOff;
 ButtonF2.MacroButtonStyle:=Macro_BsTabOff;
 Panel3DPano.Visible:=False;
 PanelF2.Visible:=False;
 Panel3DCene.Visible:=True;
 DonusumleriSifirla;
 SecilenDisiGoster;
 DiagnoCadOlustur;
 DamakSifirla;
 DamakAyarla;
 TumModelleriBas;

end;

procedure TLib_Tedavi_Form_Main.CIntroClick(Sender: TObject);
begin
   If CIntro.Checked Then
   Begin
     TimerIntro1.Enabled:=True;
     TimerTrans.Enabled:=True;
   End Else
   Begin
     TimerIntro1.Enabled:=False;
     TimerIntro2.Enabled:=False;
     TimerIntro3.Enabled:=False;
     TimerIntro4.Enabled:=False;
     TimerTrans.Enabled:=False;
     ComboTransp.Checked:=False;
     AltAci:=10;
     UstAci:=10;
     CeneGoster(PanelCene,1,Ax[1],Ay[1],0,0,zoom[1],AltAci,UstAci);
   End;

end;

Function TLib_Tedavi_Form_Main.TedaviDetayGoster(AktifRowNo : String) : Boolean;
Begin
  Result:=False;
  ActiveControl:=nil;

  Lib_Tedavi_Form_TedaviDetayi:=TLib_Tedavi_Form_TedaviDetayi.Create(Application);
  Try
    Lib_Tedavi_Form_TedaviDetayi.AktifRowNo:=AktifRowNo;

    Lib_Tedavi_Form_TedaviDetayi.TARIFEADI := TARIFEADI;
    Lib_Tedavi_Form_TedaviDetayi.TARIFETUTAR := TARIFETUTAR;
    Lib_Tedavi_Form_TedaviDetayi.TARIFEKDV   := TARIFEKDV;
    Lib_Tedavi_Form_TedaviDetayi.TARIFEPARABIRIMI := TARIFEPARABIRIMI;
    Lib_Tedavi_Form_TedaviDetayi.INDIRIMORANI := INDIRIMORANI;

    Lib_Tedavi_Form_TedaviDetayi.SecilecekDoktorID := AktifDoktorID;
    Lib_Tedavi_Form_TedaviDetayi.SecilecekDoktorAdi := LabelDoktor.Caption;

    Lib_Tedavi_Form_TedaviDetayi.Kayit_Yetki_Koduu:=Kayit_Yetki_Koduu;

    If IslemTuru='P' Then
    Begin
       Lib_Tedavi_Form_TedaviDetayi.PanelAktar.Visible:=True;
       Lib_Tedavi_Form_TedaviDetayi.Height:=Lib_Tedavi_Form_TedaviDetayi.Height-50;
    end;
    If IslemTuru='T' Then
    Begin
       Lib_Tedavi_Form_TedaviDetayi.PanelAktar.Visible:=False;
       Lib_Tedavi_Form_TedaviDetayi.Height:=Lib_Tedavi_Form_TedaviDetayi.Height-25;
    end;

    If IslemTuru='D'  Then
    Begin
      Lib_Tedavi_Form_TedaviDetayi.PanelAktar.Visible:=False;
      Lib_Tedavi_Form_TedaviDetayi.PanelYapildimi.Visible:=False;
      Lib_Tedavi_Form_TedaviDetayi.Height:=Lib_Tedavi_Form_TedaviDetayi.Height-25*5;
    end;
    Lib_Tedavi_Form_TedaviDetayi.ShowModal;
    If Lib_Tedavi_Form_TedaviDetayi.KapanisModu='Tamam' Then Result:=True;
  finally
    Lib_Tedavi_Form_TedaviDetayi.Free;
    Lib_Tedavi_Form_TedaviDetayi:=nil;
  end;

end;


procedure TLib_Tedavi_Form_Main.ActionAyarExecute(Sender: TObject);
begin
  if not Lib_MacroDB.UserRight(UserID,YetkiKodTedaviAyar) then Exit;

  Lib_Tedavi_Form_TedaviAyar:=TLib_Tedavi_Form_TedaviAyar.Create(Application);
  Try
    Lib_Tedavi_Form_TedaviAyar._Mod:='A';
    Lib_Tedavi_Form_TedaviAyar.ShowModal;
    TedaviAyarlariGetir;
  finally
    Lib_Tedavi_Form_TedaviAyar.Free;
    Lib_Tedavi_Form_TedaviAyar:=nil;
  end;
end;

procedure TLib_Tedavi_Form_Main.ActionDoktorSecExecute(Sender: TObject);
begin
   if not UserRight_NoMessage(UserID,YetkiKodTedaviDoktorSecme) Then
   Begin
     Lib_Macro.MacroMessage(Message_Attention,'Doktor seçme yetkiniz yok !');
     Exit;
   end;

   if DoktorBul(DataSet_Doktor,AktifSube_ID) then
   Begin
     Set_AktifDoktor;
   end;
end;

procedure TLib_Tedavi_Form_Main.ActionHastaDetayExecute(Sender: TObject);
begin
   HastaDetayiGoster(AktifHastaID);
end;

procedure TLib_Tedavi_Form_Main.ActionSablonExecute(Sender: TObject);
begin
  YaziciHazirla;
  If IslemTuru='P' Then YaziciSablonayari(AppHandle,ReportPath,'_Treatment_Plan.Txt',ActivePath);
  If IslemTuru='T' Then YaziciSablonayari(AppHandle,ReportPath,'_Treatment.Txt',ActivePath);
  If IslemTuru='D' Then YaziciSablonayari(AppHandle,ReportPath,'_Diagnoz.Txt',ActivePath);
end;

procedure TLib_Tedavi_Form_Main.ActionYeniExecute(Sender: TObject);
begin
  SecilenAktifIslem.Caption:='Yeni Dis Notu';
  SecilenAktifIslemAciklama.Caption:='';
  AktifIslemTuru:='Not';
  TimerHareket.Enabled:=True;
  PanoAc;
  PanelSecilenIslem.Visible:=True;
  DisNo.Caption:='';
end;

procedure TLib_Tedavi_Form_Main.BEriskinClick(Sender: TObject);
begin
   BEriskin.MacroButtonStyle:=Macro_BsTabOn;
   BSut.MacroButtonStyle:=Macro_BsTabOff;
   Disler:='E';
   DonusumleriSifirla;
   YapilanIslemModelleriniOlustur;
   TumModelleriBas;

   L11.Caption:='11';
   L12.Caption:='12';
   L13.Caption:='13';
   L14.Caption:='14';
   L15.Caption:='15';
   L16.Visible:=True;
   R16.Visible:=True;
   L17.Visible:=True;
   R17.Visible:=True;
   L18.Visible:=True;
   R18.Visible:=True;

   L21.Caption:='21';
   L22.Caption:='22';
   L23.Caption:='23';
   L24.Caption:='24';
   L25.Caption:='25';
   L26.Visible:=True;
   R26.Visible:=True;
   L27.Visible:=True;
   R27.Visible:=True;
   L28.Visible:=True;
   R28.Visible:=True;

   L31.Caption:='31';
   L32.Caption:='32';
   L33.Caption:='33';
   L34.Caption:='34';
   L35.Caption:='35';
   L36.Visible:=True;
   R36.Visible:=True;
   L37.Visible:=True;
   R37.Visible:=True;
   L38.Visible:=True;
   R38.Visible:=True;

   L41.Caption:='41';
   L42.Caption:='42';
   L43.Caption:='43';
   L44.Caption:='44';
   L45.Caption:='45';
   L46.Visible:=True;
   R46.Visible:=True;
   L47.Visible:=True;
   R47.Visible:=True;
   L48.Visible:=True;
   R48.Visible:=True;


end;

procedure TLib_Tedavi_Form_Main.BSutClick(Sender: TObject);
begin
   If ButtonF2.MacroButtonStyle=Macro_BsTabOn Then
   Begin
     Lib_Macro.MacroMessage(Message_Attention,'F2-K Þematik Görünümde Süt Diþleri Bulunmaz !');
     Exit;
   End;


   BSut.MacroButtonStyle:=Macro_BsTabOn;
   BEriskin.MacroButtonStyle:=Macro_BsTabOff;
   Disler:='S';
   DonusumleriSifirla;
   YapilanIslemModelleriniOlustur;
   TumModelleriBas;

   L11.Caption:='51';
   L12.Caption:='52';
   L13.Caption:='53';
   L14.Caption:='54';
   L15.Caption:='55';
   L16.Visible:=False;
   R16.Visible:=False;
   L17.Visible:=False;
   R17.Visible:=False;
   L18.Visible:=False;
   R18.Visible:=False;

   L21.Caption:='61';
   L22.Caption:='62';
   L23.Caption:='63';
   L24.Caption:='64';
   L25.Caption:='65';
   L26.Visible:=False;
   R26.Visible:=False;
   L27.Visible:=False;
   R27.Visible:=False;
   L28.Visible:=False;
   R28.Visible:=False;

   L31.Caption:='71';
   L32.Caption:='72';
   L33.Caption:='73';
   L34.Caption:='74';
   L35.Caption:='75';
   L36.Visible:=False;
   R36.Visible:=False;
   L37.Visible:=False;
   R37.Visible:=False;
   L38.Visible:=False;
   R38.Visible:=False;

   L41.Caption:='81';
   L42.Caption:='82';
   L43.Caption:='83';
   L44.Caption:='84';
   L45.Caption:='85';
   L46.Visible:=False;
   R46.Visible:=False;
   L47.Visible:=False;
   R47.Visible:=False;
   L48.Visible:=False;
   R48.Visible:=False;

   
end;

procedure TLib_Tedavi_Form_Main.Button3DNormalClick(Sender: TObject);
begin
  DisMenusu:=1;
  Panel_Tedavi.SendToBack;
  TimerDisMenusuDegistir.Enabled:=True;
end;

procedure TLib_Tedavi_Form_Main.ButtonAgizTamEkranClick(Sender: TObject);
begin

  If PanelMenu.Visible=True Then
  Begin
    PanelAnaMenu.Visible:=False;
    PanelMenu.Visible:=False;
    PanelDisTool.Visible:=False;
    PanelDisler.Align:=AlClient;
  end else
  Begin
    PanelAnaMenu.Visible:=True;
    PanelDisTool.Visible:=True;
    PanelMenu.Visible:=True;
    PAnelDisler.Align:=AlLeft;
    if Screen.Width>1024 then PanelDisler.Width:=Round(Screen.Width*58/100);
  end;

end;

procedure TLib_Tedavi_Form_Main.ButtonCeneClick(Sender: TObject);
begin
  DisMenusu:=2;
  Panel_Tedavi.SendToBack;
  TimerDisMenusuDegistir.Enabled:=True;
end;

procedure TLib_Tedavi_Form_Main.ButtonCerrahiListesiClick(Sender: TObject);
begin
   IslemTablariniKapat;
   ButtonCerrahiListesi.MacroButtonStyle:=Macro_BsTabOn;
   ButtonCerrahiListesi.Refresh;
   ButunGruplariKapat;
   GurupAc(3,5);
end;

procedure TLib_Tedavi_Form_Main.ButtonDoktorSecClick(Sender: TObject);
begin
  ActionDoktorSecExecute(Self);
end;

procedure TLib_Tedavi_Form_Main.ButtonF2Click(Sender: TObject);
begin
  If BSut.MacroButtonStyle=Macro_BsTabOn Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'F2-K Þematik Görünümde Süt Diþleri Bulunmaz !');
    Exit;
  End;

  DisMenusu:=3;
  Panel_Tedavi.SendToBack;
  TimerDisMenusuDegistir.Enabled:=True;



end;

procedure TLib_Tedavi_Form_Main.ButtonIzlemClick(Sender: TObject);
begin
    Lib_Tedavi_Form_TedaviNotlari:=TLib_Tedavi_Form_TedaviNotlari.Create(Application);
    Try
      Lib_Tedavi_Form_TedaviNotlari.AktifDoktor:=LabelDoktor.Caption;
      Lib_Tedavi_Form_TedaviNotlari.ShowModal;
    finally
      Lib_Tedavi_Form_TedaviNotlari.Free;
      Lib_Tedavi_Form_TedaviNotlari:=nil;
    end;
end;

procedure TLib_Tedavi_Form_Main.ButtonPlanlamaClick(Sender: TObject);
begin
  IslemTuru:='P';
  IslemVeriAc;
end;

procedure TLib_Tedavi_Form_Main.ButtonRVGClick(Sender: TObject);
begin
  exit;
  Lib_Tedavi_Form_Calistir:=TLib_Tedavi_Form_Calistir.Create(Application);
  Try
    Lib_Tedavi_Form_Calistir.ShowModal;
  finally
    Lib_Tedavi_Form_Calistir.Free;
    Lib_Tedavi_Form_Calistir:=nil;
  end;
end;

procedure TLib_Tedavi_Form_Main.EscExecute(Sender: TObject);
begin
  if PanelSecilenIslem.Visible then
  Begin
    PanelSecilenIslem.Visible:=False;
    TimerHareket.Enabled:=False;
  end else
  Begin
    Close;
  end;
end;

procedure TLib_Tedavi_Form_Main.FormCreate(Sender: TObject);
begin
  DataSetReportHasta.CreateDataSet;
  DataSetReport.CreateDataSet;
  DataSetReport_Toplam.CreateDataSet;
end;

procedure TLib_Tedavi_Form_Main.FormShow(Sender: TObject);
begin
  Panel_Tedavi.SendToBack;
  TimerShow.Enabled:=True;
end;

procedure TLib_Tedavi_Form_Main.GridIslemCellClick(Column: TColumn);
begin
  DataSetOpen(DataSetAktifIslem,'Select * From ISLEM Where ISLEM_ID = '+Chr(39)+DataSetIslemListesi.FieldByName('ISLEM_ID').AsString+Chr(39));
  SecilenAktifIslem.Caption:=DataSetAktifIslem.FieldByName('ISLEMADI').AsString;
  SecilenAktifIslemAciklama.Caption:=DataSetAktifIslem.FieldByName('ISLEMACIKLAMA').AsString;
  AktifIslemTuru:='Islem';
  TimerHareket.Enabled:=True;
  PanoAc;
  PanelSecilenIslem.Visible:=True;
  DisNo.Caption:='';
end;

procedure TLib_Tedavi_Form_Main.GridListeDblClick(Sender: TObject);
begin
  F4Execute(Self);
end;

procedure TLib_Tedavi_Form_Main.GridListeKeyPress(Sender: TObject; var Key: Char);
begin
  if Key=Chr(13) then F4Execute(Self);

end;

procedure TLib_Tedavi_Form_Main.GridTedaviTitleClick(Column: TColumn);
begin
  Self.GridTedavi.SelectCol:=2;
end;

procedure TLib_Tedavi_Form_Main.ButtonDiagnozListesiClick(Sender: TObject);
begin
  IslemTablariniKapat;
  ButtonDiagnozListesi.MacroButtonStyle:=Macro_BsTabOn;
  ButtonDiagnozListesi.Refresh;
  ButunGruplariKapat;
  GurupAc(0,0);

end;

Procedure TLib_Tedavi_Form_Main.TedaviAyarlariGetir;
 Var
   Sayac : Integer;
Begin
   Acilis_Menusu := 'Tedavi';
   Plandan_Islenen_Yapilmadi_Olsunn := False;
   Dogrudan_Islenen_Yapilmadi_Olsun := False;
   Dogrudan_Islenen_Tedavilerin_Yapilma_Tarihi_Bos_Olsun := False;
   Plandan_Aktarilmayan_Farkli_Renki:=False;
   DataSetOpen(DataSet_Ayarlar,'Select * From TEDAVI_AYAR Where ROWNO = '+Chr(39)+'1'+Chr(39));

   If Trim(DataSet_Ayarlar.FieldByName('C1').AsString)='True' Then Plandan_Islenen_Yapilmadi_Olsunn:=True;
   If Trim(DataSet_Ayarlar.FieldByName('C2').AsString)='True' Then Dogrudan_Islenen_Yapilmadi_Olsun:=True;
   If Trim(DataSet_Ayarlar.FieldByName('C4').AsString)='True' Then Dogrudan_Islenen_Tedavilerin_Yapilma_Tarihi_Bos_Olsun:=True;
   If Trim(DataSet_Ayarlar.FieldByName('C5').AsString)='True' Then Plandan_Aktarilmayan_Farkli_Renki:=True;
   if Trim(DataSet_Ayarlar.FieldByName('ACILIS_EKRANI').AsString)<>'' then Acilis_Menusu := Trim(DataSet_Ayarlar.FieldByName('ACILIS_EKRANI').AsString);

   for Sayac:=0 To GridTedavi.Columns.Count-1 do
   Begin
     If GridTedavi.Columns[Sayac].FieldName='AKTARILDI' Then
     Begin
       if Plandan_Aktarilmayan_Farkli_Renki then
       Begin
         GridTedavi.Columns[Sayac].Visible:=True;
       end else GridTedavi.Columns[Sayac].Visible:=False;

       GridTedavi.Repaint;
       GridTedavi.Visible:=False;
       GridTedavi.Width:=0;
       GridTedavi.Visible:=True;
     end;
   end;
end;

procedure TLib_Tedavi_Form_Main.TimerActiveTimer(Sender: TObject);
  Var
    Ara : Integer;
    BulunanItem : Integer;
    TarifeIndex   : String;
    TarifeIndex_ : Integer;
    Indirim : Integer;
    Tarife : String;
    Sayac : Integer;
begin
   TimerActive.Enabled:=False;

   TedaviAyarlariGetir;

   DataSetOpen(LookUpDoktor,'Select * From KARTDOKTOR');

   DataSetOpen(DataSetKartHasta,'SELECT * From KARTHASTA'
                         +' WHERE HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39));

   TarifeIndex:='1';

   Tarife:=DataSetKartHasta.FieldByName('UCRETTARIFESI').AsString;

   if Tarife='K' then
   Begin
     DataSetOpen(DataSetKurum,'Select * from KARTANLASMALIKURUM where CARI_ID ='+
                      Chr(39)+DataSetKartHasta.FieldByName('KURUMREFERANSI').AsString+Chr(39));

     Tarife:=DataSetKurum.FieldByName('UCRETTARIFESI').AsString ;
   end;


   Try If Trim(Tarife)<>'' Then TarifeIndex_:=StrToInt(Trim(Tarife)); TarifeIndex:=IntToStr(TarifeIndex_); Except End;

   TARIFEADI := 'TARIFE'+TarifeIndex;
   TARIFETUTAR := 'TUTAR'+TarifeIndex;
   TARIFEKDV   := 'KDV'+TarifeIndex;
   TARIFEPARABIRIMI := 'PARABIRIMI'+TarifeIndex;

   Try Indirim:=0; Indirim:=DataSetKartHasta.FieldByName('INDIRIMORANI').AsInteger Except Indirim:=0 End;
   INDIRIMORANI := IntToStr(Indirim);

   Try If (StrToInt(Tarife)<1) or (StrToInt(Tarife)>20) Then Tarife:=''; Except end;
   If Tarife='' Then
   Begin
     TARIFEADI:='TARIFE1';
     TARIFETUTAR := 'TUTAR1';
     TARIFEKDV   := 'KDV1';
     TARIFEPARABIRIMI := 'PARABIRIMI1';
   End;

   ScreenAyar:=1;
   Try
    MemoAyar.Items.LoadFromFile(ActivePath+'\Screen.ini');
    If MemoAyar.Items[0]='2' Then Begin ScreenAyar:=2;End Else ScreenAyar:=1;
   Except
    ScreenAyar:=1;
   End;

   TedaviTutarlariGizle:=False;
   Try
     MemoAyar.Items.LoadFromFile(ActivePath+'\Tedavi.ini');
     If MemoAyar.Items[0]='1' Then TedaviTutarlariGizle:=True;
   Except
     TedaviTutarlariGizle:=False;
   End;

   DataSetOpen(DataSetAnemnez,'SELECT * From KARTHASTAANEMNEZ Where HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39));
   for Sayac := 0 to DataSetAnemnez.FieldCount-1 Do
   Begin
     If Trim(DataSetAnemnez.Fields[Sayac].AsString)<>'' Then
     Begin
       ButtonAnemnez.Caption:='Anamnez#';
       ButtonAnemnez.Picture.Assign(ImageAnemnez.Picture);
       ButtonAnemnez.Repaint;
     end;
   end;
     

   DataSetOpen(DataSetDiagnoCad,'SELECT * From DIAGNOCAD WHERE HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39));

   DataSetOpen(DataSetIslemListesi,'Select * From ISLEM Where SILINDI <> '+Chr(39)+'True'+Chr(39)+' Order By SIRANO');

   YetkiDoktorSec:=False;
   If UserRight_NoMessage(UserID,YetkiKodTedaviDoktorSecme) Then
   Begin
     YetkiDoktorSec:=True;
     LabelDoktor.Caption:='';
   End;

   DataSetOpen(DataSet_Doktor,'Select * From KARTDOKTOR Where'
                      +' SILINDI <> '+Chr(39)+'True'+Chr(39)
                      +' Order By CARI_ID');
   if YetkiDoktorSec then
   Begin
     DataSet_Doktor.First;
     Set_AktifDoktor;
   end;

   If Trim(UserType)='Doktor' Then
   Begin
     DataSetOpen(DataSet_Doktor,'Select * From KARTDOKTOR Where'
                      +' CARI_ID = '+Chr(39)+UserPersonnelID+Chr(39)
                      +' AND SILINDI <> '+Chr(39)+'True'+Chr(39));
     Set_AktifDoktor;
   End;

   If DataSet_Doktor.RecordCount=1 Then
   Begin
     Set_AktifDoktor;
   end;

   Lib_MacroDB.DataSetOpen(DataSetTedaviNumaralari,'SELECT * From TEDAVI'
                       +' Where HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39)
                        +' AND DPT = '+Chr(39)+'DT'+Chr(39)
                        +' Order By TEDAVINO');
   TedaviNumarasi:=0;
   DataSetTedaviNumaralari.Last;
   Try TedaviNumarasi:=DataSetTedaviNumaralari.FieldByName('TEDAVINO').AsInteger;Except End;
   TedaviAdi:=Trim(DataSetTedaviNumaralari.FieldByName('TEDAVIADI').AsString);
   if DataSetTedaviNumaralari.RecordCount=0 then TedaviNumarasi:=0;

   Lib_MacroDB.DataSetOpen(DataSetTedaviNumaralari,'SELECT * From TEDAVI'
                       +' Where HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39)
                        +' AND DPT = '+Chr(39)+'DP'+Chr(39)
                        +' Order By TEDAVINO');
   PlanNumarasi:=0;
   DataSetTedaviNumaralari.Last;
   Try PlanNumarasi:=DataSetTedaviNumaralari.FieldByName('TEDAVINO').AsInteger;Except End;
   PlanAdii:=Trim(DataSetTedaviNumaralari.FieldByName('TEDAVIADI').AsString);
   if DataSetTedaviNumaralari.RecordCount=0 then PlanNumarasi:=0;

   YeniNumara:=0;

   DamakSifirla;
   DonusumleriSifirla;
   IdealAgziOlustur;
   DiagnoCadOlustur;

   Disler:='E';

   if _Mod='Plan' then PlanAc
   else if _Mod='Tedavi' then TedaviAc
   else
   Begin
     if Acilis_Menusu[1]='D' then DiagnozAc;
     if Acilis_Menusu[1]='P' then PlanAc;
     if Acilis_Menusu[1]='T' then TedaviAc;
   end;

   ButtonCerrahiListesiClick(Self);
   TumIslemleriAc;
   DisNotlariAc;
   PanoAc;

   Panel_Tedavi.BringToFront;

   Try ActiveControl:=GridTedavi; Except End;
   Try ActiveControl:=GridPlan; Except End;
   Try ActiveControl:=GridDiagnoz; Except End;

   If TedaviTutarlariGizle Then TutarlariGizle;

end;

procedure TLib_Tedavi_Form_Main.TimerDisMenusuDegistirTimer(Sender: TObject);
begin
  TimerDisMenusuDegistir.Enabled:=False;
  if DisMenusu=1 then PanoAc;
  if DisMenusu=2 then CeneAc;
  if DisMenusu=3 then F2FormAc;
  Panel_Tedavi.BringToFront;

end;

procedure TLib_Tedavi_Form_Main.TimerHareketTimer(Sender: TObject);
begin
   PanelSecilenIslem.Left:=Mouse.CursorPos.X+8-FFormX;
   PanelSecilenIslem.Top:=Mouse.CursorPos.Y+16-FFormY;
end;

procedure TLib_Tedavi_Form_Main.TimerIntro1Timer(Sender: TObject);
begin
    Ay[1]:=Ay[1]+2;
    Ax[1]:=0;
    If Ay[1]>=360 Then
    Begin
      TimerIntro1.Enabled:=False;
      TimerIntro2.Enabled:=True;
      Ay[1]:=0;
    End;
    CeneGoster(PanelCene,1,Ax[1],Ay[1],0,0,zoom[1],AltAci,UstAci);

end;

procedure TLib_Tedavi_Form_Main.TimerIntro2Timer(Sender: TObject);
begin
   AltAci:=AltAci-1;
   If AltAci<-10 Then
   Begin
     TimerIntro2.Enabled:=False;
     TimerIntro3.Enabled:=True;
     AltAci:=-10;
   End;
   CeneGoster(PanelCene,1,Ax[1],Ay[1],0,0,zoom[1],AltAci,UstAci);

end;

procedure TLib_Tedavi_Form_Main.TimerIntro3Timer(Sender: TObject);
begin
   AltAci:=AltAci+1;
   if AltAci>12 Then
   Begin
     TimerIntro3.Enabled:=False;
     TimerIntro4.Enabled:=True;
     AltAci:=12;
   End;
   CeneGoster(PanelCene,1,Ax[1],Ay[1],0,0,zoom[1],AltAci,UstAci);

end;

procedure TLib_Tedavi_Form_Main.TimerIntro4Timer(Sender: TObject);
begin
    Ax[1]:=Ax[1]+2;
    Ay[1]:=0;
    If Ax[1]>=360 Then
    Begin
      TimerIntro4.Enabled:=False;
      TimerIntro1.Enabled:=True;
      Ax[1]:=0;
    End;
    CeneGoster(PanelCene,1,Ax[1],Ay[1],0,0,zoom[1],AltAci,UstAci);

end;

procedure TLib_Tedavi_Form_Main.TimerShowTimer(Sender: TObject);
 Var
  H : Integer;
begin
  TimerShow.Enabled:=False;

  PanelSecilenIslem.Visible:=False;
  TimerHareket.Enabled:=False;

  If (Macro_Xml[1]='1') Then
  Begin
    ButtonCene.Visible:=False;
    ButtonPlanlama.Visible:=False;
  end;

  If (Copy(Macro_Xml,1,9)='SaglikNet') Then
  Begin
    ButtonGizle.Visible:=False;
    ButtonHesapOzetii.Visible:=False;
    PanelButton.Width:=276;
  end;

  TedaviAdi:='';
  PlanAdii:='';

  TimerActive.Enabled:=True;
end;

procedure TLib_Tedavi_Form_Main.TimerTransTimer(Sender: TObject);
begin
If ComboTransp.Checked Then
Begin
  ComboTransp.Checked:=False;
  DamakAyarla;

End Else
Begin
  ComboTransp.Checked:=True;
  DamakAyarla;
End;


end;

procedure TLib_Tedavi_Form_Main.TimerTedaviVeriAcTimer(Sender: TObject);
begin
  TimerTedaviVeriAc.Enabled:=False;

  IslemleriAc;
end;

procedure TLib_Tedavi_Form_Main.ComboALtClick(Sender: TObject);
begin
   DamakAyarla;

end;

Procedure TLib_Tedavi_Form_Main.ComboSifirla;
Begin
   R11.Checked:=False;
   R12.Checked:=False;
   R13.Checked:=False;
   R14.Checked:=False;
   R15.Checked:=False;
   R16.Checked:=False;
   R17.Checked:=False;
   R18.Checked:=False;

   R21.Checked:=False;
   R22.Checked:=False;
   R23.Checked:=False;
   R24.Checked:=False;
   R25.Checked:=False;
   R26.Checked:=False;
   R27.Checked:=False;
   R28.Checked:=False;

   R31.Checked:=False;
   R32.Checked:=False;
   R33.Checked:=False;
   R34.Checked:=False;
   R35.Checked:=False;
   R36.Checked:=False;
   R37.Checked:=False;
   R38.Checked:=False;

   R41.Checked:=False;
   R42.Checked:=False;
   R43.Checked:=False;
   R44.Checked:=False;
   R45.Checked:=False;
   R46.Checked:=False;
   R47.Checked:=False;
   R48.Checked:=False;

End;

procedure TLib_Tedavi_Form_Main.ComboTranspClick(Sender: TObject);
begin
   DamakAyarla;

end;

procedure TLib_Tedavi_Form_Main.ComboUstClick(Sender: TObject);
begin
   DamakAyarla;

end;

procedure TLib_Tedavi_Form_Main.ButtonDisNotuClick(Sender: TObject);
 Var
   SelectedComponentName : String;
   DisNo : String;
Begin
    SelectedComponentName := TOBitBtn(Sender).Name;
    DisNo  := Copy(SelectedComponentName,Length('DisNotu')+1,Length(SelectedComponentName)-Length('DisNotu'));
    DisNotuFormuAc(DisNo);
end;

end.
