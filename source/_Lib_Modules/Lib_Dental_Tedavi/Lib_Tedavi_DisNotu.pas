unit Lib_Tedavi_DisNotu;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, StdCtrls, OLabel, Oimage, ExtCtrls, Mask, DBCtrls, ODBEdit, OBitBtn,
  OPanel, DB, ActnList, XPStyleActnCtrls, ActnMan, DBClient, OEdit;

type
  TLib_Tedavi_Form_DisNotu = class(TOForm)
    DataSetDoktor: TClientDataSet;
    ActionManager1: TActionManager;
    F2: TAction;
    Esc: TAction;
    DataSet: TClientDataSet;
    DataSource: TDataSource;
    OPanel1: TOPanel;
    OPanel16: TOPanel;
    HastaKartlariKaydet: TOBitBtn;
    ButtonKapat: TOBitBtn;
    OPanel4: TOPanel;
    OPanel6: TOPanel;
    OPanel2: TOPanel;
    OPanel3: TOPanel;
    ODBEdit1: TODBEdit;
    EditNot: TODBEdit;
    OPanel47: TOPanel;
    ButtonDoktorSec: TOBitBtn;
    LabelDoktor: TOEdit;
    Panel5: TPanel;
    OPanel5: TOPanel;
    OPanel7: TOPanel;
    OPanel8: TOPanel;
    procedure LabelDoktorDblClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure LabelDoktorKeyPress(Sender: TObject; var Key: Char);
    procedure ButtonDoktorSecClick(Sender: TObject);
    procedure F2Execute(Sender: TObject);
    procedure EscExecute(Sender: TObject);
  private
    { Private declarations }
  public
    KapanisModu : String;
    { Public declarations }
  end;

var
  Lib_Tedavi_Form_DisNotu: TLib_Tedavi_Form_DisNotu;

implementation

Uses Lib_MacroDB, _Libs_Search, _Lib_Const, Lib_Macro, _Lib_RightCode;

{$R *.dfm}

procedure TLib_Tedavi_Form_DisNotu.ButtonDoktorSecClick(Sender: TObject);
begin
   If not UserRight_NoMessage(UserID,YetkiKodTedaviDoktorSecme) Then
   Begin
     Lib_Macro.MacroMessage(Message_Attention,'Doktor seçme yetkiniz yok !');
     Exit;
   end;

   if DoktorBul(DataSetDoktor,AktifSube_ID) then
   Begin
      DataSet.FieldByName('DOKTORID').AsString:=DataSetDoktor.FieldByName('CARI_ID').AsString;
      LabelDoktor.Text:=DataSetDoktor.FieldByName('UNVANI').AsString;
   end;

end;

procedure TLib_Tedavi_Form_DisNotu.EscExecute(Sender: TObject);
begin
   KapanisModu:='Iptal';
   Close;
end;

procedure TLib_Tedavi_Form_DisNotu.F2Execute(Sender: TObject);
begin
  SaveTable(DataSet);
  KapanisModu:='Tamam';
  Close;
end;

procedure TLib_Tedavi_Form_DisNotu.FormShow(Sender: TObject);
begin
  DataSetOpen(DataSetDoktor,'Select * From KARTDOKTOR'+' WHERE SILINDI <> '+Chr(39)+'True'+Chr(39)+' Order By UNVANI');

  If DataSetDoktor.RecordCount=1 Then
  Begin
    DataSet.FieldByName('DOKTORID').AsString:=DataSetDoktor.FieldByName('CARI_ID').AsString;
    LabelDoktor.Text:=DataSetDoktor.FieldByName('UNVANI').AsString;
  end;

  If DataSetDoktor.RecordCount>1 Then
  Begin
    if Trim(UserType)='Doktor' then
    Begin
      DataSetOpen(DataSetDoktor,'Select * From KARTDOKTOR'+' WHERE CARI_ID = '+Chr(39)+UserPersonnelID+Chr(39));
      DataSet.FieldByName('DOKTORID').AsString:=DataSetDoktor.FieldByName('CARI_ID').AsString;
      LabelDoktor.Text:=DataSetDoktor.FieldByName('UNVANI').AsString;
    end;
  end;

end;

procedure TLib_Tedavi_Form_DisNotu.LabelDoktorDblClick(Sender: TObject);
begin
    ButtonDoktorSecClick(Self);
end;

procedure TLib_Tedavi_Form_DisNotu.LabelDoktorKeyPress(Sender: TObject; var Key: Char);
begin
  If Key=Chr(32) Then
  Begin
    ButtonDoktorSecClick(Self);
  End;
end;

end.
