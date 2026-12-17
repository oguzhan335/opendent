unit Lib_MacroDB_Save;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, ExtCtrls, AdvCircularProgress, OPanel, StdCtrls, OLabel;
  
type
  TFormDatabaseCursor = class(TOForm)
    Timer1: TTimer;
    OPanel1: TOPanel;
    OLabel1: TOLabel;
    OPanel2: TOPanel;
    Bar: TAdvCircularProgress;
    procedure FormShow(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormDatabaseCursor: TFormDatabaseCursor;

implementation

{$R *.dfm}

Uses _Lib_Const;

procedure TFormDatabaseCursor.FormShow(Sender: TObject);
begin
  if DemoBitisTarihi>EncodeDate(2005,1,1) then
  Begin
    If Date>=DemoBitisTarihi Then
    Begin
      Timer1.Interval := 9000;
    end;
  end else

  Bar.Position:=0;
  Bar.Enabled:=True;
  Timer1.Enabled:=True;
end;

procedure TFormDatabaseCursor.Timer1Timer(Sender: TObject);
begin
  Timer1.Enabled:=False;
  Close;
end;

end.
