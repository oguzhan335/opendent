unit Kurlar;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, ActnList, DB, DBClient, StdCtrls, Mask, ODBEdit, DBCtrls, ODBtext,
  OLabel, OBitBtn, ExtCtrls, OPanel;

type
  TFormKur = class(TOForm)
    OPanel1: TOPanel;
    OPanel2: TOPanel;
    OBitBtn1: TOBitBtn;
    OBitBtn2: TOBitBtn;
    OBitBtn3: TOBitBtn;
    DataSource: TDataSource;
    DataSetKur: TClientDataSet;
    Edit1: TEdit;
    OPanel7: TOPanel;
    OLabel1: TOLabel;
    ODBtext1: TODBtext;
    OPanel4: TOPanel;
    ODBEdit2: TODBEdit;
    OPanel5: TOPanel;
    ODBEdit3: TODBEdit;
    OPanel6: TOPanel;
    ODBEdit4: TODBEdit;
    OPanel3: TOPanel;
    ODBEdit1: TODBEdit;
    OPanel8: TOPanel;
    OPanel9: TOPanel;
    OPanel10: TOPanel;
    OPanel11: TOPanel;
    OPanel12: TOPanel;
    ActionList1: TActionList;
    ActionKaydet: TAction;
    ActionKapat: TAction;
    procedure ActionKapatExecute(Sender: TObject);
    procedure ActionKaydetExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure OBitBtn3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormKur: TFormKur;

implementation

uses Lib_MacroDB, Lib_Macro, _Lib_Const;

{$R *.dfm}

procedure TFormKur.FormShow(Sender: TObject);
begin
   DataSetOpen(DataSetKur,'Select * From KUR WHERE ROWNO = '+Chr(39)+'0'+Chr(39));
   ActiveControl:=Edit1;
end;

procedure TFormKur.OBitBtn3Click(Sender: TObject);
begin
   Lib_Macro.MacroMessage(Message_Okey,'Yeni Versiyonda Eklenecektir.##Ücretsiz Olarak Güncelleyebilirsiniz.');
end;

procedure TFormKur.ActionKapatExecute(Sender: TObject);
begin
  close;
end;

procedure TFormKur.ActionKaydetExecute(Sender: TObject);
begin
  DataSetKur.Edit;
  DataSetKur.FieldByName('ROWNO').AsString:='0';
  DataSetKur.Post;
  SaveTable(DataSetKur);
  Begin
    Lib_Macro.MacroMessage(Message_Okey,'Ýþlem Baþarý Ýle Gerçekleþtirildi...');
    Close;
  End;
end;

end.
