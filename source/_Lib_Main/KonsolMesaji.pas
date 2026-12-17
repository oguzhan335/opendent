unit KonsolMesaji;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ActnList, DB, DBClient, OBitBtn, DBCtrls, ODBtext, StdCtrls, OLabel,
  ExtCtrls, OPanel;

type
  TFormKonsolMesaj = class(TForm)
    DataSource: TDataSource;
    DataSet: TClientDataSet;
    OPanel7: TOPanel;
    OPanel8: TOPanel;
    OPanel9: TOPanel;
    OPanel1: TOPanel;
    OBitBtn1: TOBitBtn;
    ActionList1: TActionList;
    ActionTamam: TAction;
    OLabel1: TOLabel;
    OLabel2: TOLabel;
    ODBtext2: TODBtext;
    ODBtext3: TODBtext;
    OLabel3: TOLabel;
    OLabel4: TOLabel;
    ODBtext5: TODBtext;
    ODBtext6: TODBtext;
    OPanel11: TOPanel;
    OPanel2: TOPanel;
    OPanel3: TOPanel;
    DBText1: TDBText;
    procedure OBitBtn1Click(Sender: TObject);
    procedure ActionTamamExecute(Sender: TObject);
  private
    { Private declarations }
  public
    AktifRowNo : String;
    { Public declarations }
  end;

var
  FormKonsolMesaj: TFormKonsolMesaj;

implementation

uses Lib_MacroDB;

{$R *.dfm}

procedure TFormKonsolMesaj.ActionTamamExecute(Sender: TObject);
begin
  SendSQL('Update KULLANICIMESAJLARI SET OKUNDU = '+Chr(39)+'True'+Chr(39)
            +' Where ROWNO = '+Chr(39)+DataSet.FieldByName('ROWNO').AsString+Chr(39));
  Close;
end;

procedure TFormKonsolMesaj.OBitBtn1Click(Sender: TObject);
begin
  ActionTamamExecute(Self);
end;

end.
