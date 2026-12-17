unit Lib_Tedavi_Calistir;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, ShellApi, ActnList, OBitBtn, ExtCtrls, OPanel, StdCtrls, Mask, ODBEdit,
  OEdit;

type
  TLib_Tedavi_Form_Calistir = class(TOForm)
    OPanel1: TOPanel;
    OPanel2: TOPanel;
    OPanel3: TOPanel;
    OPanel4: TOPanel;
    OBitBtn1: TOBitBtn;
    OBitBtn2: TOBitBtn;
    ActionList1: TActionList;
    ActionTamam: TAction;
    ActionKapat: TAction;
    OPanel16: TOPanel;
    OPanel14: TOPanel;
    List: TListBox;
    EditAdi: TOEdit;
    procedure ActionTamamExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ActionKapatExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Lib_Tedavi_Form_Calistir: TLib_Tedavi_Form_Calistir;

implementation

uses _Lib_Const;

{$R *.dfm}

procedure TLib_Tedavi_Form_Calistir.ActionKapatExecute(Sender: TObject);
begin
   Close;
end;

procedure TLib_Tedavi_Form_Calistir.ActionTamamExecute(Sender: TObject);
begin
  List.Items.Clear;
  List.Items.Add(Trim(EditAdi.Text));
  List.Items.SaveToFile(_Lib_Const.ActivePath+'\Run.ini');

  ShellExecute(0,'Open',Pchar(Trim(EditAdi.Text)),nil ,nil ,SW_SHOWMAXIMIZED);

  Close;
end;

procedure TLib_Tedavi_Form_Calistir.FormShow(Sender: TObject);
begin
  Try
    List.Items.LoadFromFile(_Lib_Const.ActivePath+'\Run.ini');
    EditAdi.Text:=List.Items[0];
  Except
    List.Items.SaveToFile(_Lib_Const.ActivePath+'\Run.ini');
  end;
end;

end.
