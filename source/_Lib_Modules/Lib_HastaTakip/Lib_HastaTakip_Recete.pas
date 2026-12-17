unit Lib_HastaTakip_Recete;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, ActnList, DB, DBClient, StdCtrls, DBCtrls, ODBCombo, Grids, DBGrids,
  ODBGrid, Oimage, ODBMemo, Mask, ODBEdit, OLabel, ExtCtrls, OBitBtn, ComCtrls,
  OPanel, OEdit, ODBtext;

type
  TLib_HastaTakip_FormRecete = class(TOForm)
    OPanel1: TOPanel;
    DataSourceRecete: TDataSource;
    DataSetReport: TClientDataSet;
    DataSetRecete: TClientDataSet;
    PageMenu: TPageControl;
    TabMenu: TTabSheet;
    TabKayit: TTabSheet;
    ActionList1: TActionList;
    ActionYeni: TAction;
    ActionDuzelt: TAction;
    ActionSil: TAction;
    ActionYazdir: TAction;
    ActionSablon: TAction;
    ActionKapat: TAction;
    ActionKaydet: TAction;
    DataSetKartHasta: TClientDataSet;
    DataSetKlinik: TClientDataSet;
    DataSetDoktor: TClientDataSet;
    OPanel34: TOPanel;
    OPanel19: TOPanel;
    OBitBtn4: TOBitBtn;
    ImageLogo: TImage;
    OPanel12: TOPanel;
    OPanel22: TOPanel;
    OPanel32: TOPanel;
    OPanel23: TOPanel;
    OPanel30: TOPanel;
    OPanel69: TOPanel;
    OPanel70: TOPanel;
    OPanel71: TOPanel;
    OPanel72: TOPanel;
    OPanel73: TOPanel;
    OPanel74: TOPanel;
    OPanel39: TOPanel;
    OPanel40: TOPanel;
    Edit1: TODBEdit;
    OPanel41: TOPanel;
    ODBEdit12: TODBEdit;
    OPanel42: TOPanel;
    ODBEdit13: TODBEdit;
    OPanel43: TOPanel;
    ODBEdit14: TODBEdit;
    OPanel44: TOPanel;
    ODBEdit15: TODBEdit;
    OPanel75: TOPanel;
    OPanel76: TOPanel;
    OPanel37: TOPanel;
    OPanel45: TOPanel;
    ODBCombo29: TODBCombo;
    OPanel46: TOPanel;
    ODBCombo26: TODBCombo;
    OPanel47: TOPanel;
    ODBCombo23: TODBCombo;
    OPanel48: TOPanel;
    ODBCombo20: TODBCombo;
    OPanel49: TOPanel;
    ODBCombo18: TODBCombo;
    OPanel33: TOPanel;
    OPanel50: TOPanel;
    ODBCombo30: TODBCombo;
    OPanel51: TOPanel;
    ODBCombo27: TODBCombo;
    OPanel52: TOPanel;
    ODBCombo24: TODBCombo;
    OPanel53: TOPanel;
    ODBCombo21: TODBCombo;
    OPanel54: TOPanel;
    ODBCombo17: TODBCombo;
    OPanel55: TOPanel;
    OPanel56: TOPanel;
    ODBEdit21: TODBEdit;
    ODBCombo31: TODBCombo;
    OPanel66: TOPanel;
    OPanel58: TOPanel;
    ODBEdit20: TODBEdit;
    ODBCombo28: TODBCombo;
    OPanel65: TOPanel;
    OPanel59: TOPanel;
    ODBEdit19: TODBEdit;
    ODBCombo25: TODBCombo;
    OPanel64: TOPanel;
    OPanel60: TOPanel;
    ODBEdit18: TODBEdit;
    ODBCombo22: TODBCombo;
    OPanel63: TOPanel;
    OPanel61: TOPanel;
    ODBEdit17: TODBEdit;
    ODBCombo16: TODBCombo;
    OPanel62: TOPanel;
    OPanel67: TOPanel;
    OPanel68: TOPanel;
    OPanel77: TOPanel;
    OPanel11: TOPanel;
    OPanel15: TOPanel;
    OPanel18: TOPanel;
    OPanel20: TOPanel;
    ODBMemo2: TODBMemo;
    OPanel24: TOPanel;
    OPanel27: TOPanel;
    ODBEdit16: TODBEdit;
    OLabel4: TOLabel;
    OLabel10: TOLabel;
    EditDoktor: TOEdit;
    ButtonDoktorSec: TOBitBtn;
    OPanel35: TOPanel;
    Panel3: TPanel;
    OLabel3: TOLabel;
    HastaAdi: TOLabel;
    OPanel5: TOPanel;
    OPanel3: TOPanel;
    OPanel13: TOPanel;
    OPanel21: TOPanel;
    OLabel9: TOLabel;
    OPanel7: TOPanel;
    OPanel14: TOPanel;
    OPanel57: TOPanel;
    Oimage39: TOimage;
    Oimage27: TOimage;
    Oimage38: TOimage;
    OPanel2: TOPanel;
    OPanel9: TOPanel;
    ODBGrid1: TODBGrid;
    OPanel31: TOPanel;
    OLabel17: TOLabel;
    OPanel8: TOPanel;
    ButtonYeni: TOBitBtn;
    Image1: TImage;
    ButtonSil: TOBitBtn;
    Image2: TImage;
    ButtonYazdir: TOBitBtn;
    Image5: TImage;
    ButtonSablon: TOBitBtn;
    Image4: TImage;
    OBitBtn1: TOBitBtn;
    Image7: TImage;
    Image8: TImage;
    OBitBtn3: TOBitBtn;
    Image3: TImage;
    OPanel89: TOPanel;
    OPanel6: TOPanel;
    OPanel10: TOPanel;
    ODBtext1: TODBtext;
    OLabel11: TOLabel;
    ODBtext2: TODBtext;
    OPanel38: TOPanel;
    OPanel78: TOPanel;
    Edit1111: TODBEdit;
    ODBEdit2: TODBEdit;
    ODBEdit3: TODBEdit;
    ODBEdit4: TODBEdit;
    ODBEdit5: TODBEdit;
    OPanel79: TOPanel;
    OPanel80: TOPanel;
    OPanel81: TOPanel;
    OPanel82: TOPanel;
    ODBEdit1: TODBEdit;
    ODBEdit6: TODBEdit;
    ODBEdit22: TODBEdit;
    ODBEdit23: TODBEdit;
    ODBEdit24: TODBEdit;
    ODBEdit25: TODBEdit;
    ODBEdit26: TODBEdit;
    ODBEdit27: TODBEdit;
    ODBEdit28: TODBEdit;
    ODBEdit29: TODBEdit;
    ODBEdit7: TODBEdit;
    ODBEdit8: TODBEdit;
    ODBEdit9: TODBEdit;
    ODBEdit10: TODBEdit;
    ODBEdit11: TODBEdit;
    ODBEdit30: TODBEdit;
    ODBEdit31: TODBEdit;
    ODBEdit32: TODBEdit;
    ODBEdit33: TODBEdit;
    ODBEdit34: TODBEdit;
    OPanel83: TOPanel;
    OLabel8: TOLabel;
    OLabel12: TOLabel;
    OLabel13: TOLabel;
    OLabel14: TOLabel;
    OLabel15: TOLabel;
    OPanel4: TOPanel;
    OPanel26: TOPanel;
    OLabel1: TOLabel;
    ODBMemo1: TODBMemo;
    OPanel29: TOPanel;
    ButtonIptal: TOBitBtn;
    OBitBtn2: TOBitBtn;
    OPanel16: TOPanel;
    DataSet_Yazici: TClientDataSet;
    DataSet_Yazici_RECORD_NO: TStringField;
    procedure OEdit1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure ButtonDoktorSecClick(Sender: TObject);
    procedure OBitBtn4Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ActionDuzeltExecute(Sender: TObject);
    procedure OBitBtn2Click(Sender: TObject);
    procedure ActionKaydetExecute(Sender: TObject);
    procedure ActionKapatExecute(Sender: TObject);
    procedure ActionSablonExecute(Sender: TObject);
    procedure ActionYazdirExecute(Sender: TObject);
    procedure ActionSilExecute(Sender: TObject);
    procedure ActionYeniExecute(Sender: TObject);
    procedure OBitBtn1Click(Sender: TObject);
    procedure ODBEdit6KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Lib_HastaTakip_FormRecete: TLib_HastaTakip_FormRecete;

implementation

uses Lib_MacroDB, Lib_Macro, Lib_MacroReport, _Libs_Search,
  _Lib_Const, _Lib_RightCode;

{$R *.dfm}

procedure TLib_HastaTakip_FormRecete.ActionDuzeltExecute(Sender: TObject);
begin
   if DataSetRecete.RecordCount=0 then Exit;
   If PageMenu.ActivePage=TabKayit Then Exit;


   PageMenu.ActivePage:=TabKayit;
   EditDoktor.Text:=DataSetRecete.FieldByName('DOKTOR').AsString;
   DataSetRecete.Edit;
   Lib_HastaTakip_FormRecete.ActiveControl:=Edit1;
   KayitModu:='Edit';


end;

procedure TLib_HastaTakip_FormRecete.ActionKapatExecute(Sender: TObject);
begin
  If PageMenu.ActivePage=TabMenu Then
  Begin
    DataSetRecete.Close;
    Close;
  end;

  If PageMenu.ActivePage=TabKayit Then
  Begin
    DataSetRecete.Cancel;
    PageMenu.ActivePage:=TabMenu;
  end;

end;

procedure TLib_HastaTakip_FormRecete.ActionKaydetExecute(Sender: TObject);
 Var
   RowNumarasi : String;
begin
   If KayitModu = 'Edit' Then if not UserRight_Update(UserID, YetkiKodRecete) then Exit;
   if KayitModu = 'Insert' Then if not UserRight_Insert(UserID, YetkiKodRecete) then Exit;

   If DataSetRecete.FieldByName('TARIH').AsString='' Then
   Begin
     Lib_Macro.MacroMessage(Message_Attention,'Tarihbilgisini Boþ Giremessiniz!');
     Exit;
   End;
   RowNumarasi:=NewRowNo;
   If DataSetRecete.FieldByName('ROWNO').AsString='' Then DataSetRecete.FieldByName('ROWNO').AsString:=RowNumarasi;
   If DataSetRecete.FieldByName('ROWNO').AsString<>'' Then RowNumarasi:=DataSetRecete.FieldByName('ROWNO').AsString;
   DataSetRecete.FieldByName('HASTA_ID').AsString:=AktifHastaID;
   DataSetRecete.FieldByName('SILINDI').AsString:='False';
   DataSetRecete.Post;
   SaveTable(DataSetRecete);
   If DataSetRecete.RecordCount>0 Then
   Begin
     DataSetRecete.First;
     If not (DataSetRecete.FieldByName('ROWNO').AsString=RowNumarasi) Then
     Repeat
        DataSetRecete.Next;
     Until (DataSetRecete.FieldByName('ROWNO').AsString=RowNumarasi) or DataSetRecete.Eof;
   End;
   PageMenu.ActivePage:=TabMenu;
end;

procedure TLib_HastaTakip_FormRecete.ActionSablonExecute(Sender: TObject);
begin
   If PageMenu.ActivePage=TabKayit Then Exit;
   DataSetOpen(DataSetKartHasta,'SELECT * From KARTHASTA'
                         +' WHERE HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39));

   ReportDataSetDelete(ActivePath);
   XMLDataSetKaydet(DataSetKlinik, ImageLogo.Picture.Graphic, ActivePath, DataSetKartHasta,3);
   DataSetOpen(DataSetReport,'SELECT * From RECETE Where ROWNO = '
                +Chr(39)+DataSetRecete.FieldByName('ROWNO').AsString+Chr(39));
   XMLDataSetKaydet(DataSetKlinik, ImageLogo.Picture.Graphic, ActivePath, DataSetReport,4);
   DataSetReport.Close;
   YaziciSablonayari(AppHandle, ReportPath,'Recete.Txt',ActivePath);
end;

procedure TLib_HastaTakip_FormRecete.ActionSilExecute(Sender: TObject);
begin
   If PageMenu.ActivePage=TabKayit Then Exit;
   if not UserRight_Delete(UserID, YetkiKodRecete) then Exit;
   DeleteTable(DataSetRecete);
end;

procedure TLib_HastaTakip_FormRecete.ActionYazdirExecute(Sender: TObject);
begin
   If PageMenu.ActivePage=TabKayit Then Exit;
   DataSetOpen(DataSetKartHasta,'SELECT * From KARTHASTA'
                         +' WHERE HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39));

   ReportDataSetDelete(ActivePath);
   XMLDataSetKaydet(DataSetKlinik, ImageLogo.Picture.Graphic, ActivePath, DataSetKartHasta,3);
   DataSetOpen(DataSetReport,'SELECT * From RECETE Where ROWNO = '
                +Chr(39)+DataSetRecete.FieldByName('ROWNO').AsString+Chr(39));
   XMLDataSetKaydet(DataSetKlinik, ImageLogo.Picture.Graphic, ActivePath, DataSetReport,4);
   DataSetReport.Close;
   DirektYazdir(AppHandle, ReportPath, 'Recete.Txt',ActivePath);
end;

procedure TLib_HastaTakip_FormRecete.ActionYeniExecute(Sender: TObject);
begin
   If PageMenu.ActivePage=TabKayit Then Exit;

   if not UserRight_Insert(UserID, YetkiKodRecete) then Exit;

   PageMenu.ActivePage:=TabKayit;
   KayitModu:='Insert';
   DataSetRecete.Cancel;
   DataSetRecete.Insert;
   DataSetRecete.FieldByName('ROWNO').AsString:=NewRowNo;
   DataSetRecete.FieldByName('TARIH').AsString:=DateToStr(Date);
   Lib_HastaTakip_FormRecete.ActiveControl:=Edit1;
end;

procedure TLib_HastaTakip_FormRecete.ButtonDoktorSecClick(Sender: TObject);
begin
   if DoktorBul(DataSetDoktor,AktifSube_ID) then
   Begin
      DataSetRecete.FieldByName('DOKTOR').AsString:=DataSetDoktor.FieldByName('UNVANI').AsString;
      EditDoktor.Text:=DataSetDoktor.FieldByName('UNVANI').AsString;
   end;

end;

procedure TLib_HastaTakip_FormRecete.FormShow(Sender: TObject);
begin
  PageMenu.ActivePage:=TabMenu;
end;

procedure TLib_HastaTakip_FormRecete.OBitBtn1Click(Sender: TObject);
begin
  DataSetRecete.Close;
  Close;
end;

procedure TLib_HastaTakip_FormRecete.OBitBtn2Click(Sender: TObject);
begin
  ActionKapatExecute(Self);
end;

procedure TLib_HastaTakip_FormRecete.OBitBtn4Click(Sender: TObject);
begin
   HastaDetayiGoster(AktifHastaID);
end;

procedure TLib_HastaTakip_FormRecete.ODBEdit6KeyPress(Sender: TObject; var Key: Char);
begin
If Key=Chr(13) Then
Begin
  Perform(WM_NEXTDLGCTL,0,0);
  Key:=Chr(0);
End;
end;

procedure TLib_HastaTakip_FormRecete.OEdit1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
If Key=32 Then
Begin
  ButtonDoktorSecClick(Self);
end;
end;

end.
