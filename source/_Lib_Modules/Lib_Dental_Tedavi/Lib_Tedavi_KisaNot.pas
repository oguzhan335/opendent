unit Lib_Tedavi_KisaNot;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, DB, DBClient, ActnList, XPStyleActnCtrls, ActnMan, StdCtrls, DBCtrls,
  ODBCombo, ExtCtrls, Mask, ODBEdit, OBitBtn, OPanel, OLabel, Oimage, OEdit;

type
  TLib_Tedavi_Form_KisaNot = class(TOForm)
    ActionManager1: TActionManager;
    F2: TAction;
    Esc: TAction;
    OPanel1: TOPanel;
    OPanel16: TOPanel;
    HastaKartlariKaydet: TOBitBtn;
    ButtonKapat: TOBitBtn;
    DataSet: TClientDataSet;
    DataSource: TDataSource;
    DataSetDoktor: TClientDataSet;
    OPanel4: TOPanel;
    OPanel6: TOPanel;
    OPanel2: TOPanel;
    OPanel3: TOPanel;
    OPanel47: TOPanel;
    ButtonDoktorSec: TOBitBtn;
    LabelDoktor: TOEdit;
    Panel5: TPanel;
    OPanel7: TOPanel;
    ODBEdit1: TODBEdit;
    EditNot: TODBEdit;
    OPanel5: TOPanel;
    OPanel8: TOPanel;
    procedure LabelDoktorDblClick(Sender: TObject);
    procedure LabelDoktorKeyPress(Sender: TObject; var Key: Char);
    procedure ButtonDoktorSecClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure F2Execute(Sender: TObject);
    procedure EscExecute(Sender: TObject);
  private
    { Private declarations }
  public
    KapanisModu : String;
    AktifRowNo : String;
    DoktorAdi : String;
    { Public declarations }
  end;

var
  Lib_Tedavi_Form_KisaNot: TLib_Tedavi_Form_KisaNot;

implementation

Uses Lib_MacroDB, Lib_Macro, _Lib_Const, _Libs_Search, _Lib_RightCode;

{$R *.dfm}

procedure TLib_Tedavi_Form_KisaNot.ButtonDoktorSecClick(Sender: TObject);
begin
   If not UserRight_NoMessage(UserID,YetkiKodTedaviDoktorSecme) Then
   Begin
     Lib_Macro.MacroMessage(Message_Attention,'Doktor seçme yetkiniz yok !');
     Exit;
   end;

   if DoktorBul(DataSetDoktor,AktifSube_ID) then
   Begin
      DataSet.FieldByName('DOKTOR').AsString:=DataSetDoktor.FieldByName('UNVANI').AsString;
      LabelDoktor.Text:=DataSetDoktor.FieldByName('UNVANI').AsString;
   end;

end;

procedure TLib_Tedavi_Form_KisaNot.EscExecute(Sender: TObject);
begin
   KapanisModu:='Iptal';
   Close;
end;

procedure TLib_Tedavi_Form_KisaNot.F2Execute(Sender: TObject);
begin

   if KayitModu='Edit' then if not Lib_MacroDB.UserRight_Update(UserID, YetkiKodTedavi) then Exit;

   SaveTable(DataSet);
   AktifRowNo:=DataSet.FieldByName('ROWNO').AsString;
   KapanisModu:='Tamam';
   Close;
   
end;

procedure TLib_Tedavi_Form_KisaNot.FormShow(Sender: TObject);
begin


  ActiveControl:=EditNot;

  if KayitModu='Insert' then
  Begin
    DataSetOpen(DataSet,'Select * From IZLEMNOTLARI Where ROWNO = '+Chr(39)+AktifRowNo+Chr(39));
    DataSet.Insert;
    DataSet.FieldByName('ROWNO').AsString:=NewRowNo;
    DataSet.FieldByName('DOKTOR').AsString:=DoktorAdi;
    DataSet.FieldByName('TARIH').AsDateTime:=Date;
    DataSet.FieldByName('HASTAID').AsString:=AktifHastaID;
    DataSet.FieldByName('KAYDEDEN').AsString:=UserName;
    LabelDoktor.Text:=DoktorAdi;
  end;

  if KayitModu='Edit' then
  Begin
    DataSetOpen(DataSet,'Select * From IZLEMNOTLARI Where ROWNO = '+Chr(39)+AktifRowNo+Chr(39));
    LabelDoktor.Text:=DataSet.FieldByName('DOKTOR').AsString;
    DataSet.Edit;
  end;

end;

procedure TLib_Tedavi_Form_KisaNot.LabelDoktorDblClick(Sender: TObject);
begin
  ButtonDoktorSecClick(Self);
end;

procedure TLib_Tedavi_Form_KisaNot.LabelDoktorKeyPress(Sender: TObject; var Key: Char);
begin
  If Key=Chr(32) Then
  Begin
    ButtonDoktorSecClick(Self);
    Key:=Chr(0);
  End;
end;

end.
