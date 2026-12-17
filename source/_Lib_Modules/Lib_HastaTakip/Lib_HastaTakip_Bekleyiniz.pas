unit Lib_HastaTakip_Bekleyiniz;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, OPanel, AdvCircularProgress, StdCtrls, OLabel;

type
  TLib_HastaTakip_FormHastaTakipTedaviBekleyiniz = class(TForm)
    Timer: TTimer;
    TimerClose: TTimer;
    OPanel1: TOPanel;
    OLabel1: TOLabel;
    OPanel2: TOPanel;
    Bar: TAdvCircularProgress;
    procedure TimerCloseTimer(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Lib_HastaTakip_FormHastaTakipTedaviBekleyiniz: TLib_HastaTakip_FormHastaTakipTedaviBekleyiniz;

implementation

uses _Lib_Const;

{$R *.dfm}

procedure TLib_HastaTakip_FormHastaTakipTedaviBekleyiniz.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action:=CaFree;
end;

procedure TLib_HastaTakip_FormHastaTakipTedaviBekleyiniz.FormShow(Sender: TObject);
begin
  Timer.Enabled:=True;
end;

procedure TLib_HastaTakip_FormHastaTakipTedaviBekleyiniz.TimerCloseTimer(Sender: TObject);
begin
  TimerClose.Enabled:=False;
  Close;
end;

procedure TLib_HastaTakip_FormHastaTakipTedaviBekleyiniz.TimerTimer(Sender: TObject);
begin
   Timer.Enabled:=False;
   SetCurrentDir(ActivePath);
   WinExec(Pchar(ActivePath+'\Macro_Tedavi.dll'),1);
   TimerClose.Enabled:=True;

end;

end.
