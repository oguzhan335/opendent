unit Lib_HastaTakip_GoruntulemeAc;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, AdvCircularProgress, StdCtrls, OLabel, ExtCtrls, OPanel;

type
  TLib_HastaTakip_FormGoruntulemeAc = class(TOForm)
    Timer: TTimer;
    TimerClose: TTimer;
    OPanel1: TOPanel;
    OLabel1: TOLabel;
    OPanel2: TOPanel;
    Bar: TAdvCircularProgress;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure TimerCloseTimer(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Lib_HastaTakip_FormGoruntulemeAc: TLib_HastaTakip_FormGoruntulemeAc;

implementation

uses _Lib_Const;

{$R *.dfm}

procedure TLib_HastaTakip_FormGoruntulemeAc.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action:=CaFree;
end;

procedure TLib_HastaTakip_FormGoruntulemeAc.FormShow(Sender: TObject);
begin
  Timer.Enabled:=True;
end;

procedure TLib_HastaTakip_FormGoruntulemeAc.TimerCloseTimer(Sender: TObject);
begin
  TimerClose.Enabled:=False;
  Close;
end;

end.
