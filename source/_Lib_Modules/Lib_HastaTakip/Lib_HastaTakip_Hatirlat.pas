unit Lib_HastaTakip_Hatirlat;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, ActnList, StdCtrls, OMemo, OLabel, OBitBtn, ExtCtrls, OPanel;

type
  TLib_HastaTakip_FormHatirlatma = class(TOForm)
    OPanel1: TOPanel;
    OPanel4: TOPanel;
    OBitBtn1: TOBitBtn;
    OPanel2: TOPanel;
    OPanel6: TOPanel;
    OPanel7: TOPanel;
    LabelUnvan: TOLabel;
    OPanel5: TOPanel;
    MemoHatirlat: TOMemo;
    ActionList1: TActionList;
    Action1: TAction;
    Action2: TAction;
    procedure Action2Execute(Sender: TObject);
    procedure Action1Execute(Sender: TObject);
    procedure OBitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Lib_HastaTakip_FormHatirlatma: TLib_HastaTakip_FormHatirlatma;

implementation

Uses _Lib_Const;

{$R *.dfm}

procedure TLib_HastaTakip_FormHatirlatma.Action1Execute(Sender: TObject);
begin
  Close;
end;

procedure TLib_HastaTakip_FormHatirlatma.Action2Execute(Sender: TObject);
begin
  Close;
end;

procedure TLib_HastaTakip_FormHatirlatma.OBitBtn1Click(Sender: TObject);
begin
   Close;
end;

end.
