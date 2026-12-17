unit Reklam;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, ExtCtrls, OPanel, StdCtrls, OLabel, OBitBtn, AdvOfficeButtons,
  OCheckBoxNoTab, Oimage;

type
  TFormReklam = class(TOForm)
    Timer: TTimer;
    OPanel6: TOPanel;
    OPanel7: TOPanel;
    Image2: TImage;
    OPanel5: TOPanel;
    OLabel2: TOLabel;
    OLabel3: TOLabel;
    OLabel4: TOLabel;
    OLabel6: TOLabel;
    OLabel7: TOLabel;
    OLabel8: TOLabel;
    ListBox: TListBox;
    OPanel1: TOPanel;
    OBitBtn1: TOBitBtn;
    Check: TOCheckBoxNoTab;
    Oimage1: TOimage;
    procedure TimerTimer(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure OBitBtn1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormReklam: TFormReklam;

implementation

uses _Lib_Const;

{$R *.dfm}

procedure TFormReklam.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action:=CaFree;
end;

procedure TFormReklam.FormShow(Sender: TObject);
begin
  Timer.Enabled:=True;
end;

procedure TFormReklam.OBitBtn1Click(Sender: TObject);
begin
  If Check.Checked Then
  Begin
    ListBox.Items.Text:='Reklam_off';
    ListBox.Items.SaveToFile(ActivePath+'\Reklam.ini');
  end;

  Close;
end;

procedure TFormReklam.TimerTimer(Sender: TObject);
begin
  FormReklam.AlphaBlendValue:=FormReklam.AlphaBlendValue+10;
  if FormReklam.AlphaBlendValue>240 then
  Begin
    Timer.Enabled:=False;
    FormReklam.AlphaBlendValue:=255;
    FormReklam.AlphaBlend:=False;
  end;
end;

end.
