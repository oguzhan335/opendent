unit Lib_Tedavi_BolgeSec;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, ExtCtrls, OBitBtn, OPanel, AdvOfficeButtons, Oimage, StdCtrls,
  ActnList, OLabel, OCheckBoxNoTab;

type
  TLib_Tedavi_Form_BolgeSec = class(TOForm)
    ActionList1: TActionList;
    ActionKapat: TAction;
    OPanel4: TOPanel;
    OPanel1: TOPanel;
    OPanel3: TOPanel;
    LabelBolge: TOLabel;
    PanelSolUst: TOPanel;
    Image3: TImage;
    OPanel5: TOPanel;
    OPanel2: TOPanel;
    OBitBtn1: TOBitBtn;
    DisNumarasi: TOLabel;
    B3: TOCheckBoxNoTab;
    B1: TOCheckBoxNoTab;
    OCheckBoxNoTab2: TOCheckBoxNoTab;
    B5: TOCheckBoxNoTab;
    B4: TOCheckBoxNoTab;
    B2: TOCheckBoxNoTab;
    OLabel1: TOLabel;
    procedure B3Click(Sender: TObject);
    procedure ActionKapatExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    KapanisModu : String;
    DisNo : Byte;
    Bolge : String;
    TiklamaSayisi : Byte;
    Procedure Tamam;    
    { Public declarations }
  end;

var
  Lib_Tedavi_Form_BolgeSec: TLib_Tedavi_Form_BolgeSec;

implementation

{$R *.dfm}

Procedure TLib_Tedavi_Form_BolgeSec.Tamam;
Begin
  KapanisModu:='Tamam';
  Close;
end;

procedure TLib_Tedavi_Form_BolgeSec.ActionKapatExecute(Sender: TObject);
begin
   Close;
end;

procedure TLib_Tedavi_Form_BolgeSec.B3Click(Sender: TObject);
 Var
  Sayi : Integer;
  St : String;
begin

   Sayi:=0;
   St := '';
   if B1.Checked then Begin St:=St+B1.Hint;Sayi:=Sayi+1;End;
   if Sayi=TiklamaSayisi then Tamam;
   if B2.Checked then Begin St:=St+B2.Hint;Sayi:=Sayi+1;End;
   if Sayi=TiklamaSayisi then Tamam;
   if B3.Checked then Begin St:=St+B3.Hint;Sayi:=Sayi+1;End;
   if Sayi=TiklamaSayisi then Tamam;
   if B4.Checked then Begin St:=St+B4.Hint;Sayi:=Sayi+1;End;
   if Sayi=TiklamaSayisi then Tamam;
   if B5.Checked then Begin St:=St+B5.Hint;Sayi:=Sayi+1;End;
   if Sayi=TiklamaSayisi then Tamam;
   Bolge:=St;
   LabelBolge.Caption:=St;

end;

procedure TLib_Tedavi_Form_BolgeSec.FormShow(Sender: TObject);
 Procedure SolUst;
 Begin
   B1.Hint:='M';
   B2.Hint:='O';
   B3.Hint:='D';
   B4.Hint:='B';
   B5.Hint:='L';
 End;
 Procedure SagUst;
 Begin
   B1.Hint:='D';
   B2.Hint:='O';
   B3.Hint:='M';
   B4.Hint:='B';
   B5.Hint:='L';
 End;
 Procedure SolAlt;
 Begin
   B1.Hint:='M';
   B2.Hint:='O';
   B3.Hint:='D';
   B4.Hint:='L';
   B5.Hint:='B';
 End;
 Procedure SagAlt;
 Begin
   B1.Hint:='D';
   B2.Hint:='O';
   B3.Hint:='M';
   B4.Hint:='L';
   B5.Hint:='B';
 End;
begin
   DisNumarasi.Caption:=IntToStr(DisNo);
   KapanisModu := 'Iptal';
   LabelBolge.Caption:='';

   if (Disno>=11) And (Disno<=18) then SolUst;
   if (Disno>=21) And (Disno<=28) then SagUst;
   if (Disno>=31) And (Disno<=38) then SagAlt;
   if (Disno>=41) And (Disno<=48) then SolAlt;

   if (Disno>=51) And (Disno<=58) then SolUst;
   if (Disno>=61) And (Disno<=68) then SagUst;
   if (Disno>=71) And (Disno<=78) then SagAlt;
   if (Disno>=81) And (Disno<=88) then SolAlt;

   B1.Caption:=B1.Hint;
   B2.Caption:=B2.Hint;
   B3.Caption:=B3.Hint;
   B4.Caption:=B4.Hint;
   B5.Caption:=B5.Hint;
end;

end.
