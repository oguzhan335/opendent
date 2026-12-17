unit ActiveMoneyChange;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, OForms,
  DBCtrls, ActnList, OBitBtn, OCombo, ODBCombo, OLabel, ExtCtrls, Oimage, OPanel;

type
  TFormAktifParaBirimiDegistir = class(TOForm)
    OPanel1: TOPanel;
    OPanel2: TOPanel;
    OBitBtn1: TOBitBtn;
    OPanel7: TOPanel;
    OPanel8: TOPanel;
    ActionList1: TActionList;
    Tamam: TAction;
    OPanel3: TOPanel;
    CBrim: TODBCombo;
    OLabel1: TOLabel;
    OPanel5: TOPanel;
    OPanel6: TOPanel;
    OLabel2: TOLabel;
    OPanel10: TOPanel;
    OPanel11: TOPanel;
    OLabel3: TOLabel;
    OPanel13: TOPanel;
    Oimage1: TOimage;
    Oimage2: TOimage;
    CFormat: TOCombo;
    CDil: TOCombo;
    procedure TamamExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormAktifParaBirimiDegistir: TFormAktifParaBirimiDegistir;

implementation

uses Lib_MacroDB, Lib_Macro, ScreenClient, _Lib_Const, DataSets;

{$R *.dfm}

procedure TFormAktifParaBirimiDegistir.TamamExecute(Sender: TObject);
begin
   if Trim(CBrim.Text)='' then
   Begin
     Lib_Macro.MacroMessage(Message_Attention,'Lütfen para birimi seçiniz !');
     Exit;
   end;

   FormData.DataSetKur.Edit;
   FormData.DataSetKur.FieldByName('ROWNO').AsString:='0';
   FormData.DataSetKur.Post;
   SaveTable(FormData.DataSetKur);
   Close;
end;

end.
