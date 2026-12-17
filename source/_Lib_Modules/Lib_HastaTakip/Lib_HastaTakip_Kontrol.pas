unit Lib_HastaTakip_Kontrol;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, StdCtrls, ODBtext, OEdit, Mask, ODBEdit, ExtCtrls, DB, DBClient,
  ActnList, OBitBtn, OPanel;

type
  TLib_HastaTakip_FormKontrol = class(TOForm)
    OPanel1: TOPanel;
    ActionList1: TActionList;
    ActionKapat: TAction;
    DataSource: TDataSource;
    DataSet: TClientDataSet;
    OPanel4: TOPanel;
    ButtonKapat: TOBitBtn;
    HastaKartlariKaydet: TOBitBtn;
    ActionKaydet: TAction;
    DataSetDoktor: TClientDataSet;
    TimerSelect: TTimer;
    OPanel3: TOPanel;
    OPanel8: TOPanel;
    OPanel12: TOPanel;
    OPanel15: TOPanel;
    OPanel18: TOPanel;
    OPanel17: TOPanel;
    OPanel2: TOPanel;
    Tarih: TODBEdit;
    Aciklama: TODBEdit;
    EditDoktor: TOEdit;
    ButtonDoktorSec: TOBitBtn;
    Panel1: TPanel;
    ODBtext1: TODBtext;
    ODBtext2: TODBtext;
    OPanel5: TOPanel;
    OPanel6: TOPanel;
    OPanel7: TOPanel;
    OPanel9: TOPanel;
    OPanel10: TOPanel;
    procedure EditDoktorKeyPress(Sender: TObject; var Key: Char);
    procedure ButtonDoktorSecClick(Sender: TObject);
    procedure EditDoktorDblClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure TimerSelectTimer(Sender: TObject);
    procedure ActionKaydetExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ActionKapatExecute(Sender: TObject);
  private
    { Private declarations }
  public
    KapanisModu : String;
    ActiveRowNo:String;
    { Public declarations }
  end;

var
  Lib_HastaTakip_FormKontrol: TLib_HastaTakip_FormKontrol;

implementation

Uses O_ComponentConst, _Lib_Const, Lib_MacroDB, _Libs_Search, Lib_Macro, _Lib_RightCode;

{$R *.dfm}

procedure TLib_HastaTakip_FormKontrol.ActionKapatExecute(Sender: TObject);
begin
  Close;
end;

procedure TLib_HastaTakip_FormKontrol.ActionKaydetExecute(Sender: TObject);
  Var
    Tar:TDateTime;
begin
  if TarihToISO(Tarih.Text, MacroFormat)='' then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'Lütfen kontrol tarihini giriniz !');
    Exit;
  end;

  If Trim(Aciklama.Text)='' Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'Lütfen açýklama alanýný doldurunuz !');
    Exit;
  end;

  If Trim(EditDoktor.Text)='' Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'Doktor seçimi yapmadýnýz !');
    Exit;
  end;

  DataSet.Post;
  SaveTable(DataSet);
  KapanisModu := 'Tamam';

  Close;

end;

procedure TLib_HastaTakip_FormKontrol.EditDoktorDblClick(Sender: TObject);
begin
  ButtonDoktorSecClick(Self);
end;

procedure TLib_HastaTakip_FormKontrol.EditDoktorKeyPress(Sender: TObject;
  var Key: Char);
begin
 if Key=#32 then
 Begin
   ButtonDoktorSecClick(Self);
   Exit; 
 end;
end;

procedure TLib_HastaTakip_FormKontrol.FormActivate(Sender: TObject);
begin
  TimerSelect.Enabled:=True;
end;

procedure TLib_HastaTakip_FormKontrol.FormShow(Sender: TObject);
begin
  KapanisModu := 'Iptal';

  if KayitModu='Yeni' then
  Begin
    DataSetOpen(DataSet,'Select * from KONTROL where ROWNO = '+Chr(39)+'0'+Chr(39));
    DataSet.Insert;
    DataSet.FieldByName('ROWNO').AsString:=ActiveRowNo;
    DataSet.FieldByName('SUBE_ID').AsString:=AktifSube_ID;
    DataSet.FieldByName('HASTA_ID').AsString:=AktifHastaID;
    DataSet.FieldByName('KAYITTARIHI').AsString:=DateToStr(Date);
    DataSet.FieldByName('KULLANICI').AsString:=UserName;
    DataSet.FieldByName('DURUM').AsString:='False';

    DataSetOpen(DataSetDoktor,'Select * From KARTDOKTOR'+' WHERE SILINDI <> '+Chr(39)+'True'+Chr(39)+' Order By UNVANI');

    If DataSetDoktor.RecordCount=1 Then
    Begin
      DataSet.FieldByName('DOKTOR').AsString:=DataSetDoktor.FieldByName('CARI_ID').AsString;
      EditDoktor.Text:=DataSetDoktor.FieldByName('UNVANI').AsString;
    end;

    If DataSetDoktor.RecordCount>1 Then
    Begin
      if Trim(UserType)='Doktor' then
      Begin
        DataSetOpen(DataSetDoktor,'Select * From KARTDOKTOR'+' WHERE CARI_ID = '+Chr(39)+UserPersonnelID+Chr(39));
        DataSet.FieldByName('DOKTOR').AsString:=DataSetDoktor.FieldByName('CARI_ID').AsString;
        EditDoktor.Text:=DataSetDoktor.FieldByName('UNVANI').AsString;
      end;
    end;
  end;

  if KayitModu='Detay' then
  Begin
    DataSetOpen(DataSet,'Select * from KONTROL where ROWNO = '+Chr(39)+ActiveRowNo+Chr(39));
    DataSetOpen(DataSetDoktor,'Select * from KARTDOKTOR where CARI_ID = '+Chr(39)+DataSet.FieldByName('DOKTOR').AsString+Chr(39));
    EditDoktor.Text:=DataSetDoktor.FieldByName('UNVANI').AsString;
    DataSet.Edit;
  end;

end;

procedure TLib_HastaTakip_FormKontrol.ButtonDoktorSecClick(Sender: TObject);
begin

   If not UserRight_NoMessage(UserID,YetkiKodKontrolDoktorSec) Then
   Begin
     Lib_Macro.MacroMessage(Message_Attention,'Doktor seçme yetkiniz yok !');
     Exit;
   end;

   if DoktorBul(DataSetDoktor,AktifSube_ID) then
   Begin
      DataSet.FieldByName('DOKTOR').AsString:=DataSetDoktor.FieldByName('CARI_ID').AsString;
      EditDoktor.Text:=DataSetDoktor.FieldByName('UNVANI').AsString;
   end;

end;

procedure TLib_HastaTakip_FormKontrol.TimerSelectTimer(Sender: TObject);
begin
  TimerSelect.Enabled:=False;
  ActiveControl:=Tarih;
end;

end.
