unit Lib_Tedavi_DisNotlari;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, ExtCtrls, OPanel, OBitBtn, StdCtrls, Mask, DBCtrls, ODBEdit, OLabel,
  Grids, DBGrids, ODBGrid, DB, DBClient, ActnList;

type
  TLib_Tedavi_Form_DisNotlari = class(TOForm)
    DataSourceDisNotlari: TDataSource;
    DataSetDisNotlari: TClientDataSet;
    ActionList1: TActionList;
    ActionKapat: TAction;
    ActionYeni: TAction;
    ActionDetay: TAction;
    ActionSil: TAction;
    OPanel2: TOPanel;
    OPanel6: TOPanel;
    PanelDisbilgisi: TOPanel;
    OPanel4: TOPanel;
    OPanel32: TOPanel;
    OBitBtn65: TOBitBtn;
    OBitBtn66: TOBitBtn;
    OBitBtn67: TOBitBtn;
    ButtonKapa: TOBitBtn;
    Image1: TImage;
    Image2: TImage;
    OPanel3: TOPanel;
    OPanel20: TOPanel;
    GridPlan: TODBGrid;
    OPanel10: TOPanel;
    OLabel4: TOLabel;
    LabelDisNo: TOLabel;
    OPanel1: TOPanel;
    procedure GridPlanKeyPress(Sender: TObject; var Key: Char);
    procedure GridPlanDblClick(Sender: TObject);
    procedure ActionSilExecute(Sender: TObject);
    procedure ActionDetayExecute(Sender: TObject);
    procedure ActionYeniExecute(Sender: TObject);
    procedure ActionKapatExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    Procedure VeriAc;  
    { Public declarations }
  end;

var
  Lib_Tedavi_Form_DisNotlari: TLib_Tedavi_Form_DisNotlari;

implementation

uses Lib_MacroDB, _Lib_Const, Lib_Macro, Lib_Tedavi_DisNotu;

{$R *.dfm}

Procedure TLib_Tedavi_Form_DisNotlari.VeriAc;
Begin
  DataSetOpen(DataSetDisNotlari,'Select * From DISNOTLARI Where '+
                  'HASTAID = '+Chr(39)+AktifHastaID+Chr(39)+
                  ' AND DISNO = '+Chr(39)+LabelDisNo.Caption+Chr(39)+
                  ' Order By TARIH Desc');
end;


procedure TLib_Tedavi_Form_DisNotlari.ActionDetayExecute(Sender: TObject);
 Var
  Tamam:Boolean;
  ActiveRowNo:String;
begin
   If DataSetDisNotlari.RecordCount=0 Then Exit;
   
   Lib_Tedavi_Form_DisNotu:=TLib_Tedavi_Form_DisNotu.Create(Application);
   Try
     ActiveRowNo:=DataSetDisNotlari.FieldByName('ROWNO').AsString;
     DataSetOpen(Lib_Tedavi_Form_DisNotu.DataSet,'Select * From DISNOTLARI Where ROWNO = '+Chr(39)+ActiveRowNo+Chr(39));
     DataSetOpen(Lib_Tedavi_Form_DisNotu.DataSetDoktor,'Select * from KARTDOKTOR Where CARI_ID = '+Chr(39)+Lib_Tedavi_Form_DisNotu.DataSet.FieldByName('DOKTORID').AsString+Chr(39));
     Lib_Tedavi_Form_DisNotu.LabelDoktor.Text:=Lib_Tedavi_Form_DisNotu.DataSetDoktor.FieldByName('UNVANI').AsString;
     Lib_Tedavi_Form_DisNotu.DataSet.Edit;
     Lib_Tedavi_Form_DisNotu.ShowModal;
     Tamam:=False;
     if Lib_Tedavi_Form_DisNotu.KapanisModu='Tamam' then Tamam:=True;

   finally
     Lib_Tedavi_Form_DisNotu.Free;
   end;

   if Tamam then
   Begin
     VeriAc;
     ActiveControl:=GridPlan;
     DataSetDisNotlari.Locate('ROWNO',ActiveRowNo,[]);
   end;


end;

procedure TLib_Tedavi_Form_DisNotlari.ActionKapatExecute(Sender: TObject);
begin
  Close;
end;

procedure TLib_Tedavi_Form_DisNotlari.ActionSilExecute(Sender: TObject);
begin
  if Lib_Macro.MacroMessage(Message_Question,'Kaydý silmek istediðinizden emin misiniz ?') then
  Begin
    DataSetDisNotlari.Delete;
    SaveTable(DataSetDisNotlari);
  end;
end;

procedure TLib_Tedavi_Form_DisNotlari.ActionYeniExecute(Sender: TObject);
 Var
  Tamam:Boolean;
  ActiveRowNo:String;
begin
   Lib_Tedavi_Form_DisNotu:=TLib_Tedavi_Form_DisNotu.Create(Application);
   Try
     DataSetOpen(Lib_Tedavi_Form_DisNotu.DataSet,'Select * From DISNOTLARI Where ROWNO = '+Chr(39)+'0'+Chr(39));
     Lib_Tedavi_Form_DisNotu.DataSet.Insert;
     ActiveRowNo:=NewRowNo;
     Lib_Tedavi_Form_DisNotu.DataSet.FieldByName('ROWNO').AsString:=ActiveRowNo;
     Lib_Tedavi_Form_DisNotu.DataSet.FieldByName('HASTAID').AsString:=AktifHastaID;
     Lib_Tedavi_Form_DisNotu.DataSet.FieldByName('DISNO').AsString:=LabelDisNo.Caption;
     Lib_Tedavi_Form_DisNotu.DataSet.FieldByName('TARIH').AsString:=DateToStr(Date);
     Lib_Tedavi_Form_DisNotu.DataSet.FieldByName('TARIH').AsString:=DateToStr(Date);
     Lib_Tedavi_Form_DisNotu.DataSet.FieldByName('KAYITTARIHI').AsString:=DateToStr(Date);
     Lib_Tedavi_Form_DisNotu.DataSet.FieldByName('KAYDEDEN').AsString:=UserName;
     Lib_Tedavi_Form_DisNotu.ShowModal;
     Tamam:=False;
     if Lib_Tedavi_Form_DisNotu.KapanisModu='Tamam' then Tamam:=True;

   finally
     Lib_Tedavi_Form_DisNotu.Free;
   end;

   if Tamam then
   Begin
     VeriAc;
     ActiveControl:=GridPlan;
     DataSetDisNotlari.Locate('ROWNO',ActiveRowNo,[]);
   end;

end;

procedure TLib_Tedavi_Form_DisNotlari.FormShow(Sender: TObject);
begin
  VeriAc;

end;

procedure TLib_Tedavi_Form_DisNotlari.GridPlanDblClick(Sender: TObject);
begin
  ActionDetayExecute(Self);
end;

procedure TLib_Tedavi_Form_DisNotlari.GridPlanKeyPress(Sender: TObject; var Key: Char);
begin
  if Key=Chr(13) then ActionDetayExecute(Self);

end;

end.
