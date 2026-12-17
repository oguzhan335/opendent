unit Lib_Macro_Help_Consol;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, OBitBtn, Buttons, OPanel, ActnList;

type
  TFormLibMacroHelpConsol = class(TForm)
    OPanel1: TOPanel;
    FormLabel: TOPanel;
    OBitBtn2: TOBitBtn;
    Image2: TImage;
    MesajPanel: TOPanel;
    Soru: TImage;
    Text: TLabel;
    TextBox: TListBox;
    ActionList1: TActionList;
    ActionKapat: TAction;
    OPanel2: TOPanel;
    Image1: TImage;
    procedure FormLabelMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FormLabelMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FormLabelMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure OBitBtn2Click(Sender: TObject);
    procedure ActionKapatExecute(Sender: TObject);
    procedure ButtonTamamClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    HareketEdiyor : Boolean;
    XX,YY : Integer;  
    { Public declarations }
  end;

var
  FormLibMacroHelpConsol: TFormLibMacroHelpConsol;

implementation

{$R *.dfm}

procedure TFormLibMacroHelpConsol.ActionKapatExecute(Sender: TObject);
begin
   Close;
end;

procedure TFormLibMacroHelpConsol.ButtonTamamClick(Sender: TObject);
begin
   Close;
end;

procedure TFormLibMacroHelpConsol.FormLabelMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
   XX:=X;
   YY:=Y;
   HareketEdiyor:=True;
end;

procedure TFormLibMacroHelpConsol.FormLabelMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  if HareketEdiyor then
  Begin
    Left:=Left+(X-XX);
    Top:=Top+(Y-YY);
  end;
end;

procedure TFormLibMacroHelpConsol.FormLabelMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
   HareketEdiyor:=False;
end;

procedure TFormLibMacroHelpConsol.FormShow(Sender: TObject);
begin
   Text.Caption:=TextBox.Items.Text;
end;

procedure TFormLibMacroHelpConsol.OBitBtn2Click(Sender: TObject);
begin
   ActionKapatExecute(Self);
end;

end.
