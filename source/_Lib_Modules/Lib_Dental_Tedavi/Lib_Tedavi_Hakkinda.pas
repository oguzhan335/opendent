unit Lib_Tedavi_Hakkinda;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, ExtCtrls, OPanel, OBitBtn, StdCtrls;

type
  TLib_Tedavi_Form_Hakkinda = class(TOForm)
    OPanel1: TOPanel;
    OPanel3: TOPanel;
    OPanel4: TOPanel;
    OBitBtn1: TOBitBtn;
    Memo1: TMemo;
    OPanel2: TOPanel;
    procedure OBitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Lib_Tedavi_Form_Hakkinda: TLib_Tedavi_Form_Hakkinda;

implementation

uses _Lib_Const;

{$R *.dfm}

procedure TLib_Tedavi_Form_Hakkinda.OBitBtn1Click(Sender: TObject);
begin
   Close;
end;

end.
