unit Lib_Tedavi_TedaviAdiGirisi;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, OForms,
  Dialogs, ExtCtrls, OPanel, ActnList, OBitBtn, StdCtrls, OLabel, Mask, OEdit,
  DB, DBClient, ODBEdit, ODBtext, ODBMemo, Buttons, OCheckBox;

type
  TLib_Tedavi_Form_TedaviAdiGirisi = class(TOForm)
    OPanel1: TOPanel;
    OPanel2: TOPanel;
    OPanel3: TOPanel;
    OPanel4: TOPanel;
    OBitBtn1: TOBitBtn;
    OBitBtn2: TOBitBtn;
    ActionList1: TActionList;
    ActionTamam: TAction;
    ActionKapat: TAction;
    LabelField: TOPanel;
    LabelBaslik: TOPanel;
    OPanel5: TOPanel;
    OPanel6: TOPanel;
    DataSet: TClientDataSet;
    Timer: TTimer;
    ODBtext1: TODBtext;
    DataSource: TDataSource;
    OPanel7: TOPanel;
    OPanel8: TOPanel;
    ODBEdit2: TODBEdit;
    OPanel9: TOPanel;
    OPanel10: TOPanel;
    OPanel11: TOPanel;
    OPanel12: TOPanel;
    OPanel13: TOPanel;
    OPanel14: TOPanel;
    Image1: TImage;
    Image2: TImage;
    LabelBaslama: TOLabel;
    OPanel19: TOPanel;
    Image3: TImage;
    LabelBitis: TOLabel;
    OPanel20: TOPanel;
    ODBMemo1: TODBMemo;
    ODBMemo2: TODBMemo;
    Panel7: TPanel;
    ButtonCikisSec: TOBitBtn;
    ButtonCikisSil: TOBitBtn;
    OPanel15: TOPanel;
    ButtonVakaSec: TOBitBtn;
    ButtonVakaSil: TOBitBtn;
    OPanel16: TOPanel;
    Panel1: TPanel;
    OPanel17: TOPanel;
    ButtonTaniSec: TOBitBtn;
    ButtonTaniSil: TOBitBtn;
    OPanel18: TOPanel;
    Panel2: TPanel;
    DataSet_Select: TClientDataSet;
    EditVaka: TOEdit;
    EditCikis: TOEdit;
    EditTani: TOEdit;
    Panel_Aktif: TOPanel;
    Image4: TImage;
    OPanel22: TOPanel;
    CAktif: TOCheckBox;
    OPanel21: TOPanel;
    procedure ButtonCikisSilClick(Sender: TObject);
    procedure EditCikisKeyPress(Sender: TObject; var Key: Char);
    procedure EditCikisDblClick(Sender: TObject);
    procedure ButtonCikisSecClick(Sender: TObject);
    procedure EditVakaDblClick(Sender: TObject);
    procedure EditVakaKeyPress(Sender: TObject; var Key: Char);
    procedure ButtonVakaSilClick(Sender: TObject);
    procedure ButtonVakaSecClick(Sender: TObject);
    procedure EditTaniDblClick(Sender: TObject);
    procedure EditTaniKeyPress(Sender: TObject; var Key: Char);
    procedure ButtonTaniSilClick(Sender: TObject);
    procedure ButtonTaniSecClick(Sender: TObject);
    procedure EditAdiKeyPress(Sender: TObject; var Key: Char);
    procedure FormActivate(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ActionTamamExecute(Sender: TObject);
    procedure ActionKapatExecute(Sender: TObject);
  private
    { Private declarations }
  public
    AcilisModu : String;
    _TedaviNo : Integer;
    KapanisModu : Boolean;
    _Adi : String;
    _KayitModu : String;
    _TarihStart : String;
    _TarihStop : String;
    { Public declarations }
  end;

var
  Lib_Tedavi_Form_TedaviAdiGirisi: TLib_Tedavi_Form_TedaviAdiGirisi;

implementation

uses Lib_MacroDB, _Lib_Const, _Libs_Search, _Lib_RightCode;

{$R *.dfm}

procedure TLib_Tedavi_Form_TedaviAdiGirisi.ActionKapatExecute(Sender: TObject);
begin
  Close;
end;

procedure TLib_Tedavi_Form_TedaviAdiGirisi.ActionTamamExecute(Sender: TObject);
begin
  if not Lib_MacroDB.UserRight_Update(UserID, YetkiKodTedavi) then Exit;

  Lib_MacroDB.SaveTable(DataSet);

  KapanisModu := True;
  _Adi:=DataSet.FieldByName('TEDAVI_ADI').AsString;

  if CAktif.Checked=True Then
  Begin
    SendSQL_NoCursor('Update TEDAVI_KARTLARI'
                      +' SET AKTIF = '+Chr(39)+'False'+Chr(39)
                      +' WHERE HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39)
                      +' AND KART_TIPI = '+Chr(39)+AcilisModu+Chr(39));

    SendSQL_NoCursor('Update TEDAVI_KARTLARI'
                      +' SET AKTIF = '+Chr(39)+'True'+Chr(39)
                      +' WHERE HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39)
                      +' AND KART_TIPI = '+Chr(39)+AcilisModu+Chr(39)
                      +' AND TEDAVINO = '+Chr(39)+IntToStr(Self._TedaviNo)+Chr(39));



    SendSQL_NoCursor('Update TEDAVI'
                      +' SET AKTIF = '+Chr(39)+'False'+Chr(39)
                      +' WHERE HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39)
                      +' AND DPT = '+Chr(39)+'D'+AcilisModu+Chr(39));

    SendSQL_NoCursor('Update TEDAVI'
                      +' SET AKTIF = '+Chr(39)+'True'+Chr(39)
                      +' WHERE HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39)
                      +' AND DPT = '+Chr(39)+'D'+AcilisModu+Chr(39)
                      +' AND TEDAVINO = '+Chr(39)+IntToStr(Self._TedaviNo)+Chr(39));

  end;


  Close;
end;

procedure TLib_Tedavi_Form_TedaviAdiGirisi.EditAdiKeyPress(Sender: TObject;
  var Key: Char);
begin
  if Key=Chr(13) then ActionTamamExecute(Self);

end;

procedure TLib_Tedavi_Form_TedaviAdiGirisi.EditCikisDblClick(Sender: TObject);
begin
  ButtonCikisSecClick(Self);
end;

procedure TLib_Tedavi_Form_TedaviAdiGirisi.EditCikisKeyPress(Sender: TObject;
  var Key: Char);
begin
  If Key=#32 Then
  Begin
    Key:=#0;
    ButtonCikisSecClick(Self);
  end;
end;

procedure TLib_Tedavi_Form_TedaviAdiGirisi.EditTaniDblClick(Sender: TObject);
begin
  ButtonTaniSecClick(Sender);
end;

procedure TLib_Tedavi_Form_TedaviAdiGirisi.EditTaniKeyPress(Sender: TObject;
  var Key: Char);
begin
  If Key=#32 Then
  Begin
    Key:=#0;
    ButtonTaniSecClick(Sender);
  end;
end;

procedure TLib_Tedavi_Form_TedaviAdiGirisi.EditVakaDblClick(Sender: TObject);
begin
  ButtonVakaSecClick(Sender);
end;

procedure TLib_Tedavi_Form_TedaviAdiGirisi.EditVakaKeyPress(Sender: TObject;
  var Key: Char);
begin
  If Key=#32 Then
  Begin
    Key:=#0;
    ButtonVakaSecClick(Sender);
  end;
end;

procedure TLib_Tedavi_Form_TedaviAdiGirisi.FormActivate(Sender: TObject);
begin
  ActiveControl:=nil;
  Timer.Enabled:=True;
end;

procedure TLib_Tedavi_Form_TedaviAdiGirisi.FormShow(Sender: TObject);
begin
   KapanisModu := False;
  _Adi:='';
  LabelBaslama.Caption:=Self._TarihStart;
  LabelBitis.Caption:=Self._TarihStop;

  DataSetOpen(DataSet,'Select * From TEDAVI_KARTLARI'
                      +' WHERE HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39)
                      +' AND TEDAVINO = '+IntToStr(_TedaviNo)
                      +' AND KART_TIPI = '+Chr(39)+AcilisModu+Chr(39));

  DataSetOpen(DataSet_Select,'Select * From TANI_ICD10 Where KOD = '+Chr(39)+DataSet.FieldByName('TANI_ICD10').AsString+Chr(39));
  EditTani.Text:=DataSet_Select.FieldByName('KOD').AsString+'/'+DataSet_Select.FieldByName('ADI').AsString;

  DataSetOpen(DataSet_Select,'Select * From VAKA_TURLERI Where KOD = '+Chr(39)+DataSet.FieldByName('VAKA_TURU').AsString+Chr(39));
  EditVaka.Text:=DataSet_Select.FieldByName('ACIKLAMA').AsString;

  DataSetOpen(DataSet_Select,'Select * From CIKIS_SEKILLERI Where KOD = '+Chr(39)+DataSet.FieldByName('CIKIS_SEKLI').AsString+Chr(39));
  EditCikis.Text:=DataSet_Select.FieldByName('ACIKLAMA').AsString;

  if DataSet.FieldByName('AKTIF').AsString='True' then CAktif.Checked:=True;
  

  if DataSet.RecordCount=0 then
  Begin
    DataSet.Append;
    DataSet.FieldByName('ROWNO').AsString:=Lib_MacroDB.NewRowNo;
    DataSet.FieldByName('HASTA_ID').AsString:=AktifHastaID;
    DataSet.FieldByName('TEDAVINO').AsString:=IntToStr(_TedaviNo);
    DataSet.FieldByName('KART_TIPI').AsString:=AcilisModu;
    DataSet.Post;
  End;

  DataSet.Edit;
end;

procedure TLib_Tedavi_Form_TedaviAdiGirisi.ButtonCikisSecClick(Sender: TObject);
begin
  If CikisSekliSec(DataSet_Select) Then
  Begin
    DataSet.Edit;
    DataSet.FieldByName('CIKIS_SEKLI').AsString:=DataSet_Select.FieldByName('KOD').AsString;
    EditCikis.Text:=DataSet_Select.FieldByName('ACIKLAMA').AsString;
  end;
end;

procedure TLib_Tedavi_Form_TedaviAdiGirisi.ButtonCikisSilClick(Sender: TObject);
begin
  DataSet.Edit;
  DataSet.FieldByName('CIKIS_SEKLI').AsString:='';
  EditVaka.Text:='';
end;

procedure TLib_Tedavi_Form_TedaviAdiGirisi.ButtonTaniSecClick(Sender: TObject);
begin
  If _Libs_Search.ICD10Sec(DataSet_Select) Then
  Begin
    DataSet.Edit;
    DataSet.FieldByName('TANI_ICD10').AsString:=DataSet_Select.FieldByName('KOD').AsString;
    EditTani.Text:=DataSet_Select.FieldByName('KOD').AsString+'/'+DataSet_Select.FieldByName('ADI').AsString;
  end;
end;

procedure TLib_Tedavi_Form_TedaviAdiGirisi.ButtonTaniSilClick(Sender: TObject);
begin
  DataSet.Edit;
  DataSet.FieldByName('TANI_ICD10').AsString:='';
  EditTani.Text:='';
end;

procedure TLib_Tedavi_Form_TedaviAdiGirisi.ButtonVakaSecClick(Sender: TObject);
begin
  If VakaTuruSec(DataSet_Select) Then
  Begin
    DataSet.Edit;
    DataSet.FieldByName('VAKA_TURU').AsString:=DataSet_Select.FieldByName('KOD').AsString;
    EditVaka.Text:=DataSet_Select.FieldByName('ACIKLAMA').AsString;
  end;
end;

procedure TLib_Tedavi_Form_TedaviAdiGirisi.ButtonVakaSilClick(Sender: TObject);
begin
  DataSet.Edit;
  DataSet.FieldByName('VAKA_TURU').AsString:='';
  EditVaka.Text:='';
end;

procedure TLib_Tedavi_Form_TedaviAdiGirisi.TimerTimer(Sender: TObject);
begin
  Timer.Enabled:=False;
end;

end.
