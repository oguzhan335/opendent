unit Lib_Macro_Message;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  OBitBtn, StdCtrls, OTextLabel, ActnList, ExtCtrls, OPanel;

type
  TFormLibMacroMessage = class(TOForm)
    OPanel1: TOPanel;
    PanelDikkat: TOPanel;
    PanelSoru: TOPanel;
    MesajPanel: TOPanel;
    Tamam: TImage;
    Soru: TImage;
    Dikkat: TImage;
    Yasak: TImage;
    Image1: TImage;
    ActionList1: TActionList;
    ActionKapat: TAction;
    OBitBtn1: TOBitBtn;
    ActionEnter: TAction;
    OBitBtn3: TOBitBtn;
    OBitBtn4: TOBitBtn;
    OPanel2: TOPanel;
    OPanel3: TOPanel;
    Mesaj: TOTextLabel;
    procedure OBitBtn1Click(Sender: TObject);
    procedure OBitBtn3Click(Sender: TObject);
    procedure ActionEnterExecute(Sender: TObject);
    procedure OBitBtn4Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure ActionKapatExecute(Sender: TObject);
  private
    { Private declarations }
  public
    MesajTuru : Integer;
    MesajCevabi : Boolean;

    HareketEdiyor : Boolean;
    XX,YY : Integer;
    { Public declarations }
  end;

var
  FormLibMacroMessage: TFormLibMacroMessage;

implementation

Uses Lib_Macro;

{$R *.dfm}

procedure TFormLibMacroMessage.ActionEnterExecute(Sender: TObject);
begin
   MesajCevabi:=True;
   Close;
end;

procedure TFormLibMacroMessage.ActionKapatExecute(Sender: TObject);
begin
   MesajCevabi:=False;
   Close;
end;

procedure TFormLibMacroMessage.FormActivate(Sender: TObject);
begin
   If MesajTuru=1 Then
   Begin
      MacroSoundPlay('Tamam.Wav');
      PanelDikkat.Visible:=True;
      Tamam.Visible:=True;
   End;

   If MesajTuru=2 Then
   Begin
      MacroSoundPlay('Soru.Wav');
      PanelSoru.Visible:=True;
      Soru.Visible:=True;
   End;

   If MesajTuru=3 Then
   Begin
      MacroSoundPlay('Dikkat.Wav');
      PanelDikkat.Visible:=True;
      Dikkat.Visible:=True;
   End;

   If MesajTuru=4 Then
   Begin
      MacroSoundPlay('Yasak.Wav');
      PanelDikkat.Visible:=True;
      Dikkat.Visible:=True;
   End;
end;

procedure TFormLibMacroMessage.FormShow(Sender: TObject);
begin
   HareketEdiyor:=False;
   PanelSoru.Visible:=False;
   PanelDikkat.Visible:=False;
   Tamam.Visible:=False;
   Soru.Visible:=False;
   Dikkat.Visible:=False;
   Yasak.Visible:=False;
end;

procedure TFormLibMacroMessage.OBitBtn1Click(Sender: TObject);
begin
  ActionEnterExecute(Self); 
end;

procedure TFormLibMacroMessage.OBitBtn3Click(Sender: TObject);
begin
  ActionEnterExecute(Self);
end;

procedure TFormLibMacroMessage.OBitBtn4Click(Sender: TObject);
begin
  ActionKapatExecute(Self);
end;

end.
