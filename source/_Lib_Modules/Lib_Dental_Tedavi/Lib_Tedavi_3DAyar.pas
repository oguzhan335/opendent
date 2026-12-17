unit Lib_Tedavi_3DAyar;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, StdCtrls, ORadioButton, OMemo, Buttons, OLabel, ExtCtrls, OPanel,
  OBitBtn, ActnList;

type
  TLib_Tedavi_Form_3DAyar = class(TOForm)
    OPanel2: TOPanel;
    OPanel1: TOPanel;
    OLabel1: TOLabel;
    MemoAyar: TOMemo;
    R1: TORadioButton;
    R2: TORadioButton;
    OPanel3: TOPanel;
    OPanel4: TOPanel;
    OBitBtn1: TOBitBtn;
    OBitBtn2: TOBitBtn;
    ActionList1: TActionList;
    ActionKapat: TAction;
    procedure ActionKapatExecute(Sender: TObject);
    procedure OBitBtn1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Lib_Tedavi_Form_3DAyar: TLib_Tedavi_Form_3DAyar;

implementation

uses _Lib_Const, _OBJLoader;



{$R *.dfm}

procedure TLib_Tedavi_Form_3DAyar.ActionKapatExecute(Sender: TObject);
begin
  Close;
end;

procedure TLib_Tedavi_Form_3DAyar.FormShow(Sender: TObject);
begin

 Try
   MemoAyar.Lines.LoadFromFile(ActivePath+'\Screen.ini');
   If MemoAyar.Text='2' Then
   Begin
     R2.Checked:=True;
     ScreenAyar:=2;
   End else
   Begin
     R1.Checked:=True;
     ScreenAyar:=1;
   End;
 Except
   R1.Checked:=True;
   ScreenAyar:=1;
 End;

end;

procedure TLib_Tedavi_Form_3DAyar.OBitBtn1Click(Sender: TObject);
begin
   If R1.Checked Then Begin MemoAyar.Text:='1';ScreenAyar:=1;End;
   If R2.Checked Then Begin MemoAyar.Text:='2';ScreenAyar:=2;End;
   MemoAyar.Lines.SaveToFile(ActivePath+'\Screen.ini');
   Close;
end;

end.
