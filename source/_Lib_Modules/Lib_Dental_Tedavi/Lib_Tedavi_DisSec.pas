unit Lib_Tedavi_DisSec;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, StdCtrls, OCheckBox, OLabel, ExtCtrls, OPanel, Buttons, OBitBtn;

type
  TLib_Tedavi_Form_DisSec = class(TOForm)
    OPanel1: TOPanel;
    OPanel4: TOPanel;
    OBitBtn1: TOBitBtn;
    OBitBtn2: TOBitBtn;
    OPanel36: TOPanel;
    OLabel10: TOLabel;
    OLabel11: TOLabel;
    D18: TOBitBtn;
    D17: TOBitBtn;
    D16: TOBitBtn;
    D15: TOBitBtn;
    D14: TOBitBtn;
    D13: TOBitBtn;
    D12: TOBitBtn;
    D11: TOBitBtn;
    D21: TOBitBtn;
    D22: TOBitBtn;
    D23: TOBitBtn;
    D24: TOBitBtn;
    D25: TOBitBtn;
    D26: TOBitBtn;
    D27: TOBitBtn;
    D28: TOBitBtn;
    D48: TOBitBtn;
    D47: TOBitBtn;
    D46: TOBitBtn;
    D45: TOBitBtn;
    D44: TOBitBtn;
    D43: TOBitBtn;
    D42: TOBitBtn;
    D41: TOBitBtn;
    D31: TOBitBtn;
    D32: TOBitBtn;
    D33: TOBitBtn;
    D34: TOBitBtn;
    D35: TOBitBtn;
    D36: TOBitBtn;
    D37: TOBitBtn;
    D38: TOBitBtn;
    OPanel21: TOPanel;
    OPanel42: TOPanel;
    OLabel5: TOLabel;
    OPanel59: TOPanel;
    OLabel6: TOLabel;
    OPanel60: TOPanel;
    OLabel7: TOLabel;
    OPanel61: TOPanel;
    OLabel8: TOLabel;
    OPanel62: TOPanel;
    OLabel9: TOLabel;
    OPanel2: TOPanel;
    procedure OBitBtn2Click(Sender: TObject);
    procedure OBitBtn1Click(Sender: TObject);
    procedure D18Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    DisNumaralari : String;
    { Public declarations }
  end;

var
  Lib_Tedavi_Form_DisSec: TLib_Tedavi_Form_DisSec;

implementation

uses _Lib_Const;

{$R *.dfm}

procedure TLib_Tedavi_Form_DisSec.OBitBtn1Click(Sender: TObject);
begin
  Close;
end;

procedure TLib_Tedavi_Form_DisSec.OBitBtn2Click(Sender: TObject);
begin
   DisNumaralari:='Exit';
   Close;

end;

procedure TLib_Tedavi_Form_DisSec.D18Click(Sender: TObject);
Var St : array[1..33] of String;
StText:String;
Sayac,TSayac : Byte;
begin
  Sayac:=0;
  If D11.Caption='X' Then Begin Inc(Sayac); St[Sayac]:='11';End;
  If D12.Caption='X' Then Begin Inc(Sayac); St[Sayac]:='12';End;
  If D13.Caption='X' Then Begin Inc(Sayac); St[Sayac]:='13';End;
  If D14.Caption='X' Then Begin Inc(Sayac); St[Sayac]:='14';End;
  If D15.Caption='X' Then Begin Inc(Sayac); St[Sayac]:='15';End;
  If D16.Caption='X' Then Begin Inc(Sayac); St[Sayac]:='16';End;
  If D17.Caption='X' Then Begin Inc(Sayac); St[Sayac]:='17';End;
  If D18.Caption='X' Then Begin Inc(Sayac); St[Sayac]:='18';End;

  If D21.Caption='X' Then Begin Inc(Sayac); St[Sayac]:='21';End;
  If D22.Caption='X' Then Begin Inc(Sayac); St[Sayac]:='22';End;
  If D23.Caption='X' Then Begin Inc(Sayac); St[Sayac]:='23';End;
  If D24.Caption='X' Then Begin Inc(Sayac); St[Sayac]:='24';End;
  If D25.Caption='X' Then Begin Inc(Sayac); St[Sayac]:='25';End;
  If D26.Caption='X' Then Begin Inc(Sayac); St[Sayac]:='26';End;
  If D27.Caption='X' Then Begin Inc(Sayac); St[Sayac]:='27';End;
  If D28.Caption='X' Then Begin Inc(Sayac); St[Sayac]:='28';End;

  If D31.Caption='X' Then Begin Inc(Sayac); St[Sayac]:='31';End;
  If D32.Caption='X' Then Begin Inc(Sayac); St[Sayac]:='32';End;
  If D33.Caption='X' Then Begin Inc(Sayac); St[Sayac]:='33';End;
  If D34.Caption='X' Then Begin Inc(Sayac); St[Sayac]:='34';End;
  If D35.Caption='X' Then Begin Inc(Sayac); St[Sayac]:='35';End;
  If D36.Caption='X' Then Begin Inc(Sayac); St[Sayac]:='36';End;
  If D37.Caption='X' Then Begin Inc(Sayac); St[Sayac]:='37';End;
  If D38.Caption='X' Then Begin Inc(Sayac); St[Sayac]:='38';End;

  If D41.Caption='X' Then Begin Inc(Sayac); St[Sayac]:='41';End;
  If D42.Caption='X' Then Begin Inc(Sayac); St[Sayac]:='42';End;
  If D43.Caption='X' Then Begin Inc(Sayac); St[Sayac]:='43';End;
  If D44.Caption='X' Then Begin Inc(Sayac); St[Sayac]:='44';End;
  If D45.Caption='X' Then Begin Inc(Sayac); St[Sayac]:='45';End;
  If D46.Caption='X' Then Begin Inc(Sayac); St[Sayac]:='46';End;
  If D47.Caption='X' Then Begin Inc(Sayac); St[Sayac]:='47';End;
  If D48.Caption='X' Then Begin Inc(Sayac); St[Sayac]:='48';End;

  StText:='';
  If Sayac=0 Then StText:='' Else
  If Sayac=1 Then StText:=St[Sayac] Else
  Begin
    For TSayac:=1 To Sayac-1 Do StText:=StText+St[TSayac]+',';
    StText:=StText+St[TSayac];
  End;

  DisNumaralari:=StText;
end;

procedure TLib_Tedavi_Form_DisSec.FormShow(Sender: TObject);
begin
DisNumaralari:='';
  D11.Caption:='1';
  D12.Caption:='2';
  D13.Caption:='3';
  D14.Caption:='4';
  D15.Caption:='5';
  D16.Caption:='6';
  D17.Caption:='7';
  D18.Caption:='8';

  D21.Caption:='1';
  D22.Caption:='2';
  D23.Caption:='3';
  D24.Caption:='4';
  D25.Caption:='5';
  D26.Caption:='6';
  D27.Caption:='7';
  D28.Caption:='8';

  D31.Caption:='1';
  D32.Caption:='2';
  D33.Caption:='3';
  D34.Caption:='4';
  D35.Caption:='5';
  D36.Caption:='6';
  D37.Caption:='7';
  D38.Caption:='8';

  D41.Caption:='1';
  D42.Caption:='2';
  D43.Caption:='3';
  D44.Caption:='4';
  D45.Caption:='5';
  D46.Caption:='6';
  D47.Caption:='7';
  D48.Caption:='8';

end;

end.
