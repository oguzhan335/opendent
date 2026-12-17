unit Lib_HastaTakip_Anemnez;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, ActnList, Mask, ODBEdit, Oimage, StdCtrls, ODBMemo, ComCtrls,
  OPageControl, DB, DBClient, ExtCtrls, OLabel, OBitBtn, OPanel, Buttons,
  ORadioButton;

type
  TLib_HastaTakip_FormAnemnez = class(TOForm)
    OPanel1: TOPanel;
    OPanel3: TOPanel;
    HastaAdi: TOLabel;
    DataSourceAnemnez: TDataSource;
    DataSetAnemnez: TClientDataSet;
    OBitBtn6: TOBitBtn;
    DataSetKlinik: TClientDataSet;
    DataSetKartHasta: TClientDataSet;
    ImageLogo: TImage;
    OPanel5: TOPanel;
    OPanel4: TOPanel;
    OPanel14: TOPanel;
    OPanel2: TOPanel;
    OBitBtn1: TOBitBtn;
    OBitBtn2: TOBitBtn;
    OBitBtn3: TOBitBtn;
    OBitBtn4: TOBitBtn;
    Image2: TImage;
    Image3: TImage;
    Image4: TImage;
    OPanel25: TOPanel;
    OPanel27: TOPanel;
    OPanel28: TOPanel;
    ButtonTibbiGecmis: TOBitBtn;
    ButtonHastaliklar: TOBitBtn;
    OPanel29: TOPanel;
    PageMenu: TOPageControl;
    TabHastaliklar: TTabSheet;
    OPanel44: TOPanel;
    OPanel46: TOPanel;
    OPanel69: TOPanel;
    OPanel47: TOPanel;
    OPanel71: TOPanel;
    OPanel73: TOPanel;
    OPanel75: TOPanel;
    OPanel77: TOPanel;
    OPanel82: TOPanel;
    OPanel84: TOPanel;
    OPanel86: TOPanel;
    OPanel88: TOPanel;
    OPanel45: TOPanel;
    ODBMemo22: TODBMemo;
    TabTibbiGecmis: TTabSheet;
    OPanel24: TOPanel;
    OPanel6: TOPanel;
    Oimage1: TOimage;
    Oimage2: TOimage;
    OPanel8: TOPanel;
    OPanel19: TOPanel;
    OPanel21: TOPanel;
    OPanel43: TOPanel;
    OPanel10: TOPanel;
    OPanel20: TOPanel;
    OPanel42: TOPanel;
    Oimage13: TOimage;
    Oimage14: TOimage;
    OPanel92: TOPanel;
    OPanel97: TOPanel;
    OPanel98: TOPanel;
    OPanel103: TOPanel;
    OPanel104: TOPanel;
    OPanel109: TOPanel;
    OPanel30: TOPanel;
    OPanel31: TOPanel;
    OPanel32: TOPanel;
    OPanel34: TOPanel;
    OPanel35: TOPanel;
    OPanel36: TOPanel;
    OPanel37: TOPanel;
    OPanel38: TOPanel;
    OPanel39: TOPanel;
    OPanel41: TOPanel;
    OPanel48: TOPanel;
    C1: TODBEdit;
    ODBEdit26: TODBEdit;
    ODBEdit27: TODBEdit;
    ODBEdit28: TODBEdit;
    ODBEdit29: TODBEdit;
    ODBEdit30: TODBEdit;
    ODBEdit31: TODBEdit;
    ODBEdit32: TODBEdit;
    ODBEdit33: TODBEdit;
    ODBEdit34: TODBEdit;
    ODBEdit35: TODBEdit;
    OPanel49: TOPanel;
    OPanel50: TOPanel;
    OPanel13: TOPanel;
    OPanel15: TOPanel;
    OPanel17: TOPanel;
    OPanel7: TOPanel;
    ODBEdit7: TODBEdit;
    ODBEdit8: TODBEdit;
    ODBEdit9: TODBEdit;
    ODBEdit10: TODBEdit;
    OPanel51: TOPanel;
    OPanel52: TOPanel;
    OPanel53: TOPanel;
    OPanel54: TOPanel;
    OPanel55: TOPanel;
    OPanel9: TOPanel;
    OPanel11: TOPanel;
    OPanel12: TOPanel;
    OPanel16: TOPanel;
    OPanel56: TOPanel;
    OPanel57: TOPanel;
    OPanel58: TOPanel;
    OPanel59: TOPanel;
    ODBEdit1: TODBEdit;
    ODBEdit2: TODBEdit;
    ODBEdit3: TODBEdit;
    ODBEdit11: TODBEdit;
    OPanel60: TOPanel;
    OPanel26: TOPanel;
    OPanel33: TOPanel;
    OPanel40: TOPanel;
    OPanel18: TOPanel;
    ODBEdit4: TODBEdit;
    ODBEdit5: TODBEdit;
    ODBEdit6: TODBEdit;
    ODBEdit12: TODBEdit;
    OPanel61: TOPanel;
    OPanel62: TOPanel;
    OPanel63: TOPanel;
    OPanel64: TOPanel;
    OPanel65: TOPanel;
    OPanel66: TOPanel;
    OPanel67: TOPanel;
    OPanel105: TOPanel;
    OPanel106: TOPanel;
    OPanel107: TOPanel;
    OPanel108: TOPanel;
    OPanel99: TOPanel;
    OPanel100: TOPanel;
    OPanel101: TOPanel;
    OPanel102: TOPanel;
    OPanel93: TOPanel;
    OPanel94: TOPanel;
    OPanel95: TOPanel;
    OPanel96: TOPanel;
    ODBEdit13: TODBEdit;
    ODBEdit14: TODBEdit;
    ODBEdit15: TODBEdit;
    ODBEdit16: TODBEdit;
    OPanel68: TOPanel;
    OPanel70: TOPanel;
    OPanel72: TOPanel;
    OPanel74: TOPanel;
    OPanel76: TOPanel;
    OPanel78: TOPanel;
    OPanel79: TOPanel;
    OPanel80: TOPanel;
    OPanel81: TOPanel;
    OPanel83: TOPanel;
    OPanel85: TOPanel;
    OPanel87: TOPanel;
    ODBEdit17: TODBEdit;
    ODBEdit18: TODBEdit;
    ODBEdit19: TODBEdit;
    ODBEdit20: TODBEdit;
    ODBEdit21: TODBEdit;
    ODBEdit22: TODBEdit;
    ODBEdit23: TODBEdit;
    ODBEdit24: TODBEdit;
    OPanel89: TOPanel;
    OPanel22: TOPanel;
    OPanel23: TOPanel;
    OPanel90: TOPanel;
    OPanel91: TOPanel;
    EditOG: TODBMemo;
    OLabel1: TOLabel;
    ActionList1: TActionList;
    ActionKaydet: TAction;
    ActionYazdir: TAction;
    ActionSablonn: TAction;
    ActionKapat: TAction;
    ButtonGenel: TOBitBtn;
    TabGenel: TTabSheet;
    OPanel110: TOPanel;
    Lab7: TOPanel;
    Lab6: TOPanel;
    Lab5: TOPanel;
    Lab4: TOPanel;
    Lab2: TOPanel;
    Lab1: TOPanel;
    Lab11: TOPanel;
    Lab10: TOPanel;
    Lab9: TOPanel;
    Lab8: TOPanel;
    Lab12: TOPanel;
    OPanel135: TOPanel;
    OPanel136: TOPanel;
    Kod1: TORadioButton;
    ORadioButton2: TORadioButton;
    Kod2: TORadioButton;
    ORadioButton3: TORadioButton;
    Kod4: TORadioButton;
    ORadioButton7: TORadioButton;
    Kod5: TORadioButton;
    ORadioButton9: TORadioButton;
    Kod6: TORadioButton;
    ORadioButton11: TORadioButton;
    Kod7: TORadioButton;
    ORadioButton13: TORadioButton;
    Kod8: TORadioButton;
    ORadioButton15: TORadioButton;
    Kod9: TORadioButton;
    ORadioButton17: TORadioButton;
    Kod10: TORadioButton;
    ORadioButton19: TORadioButton;
    Kod11: TORadioButton;
    ORadioButton21: TORadioButton;
    Kod12: TORadioButton;
    ORadioButton23: TORadioButton;
    ODBMemo1: TODBMemo;
    OLabel2: TOLabel;
    Lab3: TOPanel;
    Kod3: TORadioButton;
    ORadioButton5: TORadioButton;
    DataSetGenel: TClientDataSet;
    DataSetGenelACIKLAMA: TStringField;
    DataSetGenelDURUM: TStringField;
    procedure FormCreate(Sender: TObject);
    procedure ButtonGenelClick(Sender: TObject);
    procedure ActionKapatExecute(Sender: TObject);
    procedure ActionSablonnExecute(Sender: TObject);
    procedure ActionYazdirExecute(Sender: TObject);
    procedure ActionKaydetExecute(Sender: TObject);
    procedure ButtonTibbiGecmisClick(Sender: TObject);
    procedure ButtonHastaliklarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure OBitBtn6Click(Sender: TObject);
    procedure Image5Click(Sender: TObject);
  private
    { Private declarations }
  public
     KaydetMesaji : Boolean;
     Procedure DataSetRaporAc;  
    { Public declarations }
  end;

var
  Lib_HastaTakip_FormAnemnez: TLib_HastaTakip_FormAnemnez;

implementation

uses O_ComponentConst, _Lib_Const, Lib_Macro, Lib_MacroDB, Lib_MacroReport, _Libs_Search,
  _Lib_RightCode;

{$R *.dfm}

procedure TLib_HastaTakip_FormAnemnez.FormCreate(Sender: TObject);
begin
  DataSetGenel.CreateDataSet;
end;

procedure TLib_HastaTakip_FormAnemnez.FormShow(Sender: TObject);
begin
  ButtonGenelClick(Sender);
  ActiveControl:=nil;

  DataSetOpen(DatasetKlinik,'Select * From KARTKLINIK WHERE ROWNO = '+Chr(39)+'0'+Chr(39));
  Try ImageLogo.Picture.LoadFromFile(ImagePath+'\Logo.Bmp');Except End;

  DataSetAnemnez.Edit;

  Kod1.Checked:=False;
  Kod2.Checked:=False;
  Kod3.Checked:=False;
  Kod4.Checked:=False;
  Kod5.Checked:=False;
  Kod6.Checked:=False;
  Kod7.Checked:=False;
  Kod8.Checked:=False;
  Kod9.Checked:=False;
  Kod10.Checked:=False;
  Kod11.Checked:=False;
  Kod12.Checked:=False;

  if DataSetAnemnez.FieldByName('KOD1').AsString='True' Then Kod1.Checked:=True;
  if DataSetAnemnez.FieldByName('KOD2').AsString='True' Then Kod2.Checked:=True;
  if DataSetAnemnez.FieldByName('KOD3').AsString='True' Then Kod3.Checked:=True;
  if DataSetAnemnez.FieldByName('KOD4').AsString='True' Then Kod4.Checked:=True;
  if DataSetAnemnez.FieldByName('KOD5').AsString='True' Then Kod5.Checked:=True;
  if DataSetAnemnez.FieldByName('KOD6').AsString='True' Then Kod6.Checked:=True;
  if DataSetAnemnez.FieldByName('KOD7').AsString='True' Then Kod7.Checked:=True;
  if DataSetAnemnez.FieldByName('KOD8').AsString='True' Then Kod8.Checked:=True;
  if DataSetAnemnez.FieldByName('KOD9').AsString='True' Then Kod9.Checked:=True;
  if DataSetAnemnez.FieldByName('KOD10').AsString='True' Then Kod10.Checked:=True;
  if DataSetAnemnez.FieldByName('KOD11').AsString='True' Then Kod11.Checked:=True;
  if DataSetAnemnez.FieldByName('KOD12').AsString='True' Then Kod12.Checked:=True;
end;

procedure TLib_HastaTakip_FormAnemnez.Image5Click(Sender: TObject);
begin
  DataSetAnemnez.Close;
  Close;
end;

procedure TLib_HastaTakip_FormAnemnez.ActionKapatExecute(Sender: TObject);
begin
  Close;

end;

procedure TLib_HastaTakip_FormAnemnez.ActionKaydetExecute(Sender: TObject);
begin
  if not UserRight_Update(UserID, YetkiKodAnemnez) then Exit;

  DataSetAnemnez.FieldByName('KOD1').AsString:='False';
  DataSetAnemnez.FieldByName('KOD2').AsString:='False';
  DataSetAnemnez.FieldByName('KOD3').AsString:='False';
  DataSetAnemnez.FieldByName('KOD4').AsString:='False';
  DataSetAnemnez.FieldByName('KOD5').AsString:='False';
  DataSetAnemnez.FieldByName('KOD6').AsString:='False';
  DataSetAnemnez.FieldByName('KOD7').AsString:='False';
  DataSetAnemnez.FieldByName('KOD8').AsString:='False';
  DataSetAnemnez.FieldByName('KOD9').AsString:='False';
  DataSetAnemnez.FieldByName('KOD10').AsString:='False';
  DataSetAnemnez.FieldByName('KOD11').AsString:='False';
  DataSetAnemnez.FieldByName('KOD12').AsString:='False';

  if Kod1.Checked then DataSetAnemnez.FieldByName('KOD1').AsString:='True';
  if Kod2.Checked then DataSetAnemnez.FieldByName('KOD2').AsString:='True';
  if Kod3.Checked then DataSetAnemnez.FieldByName('KOD3').AsString:='True';
  if Kod4.Checked then DataSetAnemnez.FieldByName('KOD4').AsString:='True';
  if Kod5.Checked then DataSetAnemnez.FieldByName('KOD5').AsString:='True';
  if Kod6.Checked then DataSetAnemnez.FieldByName('KOD6').AsString:='True';
  if Kod7.Checked then DataSetAnemnez.FieldByName('KOD7').AsString:='True';
  if Kod8.Checked then DataSetAnemnez.FieldByName('KOD8').AsString:='True';
  if Kod9.Checked then DataSetAnemnez.FieldByName('KOD9').AsString:='True';
  if Kod10.Checked then DataSetAnemnez.FieldByName('KOD10').AsString:='True';
  if Kod11.Checked then DataSetAnemnez.FieldByName('KOD11').AsString:='True';
  if Kod12.Checked then DataSetAnemnez.FieldByName('KOD12').AsString:='True';


  SaveTable(DataSetAnemnez);

  Lib_Macro.MacroMessage(Message_Okey,'Bilgiler baþarý ile kaydedildi...');
  DataSetAnemnez.Edit;
  KaydetMesaji:=True;

end;

procedure TLib_HastaTakip_FormAnemnez.ActionSablonnExecute(Sender: TObject);
begin
  KaydetMesaji:=False;
  DataSetRaporAc;
  YaziciSablonayari(AppHandle, ReportPath,'Anemnez.Txt',ActivePath);

end;

procedure TLib_HastaTakip_FormAnemnez.ActionYazdirExecute(Sender: TObject);
begin
  KaydetMesaji:=False;
  DataSetRaporAc;
  DirektYazdir(AppHandle, ReportPath,'Anemnez.Txt',ActivePath);
end;

Procedure TLib_HastaTakip_FormAnemnez.DataSetRaporAc;
Begin
  DataSetOpen(DataSetKartHasta,'SELECT * From KARTHASTA'
                         +' WHERE HASTA_ID = '+Chr(39)+_Lib_Const.AktifHastaID+Chr(39));

  DataSetGenel.EmptyDataSet;

  DataSetGenel.Append;
  DataSetGenel.FieldByName('ACIKLAMA').AsString:=Lab1.Caption;
  DataSetGenel.FieldByName('DURUM').AsString:='Hayýr';
  if Kod1.Checked then DataSetGenel.FieldByName('DURUM').AsString:='Evet';
  DataSetGenel.Post;

  DataSetGenel.Append;
  DataSetGenel.FieldByName('ACIKLAMA').AsString:=Lab2.Caption;
  DataSetGenel.FieldByName('DURUM').AsString:='Hayýr';
  if Kod2.Checked then DataSetGenel.FieldByName('DURUM').AsString:='Evet';
  DataSetGenel.Post;

  DataSetGenel.Append;
  DataSetGenel.FieldByName('ACIKLAMA').AsString:=Lab3.Caption;
  DataSetGenel.FieldByName('DURUM').AsString:='Hayýr';
  if Kod3.Checked then DataSetGenel.FieldByName('DURUM').AsString:='Evet';
  DataSetGenel.Post;

  DataSetGenel.Append;
  DataSetGenel.FieldByName('ACIKLAMA').AsString:=Lab4.Caption;
  DataSetGenel.FieldByName('DURUM').AsString:='Hayýr';
  if Kod4.Checked then DataSetGenel.FieldByName('DURUM').AsString:='Evet';
  DataSetGenel.Post;

  DataSetGenel.Append;
  DataSetGenel.FieldByName('ACIKLAMA').AsString:=Lab5.Caption;
  DataSetGenel.FieldByName('DURUM').AsString:='Hayýr';
  if Kod5.Checked then DataSetGenel.FieldByName('DURUM').AsString:='Evet';
  DataSetGenel.Post;

  DataSetGenel.Append;
  DataSetGenel.FieldByName('ACIKLAMA').AsString:=Lab6.Caption;
  DataSetGenel.FieldByName('DURUM').AsString:='Hayýr';
  if Kod6.Checked then DataSetGenel.FieldByName('DURUM').AsString:='Evet';
  DataSetGenel.Post;

  DataSetGenel.Append;
  DataSetGenel.FieldByName('ACIKLAMA').AsString:=Lab7.Caption;
  DataSetGenel.FieldByName('DURUM').AsString:='Hayýr';
  if Kod7.Checked then DataSetGenel.FieldByName('DURUM').AsString:='Evet';
  DataSetGenel.Post;

  DataSetGenel.Append;
  DataSetGenel.FieldByName('ACIKLAMA').AsString:=Lab8.Caption;
  DataSetGenel.FieldByName('DURUM').AsString:='Hayýr';
  if Kod8.Checked then DataSetGenel.FieldByName('DURUM').AsString:='Evet';
  DataSetGenel.Post;

  DataSetGenel.Append;
  DataSetGenel.FieldByName('ACIKLAMA').AsString:=Lab9.Caption;
  DataSetGenel.FieldByName('DURUM').AsString:='Hayýr';
  if Kod9.Checked then DataSetGenel.FieldByName('DURUM').AsString:='Evet';
  DataSetGenel.Post;

  DataSetGenel.Append;
  DataSetGenel.FieldByName('ACIKLAMA').AsString:=Lab10.Caption;
  DataSetGenel.FieldByName('DURUM').AsString:='Hayýr';
  if Kod10.Checked then DataSetGenel.FieldByName('DURUM').AsString:='Evet';
  DataSetGenel.Post;

  DataSetGenel.Append;
  DataSetGenel.FieldByName('ACIKLAMA').AsString:=Lab11.Caption;
  DataSetGenel.FieldByName('DURUM').AsString:='Hayýr';
  if Kod11.Checked then DataSetGenel.FieldByName('DURUM').AsString:='Evet';
  DataSetGenel.Post;

  DataSetGenel.Append;
  DataSetGenel.FieldByName('ACIKLAMA').AsString:=Lab12.Caption;
  DataSetGenel.FieldByName('DURUM').AsString:='Hayýr';
  if Kod12.Checked then DataSetGenel.FieldByName('DURUM').AsString:='Evet';
  DataSetGenel.Post;


  ReportDataSetDelete(ActivePath);
  XMLDataSetKaydet(DataSetKlinik, ImageLogo.Picture.Graphic, ActivePath, DataSetKartHasta,2);
  XMLDataSetKaydet(DataSetKlinik, ImageLogo.Picture.Graphic, ActivePath, DataSetGenel,3);
  XMLDataSetKaydet(DataSetKlinik, ImageLogo.Picture.Graphic, ActivePath, DataSetAnemnez,4);

End;

procedure TLib_HastaTakip_FormAnemnez.OBitBtn6Click(Sender: TObject);
begin
   HastaDetayiGoster(AktifHastaID);
end;

procedure TLib_HastaTakip_FormAnemnez.ButtonGenelClick(Sender: TObject);
begin
  PageMenu.ActivePage:=TabGenel;
  ButtonHastaliklar.MacroButtonStyle:= Macro_BsTabOff;
  ButtonTibbiGecmis.MacroButtonStyle:= Macro_BsTabOff;
  ButtonGenel.MacroButtonStyle:=Macro_BsTabOn;
end;

procedure TLib_HastaTakip_FormAnemnez.ButtonHastaliklarClick(Sender: TObject);
begin
  PageMenu.ActivePage:=TabHastaliklar;
  ButtonHastaliklar.MacroButtonStyle:= Macro_BsTabOn;
  ButtonTibbiGecmis.MacroButtonStyle:= Macro_BsTabOff;
  ButtonGenel.MacroButtonStyle:=Macro_BsTabOff;
end;

procedure TLib_HastaTakip_FormAnemnez.ButtonTibbiGecmisClick(Sender: TObject);
begin
  PageMenu.ActivePage:=TabTibbiGecmis;
  ButtonHastaliklar.MacroButtonStyle:= Macro_BsTabOff;
  ButtonTibbiGecmis.MacroButtonStyle:= Macro_BsTabOn;
  ButtonGenel.MacroButtonStyle:=Macro_BsTabOff;

end;

end.

