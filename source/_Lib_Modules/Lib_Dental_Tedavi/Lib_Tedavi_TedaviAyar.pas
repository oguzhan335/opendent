unit Lib_Tedavi_TedaviAyar;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, ActnList, XPStyleActnCtrls, ActnMan, ExtCtrls, OBitBtn, OPanel,
  AdvOfficeButtons, StdCtrls, OMemo, OCheckBoxNoTab, DB, DBClient, Oimage,
  ODBCombo;

type
  TLib_Tedavi_Form_TedaviAyar = class(TOForm)
    OPanel1: TOPanel;
    OPanel2: TOPanel;
    ActionManager1: TActionManager;
    F2: TAction;
    Esc: TAction;
    HastaKartlariKaydet: TOBitBtn;
    OBitBtn1: TOBitBtn;
    MemoAyar: TOMemo;
    OPanel3: TOPanel;
    OPanel11: TOPanel;
    DataSet: TClientDataSet;
    T6: TOPanel;
    OPanel5: TOPanel;
    ODBCombo1: TODBCombo;
    T4: TOPanel;
    OPanel7: TOPanel;
    T2: TOPanel;
    OPanel9: TOPanel;
    T1: TOPanel;
    OPanel12: TOPanel;
    CheckTedaviTutarlari: TOCheckBoxNoTab;
    Oimage2: TOimage;
    Oimage3: TOimage;
    Oimage4: TOimage;
    C1: TOCheckBoxNoTab;
    C5: TOCheckBoxNoTab;
    T3: TOPanel;
    Oimage5: TOimage;
    C2: TOCheckBoxNoTab;
    OPanel14: TOPanel;
    DataSource: TDataSource;
    Edit1: TEdit;
    T5: TOPanel;
    Oimage6: TOimage;
    C4: TOCheckBoxNoTab;
    OPanel16: TOPanel;
    procedure F2Execute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure EscExecute(Sender: TObject);
  private
    { Private declarations }
  public
    _Mod : String;
    TedaviTutarlariGizle : Boolean;  
    { Public declarations }
  end;

var
  Lib_Tedavi_Form_TedaviAyar: TLib_Tedavi_Form_TedaviAyar;

implementation

uses _Lib_Const, Lib_MacroDB;

{$R *.dfm}

procedure TLib_Tedavi_Form_TedaviAyar.EscExecute(Sender: TObject);
begin
  Close;
end;

procedure TLib_Tedavi_Form_TedaviAyar.F2Execute(Sender: TObject);
begin
   DataSet.Edit;
   DataSet.FieldByName('C1').AsString:='False';
   DataSet.FieldByName('C2').AsString:='False';
   DataSet.FieldByName('C3').AsString:='False';
   DataSet.FieldByName('C4').AsString:='False';
   DataSet.FieldByName('C5').AsString:='False';
   If C1.Checked Then DataSet.FieldByName('C1').AsString:='True';
   If C2.Checked Then DataSet.FieldByName('C2').AsString:='True';
   If C4.Checked Then DataSet.FieldByName('C4').AsString:='True';
   If C5.Checked Then DataSet.FieldByName('C5').AsString:='True';
   DataSet.Post;

   SaveTable(DataSet);
   
   If CheckTedaviTutarlari.Checked Then Begin MemoAyar.Text:='1';TedaviTutarlariGizle:=True;End;
   If not CheckTedaviTutarlari.Checked Then Begin MemoAyar.Text:='0';TedaviTutarlariGizle:=False;End;
   MemoAyar.Lines.SaveToFile(ActivePath+'\Tedavi.ini');
   Close;
end;

procedure TLib_Tedavi_Form_TedaviAyar.FormShow(Sender: TObject);
begin
 if Self._Mod='A' then
 Begin
   T1.Visible:=False;
   Self.Height:=Self.Height-25;
 end;
 if Self._Mod='G' then
 Begin
   T2.Visible:=False;
   T3.Visible:=False;
   T4.Visible:=False;
   T5.Visible:=False;
   T6.Visible:=False;
   Self.Height:=Self.Height-25*5;
 end;

 Self.FormYerlestir;

 Lib_MacroDB.DataSetOpen(DataSet,'Select * From TEDAVI_AYAR Where ROWNO = '+Chr(39)+'1'+Chr(39));
 if DataSet.RecordCount=0 then
 Begin
   DataSet.Append;
   DataSet.FieldByName('ROWNO').AsString:='1';
   DataSet.FieldByName('ACILIS_EKRANI').AsString:='Tedavi';
   DataSet.Post;
 end else
 Begin
   If Trim(DataSet.FieldByName('ACILIS_EKRANI').AsString)='' Then
   Begin
     DataSet.Edit;
     DataSet.FieldByName('ACILIS_EKRANI').AsString:='Tedavi';
     DataSet.Post;
   end;
   If Trim(DataSet.FieldByName('C1').AsString)='True' Then C1.Checked:=True;
   If Trim(DataSet.FieldByName('C2').AsString)='True' Then C2.Checked:=True;
   If Trim(DataSet.FieldByName('C4').AsString)='True' Then C4.Checked:=True;
   If Trim(DataSet.FieldByName('C5').AsString)='True' Then C5.Checked:=True;
 end;
 Lib_MacroDB.SaveTable_NoCursor(DataSet);
 Lib_MacroDB.DataSetOpen(DataSet,'Select * From TEDAVI_AYAR Where ROWNO = '+Chr(39)+'1'+Chr(39));
 
 CheckTedaviTutarlari.Checked:=False;
 TedaviTutarlariGizle:=False;
 Try
   MemoAyar.Lines.LoadFromFile(ActivePath+'\Tedavi.ini');
   If MemoAyar.Text='1' Then
   Begin
     CheckTedaviTutarlari.Checked:=True;
     TedaviTutarlariGizle:=True;
   End else
 Except
   CheckTedaviTutarlari.Checked:=False;
   TedaviTutarlariGizle:=False;
 End;

end;

end.
