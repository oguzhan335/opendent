unit Lib_HastaTakip_Kontroller;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, DB, ExtCtrls, DBClient, ActnList, Grids, DBGrids, ODBGrid,
  AdvCircularProgress, StdCtrls, OLabel, OBitBtn, OPanel;

type
  TLib_HastaTakip_FormKontroller = class(TOForm)
    OPanel1: TOPanel;
    ActionList1: TActionList;
    ActionYeni: TAction;
    ActionDetay: TAction;
    ActionSil: TAction;
    ActionYazdir: TAction;
    Sablon: TAction;
    ActionKapat: TAction;
    DataSource: TDataSource;
    DataSetKont: TClientDataSet;
    OPanel19: TOPanel;
    OBitBtn4: TOBitBtn;
    Image2: TImage;
    TimerVeriAc: TTimer;
    DataSetKlinik: TClientDataSet;
    DataSetLookUpDoktor: TClientDataSet;
    OPanel9: TOPanel;
    OLabel1: TOLabel;
    LabelHastaAdi: TOLabel;
    OPanel3: TOPanel;
    OPanel13: TOPanel;
    OPanel66: TOPanel;
    OBitBtn5: TOBitBtn;
    Image24: TImage;
    OBitBtn6: TOBitBtn;
    Image25: TImage;
    OBitBtn7: TOBitBtn;
    Image26: TImage;
    Image27: TImage;
    Image28: TImage;
    OBitBtn19: TOBitBtn;
    Image29: TImage;
    OBitBtn21: TOBitBtn;
    Image33: TImage;
    Image1: TImage;
    Image7: TImage;
    OBitBtn18: TOBitBtn;
    ImageLogo: TImage;
    OPanel10: TOPanel;
    OPanel11: TOPanel;
    OPanel5: TOPanel;
    OPanel6: TOPanel;
    OPanel7: TOPanel;
    OPanel8: TOPanel;
    AdvCircularProgress1: TAdvCircularProgress;
    DataGrid: TODBGrid;
    DataSet: TClientDataSet;
    DataSet_DATE: TDateField;
    DataSetEXPLANATION: TStringField;
    DataSet_DOCTOR: TStringField;
    DataSet_RECORD_USER: TStringField;
    DataSet_RECORD_DATE: TDateField;
    DataSet_PLANNER_STATUS: TStringField;
    DataSet_RECORD_NO: TStringField;
    DataSet_PATIENT_NAME: TStringField;
    DataSetHasta: TClientDataSet;
    DataSetYazici: TClientDataSet;
    DataSet_PLANNER_STATUS_WORD: TStringField;
    procedure FormCreate(Sender: TObject);
    procedure DataGridKeyPress(Sender: TObject; var Key: Char);
    procedure DataGridDblClick(Sender: TObject);
    procedure SablonExecute(Sender: TObject);
    procedure ActionYazdirExecute(Sender: TObject);
    procedure ActionSilExecute(Sender: TObject);
    procedure ActionDetayExecute(Sender: TObject);
    procedure ActionYeniExecute(Sender: TObject);
    procedure TimerVeriAcTimer(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure OBitBtn4Click(Sender: TObject);
    procedure ActionKapatExecute(Sender: TObject);
  private
    { Private declarations }
  public
    AktifKayitNo : String;
    Procedure YaziciHazirla;
    Procedure VeriTabaniAc;
    { Public declarations }
  end;

var
  Lib_HastaTakip_FormKontroller: TLib_HastaTakip_FormKontroller;

implementation

Uses Lib_MacroDB, Lib_HastaTakip_Kontrol, Lib_Macro, Lib_MacroReport,
  _Libs_Search, _Lib_Const, _Lib_RightCode;

{$R *.dfm}

Procedure TLib_HastaTakip_FormKontroller.YaziciHazirla;
 Var
  Sayac : Integer;
begin
  DataSetYazici.Data:=DataSet.Data;
  DataSetYazici.EmptyDataSet;
  DataSetYazici.Insert;
  for Sayac := 0 to DataSet.Fields.Count - 1 do
  Begin
    DataSetYazici.Fields[Sayac].Value:=DataSet.Fields[Sayac].Value;
  end;
  DataSetYazici.Post;
  ReportDataSetDelete(ActivePath);
  XMLDataSetKaydet(DataSetKlinik, ImageLogo.Picture.Graphic, ActivePath,DataSetYazici,2);
end;


Procedure TLib_HastaTakip_FormKontroller.VeriTabaniAc;
 Var
  Doktor : String;
Begin
  DataSetOpen(DataSetKont,'Select * from KONTROL Where '+
            'HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39)+
            ' order by TARIH DESC');


  DataSetOpen(DataSetLookUpDoktor,'Select * From KARTDOKTOR');

  DataSetOpen(DataSetHasta,'Select * from KARTHASTA Where '+
            'HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39));

  If DataSetKont.RecordCount>0 Then
  Begin
    DataSet.EmptyDataSet;
    DataSetKont.First;
    Repeat
      DataSet.Append;
      DataSet.FieldByName('_RECORD_NO').AsString:=DataSetKont.FieldByName('ROWNO').AsString;
      DataSet.FieldByName('_PATIENT_NAME').AsString:=DataSetHasta.FieldByName('UNVANI').AsString;
      DataSet.FieldByName('_DATE').AsDateTime:=DataSetKont.FieldByName('TARIH').AsDateTime;
      DataSet.FieldByName('_EXPLANATION').AsString:=DataSetKont.FieldByName('ACIKLAMA').AsString;

      DataSet.FieldByName('_DOCTOR').AsString:='none';
      DataSetLookUpDoktor.Filtered:=False;
      DataSetLookUpDoktor.Filter:='CARI_ID = '+Chr(39)+DataSetKont.FieldByName('DOKTOR').AsString+Chr(39);
      DataSetLookUpDoktor.Filtered:=True;
      if DataSetLookUpDoktor.RecordCount>0 then DataSet.FieldByName('_DOCTOR').AsString:=DataSetLookUpDoktor.FieldByName('UNVANI').AsString;

      DataSet.FieldByName('_RECORD_USER').AsString:=DataSetKont.FieldByName('KULLANICI').AsString;
      DataSet.FieldByName('_RECORD_DATE').AsDateTime:=DataSetKont.FieldByName('KAYITTARIHI').AsDateTime;
      DataSet.FieldByName('_PLANNER_STATUS').AsString:=DataSetKont.FieldByName('DURUM').AsString;
      DataSet.FieldByName('_PLANNER_STATUS_EXPLANATION').AsString:='Verilmedi';
      if DataSetKont.FieldByName('DURUM').AsString='True' then DataSet.FieldByName('_PLANNER_STATUS_EXPLANATION').AsString:='Verildi';

      DataSet.Post;
      DataSetKont.Next;
    until DataSetKont.Eof;
  end;

  DataSet.First;

  DataGrid.Visible:=True;

  ActiveControl:=DataGrid;

  DataSet.Locate('_RECORD_NO',AktifKayitNo,[]);

end;

procedure TLib_HastaTakip_FormKontroller.ActionDetayExecute(Sender: TObject);
 Var
   Tamam : Boolean;
begin
   if not UserRight_Update(UserID, YetkiKodKontroller) then Exit;


   if DataSet.RecordCount=0 then
   Begin
     Lib_Macro.MacroMessage(Message_Attention,'Detayý gösterilecek veri bulunamadý !');
     Exit;
   End;

   Tamam:=False;
   
   Lib_HastaTakip_FormKontrol:=TLib_HastaTakip_FormKontrol.Create(Application);
   Try
     KayitModu:='Detay';
     AktifKayitNo:=DataSet.FieldByName('_RECORD_NO').AsString;
     Lib_HastaTakip_FormKontrol.ActiveRowNo:=AktifKayitNo;
     Lib_HastaTakip_FormKontrol.ShowModal;
     If Lib_HastaTakip_FormKontrol.KapanisModu='Tamam' Then Tamam:=True;
   finally
     Lib_HastaTakip_FormKontrol.Free;
     Lib_HastaTakip_FormKontrol:=nil;
   end;

   if Tamam then
   Begin
     DataGrid.Visible:=False;
     TimerVeriAc.Enabled:=True;
   end;

end;

procedure TLib_HastaTakip_FormKontroller.ActionKapatExecute(Sender: TObject);
begin
  Close;
end;

procedure TLib_HastaTakip_FormKontroller.ActionSilExecute(Sender: TObject);
begin
   if not UserRight_Delete(UserID, YetkiKodKontroller) then Exit;
  
   if DataSet.RecordCount=0 then
   Begin
     Lib_Macro.MacroMessage(Message_Attention,'Silinecek kayýt bulunamadý !');
     Exit;
   End;


  if Lib_Macro.MacroMessage(Message_Question,'Seçili kayýtlarý silmek istediðinizden eminmisiniz ?') then
  Begin
    SendSQL('DELETE from KONTROL Where ROWNO = '+Chr(39)+DataSet.FieldByName('_RECORD_NO').AsString+Chr(39));
    DataGrid.Visible:=False;
    AktifKayitNo :='';
    TimerVeriAc.Enabled:=True;
  end;
end;

procedure TLib_HastaTakip_FormKontroller.ActionYazdirExecute(Sender: TObject);
begin
  YaziciHazirla;
  DirektYazdir(AppHandle, ReportPath, 'HastaKontrolu.Txt',ActivePath);
end;

procedure TLib_HastaTakip_FormKontroller.ActionYeniExecute(Sender: TObject);
 Var
   Tamam : Boolean;
begin
   if not UserRight_Insert(UserID, YetkiKodKontroller) then Exit;

   Tamam:=False;
   Lib_HastaTakip_FormKontrol:=TLib_HastaTakip_FormKontrol.Create(Application);
   Try
     KayitModu:='Yeni';
     AktifKayitNo:=NewRowNo;
     Lib_HastaTakip_FormKontrol.ActiveRowNo:=AktifKayitNo;
     Lib_HastaTakip_FormKontrol.ShowModal;
     If Lib_HastaTakip_FormKontrol.KapanisModu='Tamam' Then Tamam:=True;
   finally
     Lib_HastaTakip_FormKontrol.Free;
     Lib_HastaTakip_FormKontrol:=nil;
   end;

   if Tamam then
   Begin
     DataGrid.Visible:=False;
     TimerVeriAc.Enabled:=True;
   end;
end;

procedure TLib_HastaTakip_FormKontroller.DataGridDblClick(Sender: TObject);
begin
  ActionDetayExecute(Self);
end;

procedure TLib_HastaTakip_FormKontroller.DataGridKeyPress(Sender: TObject; var Key: Char);
begin
  if Key=Chr(13) then
  Begin
    ActionDetayExecute(Self);  
  end;
end;

procedure TLib_HastaTakip_FormKontroller.FormCreate(Sender: TObject);
begin
  DataSet.CreateDataSet;
end;

procedure TLib_HastaTakip_FormKontroller.FormShow(Sender: TObject);
begin

  DataGrid.Visible:=False;
  AktifKayitNo :='';
  TimerVeriAc.Enabled:=True;
end;

procedure TLib_HastaTakip_FormKontroller.OBitBtn4Click(Sender: TObject);
begin
   HastaDetayiGoster(AktifHastaID);
end;

procedure TLib_HastaTakip_FormKontroller.SablonExecute(Sender: TObject);
Begin
  YaziciHazirla;
  YaziciSablonayari(AppHandle, ReportPath, 'HastaKontrolu.Txt',ActivePath);
end;

procedure TLib_HastaTakip_FormKontroller.TimerVeriAcTimer(Sender: TObject);
begin
  TimerVeriAc.Enabled:=False;
  VeriTabaniAc;
end;

end.
