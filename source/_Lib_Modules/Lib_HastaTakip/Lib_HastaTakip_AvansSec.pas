unit Lib_HastaTakip_AvansSec;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, Grids, DBGrids, ODBGrid, OBitBtn, StdCtrls, OLabel, ExtCtrls, Oimage,
  OPanel, ActnList, DB, DBClient;

type
  TLib_HastaTakip_FormAvansSec = class(TOForm)
    DataSource: TDataSource;
    DataSet: TClientDataSet;
    DataSetSecim: TClientDataSet;
    ActionList1: TActionList;
    ActionKapat: TAction;
    ActionTamam: TAction;
    OPanel27: TOPanel;
    OPanel44: TOPanel;
    ImageNo: TOimage;
    OLabel16: TOLabel;
    OLabel17: TOLabel;
    ImageOkey: TOimage;
    OPanel1: TOPanel;
    ButtonSMS: TOBitBtn;
    OBitBtn2: TOBitBtn;
    OPanel2: TOPanel;
    OPanel4: TOPanel;
    GridOdeme: TODBGrid;
    procedure GridOdemeDblClick(Sender: TObject);
    procedure ActionTamamExecute(Sender: TObject);
    procedure ActionKapatExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    KapanisModu : String;
    { Public declarations }
  end;

var
  Lib_HastaTakip_FormAvansSec: TLib_HastaTakip_FormAvansSec;

implementation

uses Lib_MacroDB, _Lib_Const;

{$R *.dfm}

procedure TLib_HastaTakip_FormAvansSec.ActionKapatExecute(Sender: TObject);
begin
  KapanisModu:='Iptal';
  Close;
end;

procedure TLib_HastaTakip_FormAvansSec.ActionTamamExecute(Sender: TObject);
begin
  Lib_MacroDB.DataSetOpen(DataSetSecim,'Select * From CARIHAREKET Where ROWNO = '+Chr(39)+DataSet.FieldByName('_ROWNO').AsString+Chr(39));
  DataSetSecim.First;
  KapanisModu:='Tamam';
  Close;
end;

procedure TLib_HastaTakip_FormAvansSec.FormShow(Sender: TObject);
begin
  DataSet.Filtered:=False;
  DataSet.Filter:='_ADVANCE_STATUS = '+Chr(39)+'True'+Chr(39);
  DataSet.Filtered:=True;
end;

procedure TLib_HastaTakip_FormAvansSec.GridOdemeDblClick(Sender: TObject);
begin
  ActionTamamExecute(Self);
end;

end.
