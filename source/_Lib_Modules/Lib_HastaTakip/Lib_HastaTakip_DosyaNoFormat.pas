unit Lib_HastaTakip_DosyaNoFormat;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, StdCtrls, ODBtext, OEdit, Mask, ODBEdit, OBitBtn, ExtCtrls, OPanel,
  ActnList, DB, DBClient;

type
  TLib_HastaTakip_Form_DosyaNoFormat = class(TOForm)
    TimerSelect: TTimer;
    DataSource: TDataSource;
    DataSet: TClientDataSet;
    ActionList1: TActionList;
    ActionKapat: TAction;
    ActionKaydet: TAction;
    OPanel1: TOPanel;
    OPanel4: TOPanel;
    ButtonKapat: TOBitBtn;
    HastaKartlariKaydet: TOBitBtn;
    OPanel3: TOPanel;
    OPanel8: TOPanel;
    EditFormat: TODBEdit;
    OPanel10: TOPanel;
    OPanel15: TOPanel;
    Aciklama: TODBEdit;
    OPanel9: TOPanel;
    OPanel2: TOPanel;
    OPanel5: TOPanel;
    OPanel6: TOPanel;
    EditDosyaNo: TOEdit;
    OPanel7: TOPanel;
    procedure FormShow(Sender: TObject);
    procedure TimerSelectTimer(Sender: TObject);
    procedure ActionKaydetExecute(Sender: TObject);
    procedure ActionKapatExecute(Sender: TObject);
  private
    { Private declarations }
  public
    _Format:String;
    _DosyaNo : Integer;
    { Public declarations }
  end;

var
  Lib_HastaTakip_Form_DosyaNoFormat: TLib_HastaTakip_Form_DosyaNoFormat;

implementation

uses Lib_MacroDB, Lib_Macro;

{$R *.dfm}

procedure TLib_HastaTakip_Form_DosyaNoFormat.ActionKapatExecute(
  Sender: TObject);
begin
  _Format:=DataSet.FieldByName('_FORMAT').AsString;
  Close;
end;

procedure TLib_HastaTakip_Form_DosyaNoFormat.ActionKaydetExecute(
  Sender: TObject);
begin
  IF Trim(EditDosyaNo.Text)='0' Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'Sýfýr numarasý alamazsýnýz !');
    Exit;
  end;

  _DosyaNo:=StrToInt(Trim(EditDosyaNo.Text));
  _Format:=DataSet.FieldByName('_FORMAT').AsString;

  DataSet.Edit;
  DataSet.FieldByName('ROWNO').AsString:='0';

  Lib_MacroDB.SaveTable_NoCursor(DataSet);
  Close;
end;

procedure TLib_HastaTakip_Form_DosyaNoFormat.FormShow(Sender: TObject);
begin
    EditDosyaNo.Text:= IntToStr(_DosyaNo);
    TimerSelect.Enabled:=True;
    Lib_MacroDB.DataSetOpen(DataSet,'Select * From HASTA_DOSYA_NO_FORMAT Where ROWNO = '+Chr(39)+'0'+Chr(39));
    DataSet.Edit;
    
end;

procedure TLib_HastaTakip_Form_DosyaNoFormat.TimerSelectTimer(Sender: TObject);
begin
  TimerSelect.Enabled:=False;
  ActiveControl:=EditFormat;
end;

end.
