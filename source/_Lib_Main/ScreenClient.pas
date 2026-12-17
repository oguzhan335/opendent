unit ScreenClient;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls;

type
  TFormScreenClient = class(TForm)
    Timer: TTimer;
    procedure TimerTimer(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormScreenClient: TFormScreenClient;

implementation

Uses _Lib_Const, Main, _Lib;

{$R *.dfm}

procedure TFormScreenClient.FormShow(Sender: TObject);
begin
  Timer.Enabled:=True;
end;

procedure TFormScreenClient.TimerTimer(Sender: TObject);
begin
  Timer.Enabled:=False;
  SetFormClientSettings;
  Close;
end;

end.
