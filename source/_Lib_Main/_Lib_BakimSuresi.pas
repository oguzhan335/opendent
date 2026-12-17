unit _Lib_BakimSuresi;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, OPanel, StdCtrls, ODBtext, OLabel, OBitBtn, ShellAPI;

type
  TLib_FormBakimSuresi = class(TForm)
    OPanel1: TOPanel;
    OBitBtn3: TOBitBtn;
    OPanel7: TOPanel;
    LabelSt: TOLabel;
    PanelBar: TOPanel;
    OBitBtn1: TOBitBtn;
    Edit1: TEdit;
    OPanel12: TOPanel;
    Image1: TImage;
    Timer: TTimer;
    LabelSayac: TLabel;
    LabelLink: TLabel;
    procedure LabelLinkClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
    procedure OBitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    Sayac : Integer;
    { Public declarations }
  end;

var
  Lib_FormBakimSuresi: TLib_FormBakimSuresi;

implementation

{$R *.dfm}

procedure TLib_FormBakimSuresi.FormShow(Sender: TObject);
begin
  Sayac := 0;
end;

procedure TLib_FormBakimSuresi.LabelLinkClick(Sender: TObject);
begin
  ShellExecute(Handle,
               'open',
                PAnsiChar(LabelLink.Caption),
                nil,
                nil,
                sw_ShowMaximized);

end;

procedure TLib_FormBakimSuresi.OBitBtn1Click(Sender: TObject);
begin
   if LAbelLink.Visible then
   Begin
     LabelSayac.Visible:=True;
     Timer.Enabled:=True;
   End else Close;
end;

procedure TLib_FormBakimSuresi.TimerTimer(Sender: TObject);
begin
  LabelSayac.Caption:=IntToStr(8-Sayac);

  if Sayac=8 then Close else inc(Sayac);
  
end;

end.
