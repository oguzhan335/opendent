unit Lib_HastaTakip_EtiketBas;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Grids, ActnList, DBGrids, ODBGrid, OBitBtn, ExtCtrls, StdCtrls, OLabel,
  OPanel, DB, DBClient;

type
  TLib_HastaTakip_FormHastaEtiketBas = class(TOForm)
    DataSetListe: TClientDataSet;
    DataSourceListe: TDataSource;
    DataSetEtiket: TClientDataSet;
    DataSetKlinik: TClientDataSet;
    DataSetListeSec: TClientDataSet;
    DataSetEkle: TClientDataSet;
    ActionList1: TActionList;
    ActionEkle: TAction;
    ActionDetay: TAction;
    ActionSil: TAction;
    ActionTumunuSil: TAction;
    ActionYazdir: TAction;
    ActionSablon: TAction;
    ActionKapat: TAction;
    OPanel7: TOPanel;
    OPanel2: TOPanel;
    OPanel8: TOPanel;
    OPanel9: TOPanel;
    GridHastaKayit: TODBGrid;
    OPanel5: TOPanel;
    ImageLogo: TImage;
    OPanel12: TOPanel;
    OPanel1: TOPanel;
    OPanel4: TOPanel;
    OBitBtn3: TOBitBtn;
    Image6: TImage;
    OBitBtn9: TOBitBtn;
    Image2: TImage;
    OBitBtn7: TOBitBtn;
    Image5: TImage;
    OBitBtn8: TOBitBtn;
    Image7: TImage;
    OBitBtn5: TOBitBtn;
    Image1: TImage;
    OBitBtn1: TOBitBtn;
    Image3: TImage;
    OBitBtn6: TOBitBtn;
    OPanel3: TOPanel;
    DataSetEtiketROWNO: TStringField;
    DataSetEtiketUNVANI: TStringField;
    DataSetEtiketADRESI: TStringField;
    DataSetEtiketIL: TStringField;
    DataSetEtiketILCE: TStringField;
    DataSetEtiketEVTELEFONU: TStringField;
    DataSetEtiketISTELEFONU: TStringField;
    DataSetEtiketCEPTELEFONU: TStringField;
    DataSetEtiketFAX: TStringField;
    DataSetEtiketEMAIL: TStringField;
    DataSetEtiketUNVANI2: TStringField;
    DataSetEtiketADRESI2: TStringField;
    DataSetEtiketIL2: TStringField;
    DataSetEtiketILCE2: TStringField;
    DataSetEtiketEVTELEFONU2: TStringField;
    DataSetEtiketISTELEFONU2: TStringField;
    DataSetEtiketCEPTELEFONU2: TStringField;
    DataSetEtiketFAX2: TStringField;
    DataSetEtiketEMAIL2: TStringField;
    DataSetEtiketUNVANI3: TStringField;
    DataSetEtiketADRESI3: TStringField;
    DataSetEtiketIL3: TStringField;
    DataSetEtiketILCE3: TStringField;
    DataSetEtiketEVTELEFONU3: TStringField;
    DataSetEtiketISTELEFONU3: TStringField;
    DataSetEtiketCEPTELEFONU3: TStringField;
    DataSetEtiketFAX3: TStringField;
    DataSetEtiketEMAIL3: TStringField;
    procedure FormCreate(Sender: TObject);
    procedure ActionEkleExecute(Sender: TObject);
    procedure ActionDetayExecute(Sender: TObject);
    procedure ActionSilExecute(Sender: TObject);
    procedure ActionTumunuSilExecute(Sender: TObject);
    procedure ActionYazdirExecute(Sender: TObject);
    procedure ActionSablonExecute(Sender: TObject);
    procedure ActionKapatExecute(Sender: TObject);
    procedure GridHastaKayitTitleClick(Column: TColumn);
    procedure GridHastaKayitKeyPress(Sender: TObject; var Key: Char);
    procedure GridHastaKayitDblClick(Sender: TObject);
    procedure Action1Execute(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    Procedure YaziciHazirla;
    Procedure DataSetAc;
    { Public declarations }
  end;

var
  Lib_HastaTakip_FormHastaEtiketBas: TLib_HastaTakip_FormHastaEtiketBas;

implementation

uses _Lib_Const, Lib_MacroDB, Lib_Macro, _Libs_Search, Lib_MacroReport,
  _Lib_RightCode;

{$R *.dfm}

Procedure TLib_HastaTakip_FormHastaEtiketBas.YaziciHazirla;
 Var
  ROWNO,Colum :Integer;
Begin
 If DataSetListe.Active Then
 Begin
  DataSetEtiket.EmptyDataSet;
  DataSetEtiket.Open;

  DataSourceListe.DataSet:=nil;
  DataSetListe.First;
  ROWNO:=0;
  Repeat
    ROWNO:=ROWNO+1;
    DataSetEtiket.Insert;
    DataSetEtiket.FieldByName('ROWNO').AsString:=IntToStr(ROWNO);
    for Colum:=1 to 3 do
    Begin
       if not DataSetListe.Eof then
       Begin
         DataSetEtiket.FieldByName('UNVANI'+IntToStr(Colum)).AsString:=DataSetListe.FieldByName('UNVANI').AsString;
         DataSetEtiket.FieldByName('ADRESI'+IntToStr(Colum)).AsString:=DataSetListe.FieldByName('ADRESI').AsString;
         DataSetEtiket.FieldByName('IL'+IntToStr(Colum)).AsString:=DataSetListe.FieldByName('IL').AsString;
         DataSetEtiket.FieldByName('ILCE'+IntToStr(Colum)).AsString:=DataSetListe.FieldByName('ILCE').AsString;
         DataSetEtiket.FieldByName('EVTELEFONU'+IntToStr(Colum)).AsString:=DataSetListe.FieldByName('EVTELEFONU').AsString;
         DataSetEtiket.FieldByName('ISTELEFONU'+IntToStr(Colum)).AsString:=DataSetListe.FieldByName('ISTELEFONU').AsString;
         DataSetEtiket.FieldByName('CEPTELEFONU'+IntToStr(Colum)).AsString:=DataSetListe.FieldByName('CEPTELEFONU').AsString;
         DataSetEtiket.FieldByName('FAX'+IntToStr(Colum)).AsString:=DataSetListe.FieldByName('FAX').AsString;
         DataSetEtiket.FieldByName('EMAIL'+IntToStr(Colum)).AsString:=DataSetListe.FieldByName('EMAIL').AsString;
         DataSetListe.Next;
       end;
    end;
    DataSetEtiket.Post;
  Until DataSetListe.Eof;
  DataSourceListe.DataSet:=DataSetListe;
  DataSetListe.First;
 end;
end;


Procedure TLib_HastaTakip_FormHastaEtiketBas.DataSetAc;
 Var
  SubeFiltresi : String;
Begin
  SubeFiltresi:='';
  if AktifSube_ID<>'none' then SubeFiltresi:= ' And ETIKETLISTESI.SUBE_ID = '+Chr(39)+AktifSube_ID+Chr(39);


  DataSetOpen(DataSetListe,'Select * From ETIKETLISTESI,KARTHASTA Where '
                           +'KARTHASTA.HASTA_ID = ETIKETLISTESI.HASTAID'
                           +SubeFiltresi
                           +' Order By UNVANI');

end;

procedure TLib_HastaTakip_FormHastaEtiketBas.Action1Execute(Sender: TObject);
begin
  If Lib_Macro.MacroMessage(Message_Question,'Seçili olmayan listeyi silmek istediðinizden eminmisiniz ?') Then
  Begin
    DataSetListe.First;
    Repeat
      If DataSetListe.FieldByName('SECIM').AsString<>'True' Then SendSQL('Delete From ETIKETLISTESI Where ROWNO = '+Chr(39)+DataSetliste.FieldByName('ROWNO').AsString+Chr(39));
      DataSetListe.Next;
    until DataSetListe.Eof;
    DataSetAc;
    DataSetListe.First;
  end;
end;

procedure TLib_HastaTakip_FormHastaEtiketBas.ActionDetayExecute(
  Sender: TObject);
begin
   HastaDetayiGoster(DataSetListe.FieldByName('HASTA_ID').AsString);

end;

procedure TLib_HastaTakip_FormHastaEtiketBas.ActionEkleExecute(Sender: TObject);
 Var
  Sayac : Integer;
  RefNo : String;
  BosNumara : String;
begin
  If not UserRight_Insert(UserID,YetkiKodEtiketBasma) Then Exit;

  ActiveControl:=nil;
  if HastaBul('3',DataSetListeSec) then
  Begin
    DataSetOpen(DataSetEkle,'Select * From ETIKETLISTESI Where ROWNO = '+Chr(39)+'0'+Chr(39));
    Sayac:=0;
    BosNumara:=NewRowNo;
    DataSetListeSec.First;
    Repeat
      inc(Sayac);
      DataSetEkle.Insert;
      DataSetEkle.FieldByName('ROWNO').AsString:=BosNumara+IntToStr(Sayac);
      DataSetEkle.FieldByName('HASTAID').AsString:=DataSetListeSec.FieldByName('HASTA_ID').AsString;
      DataSetEkle.Post;
      SaveTable_NoCursor(DataSetEkle);
      DataSetListeSec.Next;
    until DataSetListeSec.Eof;
    DataSetAc;
  end;
  ActiveControl:=GridHastaKayit;

end;

procedure TLib_HastaTakip_FormHastaEtiketBas.ActionKapatExecute(
  Sender: TObject);
begin
  Close;
end;

procedure TLib_HastaTakip_FormHastaEtiketBas.ActionSablonExecute(
  Sender: TObject);
begin

  YaziciHazirla;

  ReportDataSetDelete(ActivePath);
  XMLDataSetKaydet(DataSetKlinik, ImageLogo.Picture.Graphic,ActivePath,DataSetEtiket,4);
  YaziciSablonayari(AppHandle, ReportPath,'AdresEtiketi.Txt',ActivePath);

end;

procedure TLib_HastaTakip_FormHastaEtiketBas.ActionSilExecute(Sender: TObject);
begin

  If not UserRight_Delete(UserID,YetkiKodEtiketBasma) Then Exit;

  If Lib_Macro.MacroMessage(Message_Question,'Seçili listeyi silmek istediðinizden emin misiniz ?') Then
  Begin
    DataSetListe.First;
    Repeat
      If DataSetListe.FieldByName('SECIM').AsString='True' Then SendSQL('Delete From ETIKETLISTESI Where ROWNO = '+Chr(39)+DataSetliste.FieldByName('ROWNO').AsString+Chr(39));
      DataSetListe.Next;
    until DataSetListe.Eof;
    DataSetAc;
    DataSetListe.First;
  end;

end;

procedure TLib_HastaTakip_FormHastaEtiketBas.ActionTumunuSilExecute(
  Sender: TObject);
begin
  If not UserRight_Delete(UserID,YetkiKodEtiketBasma) Then Exit;

  If Lib_Macro.MacroMessage(Message_Question,'Tüm listeyi silmek istediðinizden emin misiniz ?') Then
  Begin
    SendSQL('Delete From ETIKETLISTESI');
    DataSetAc;
  end;

end;

procedure TLib_HastaTakip_FormHastaEtiketBas.ActionYazdirExecute(
  Sender: TObject);
begin
  YaziciHazirla;
  ReportDataSetDelete(ActivePath);
  XMLDataSetKaydet(DataSetKlinik, ImageLogo.Picture.Graphic, ActivePath,DataSetEtiket,4);
  DirektYazdir(AppHandle, ReportPath,'AdresEtiketi.Txt',ActivePath);

end;

procedure TLib_HastaTakip_FormHastaEtiketBas.FormCreate(Sender: TObject);
begin
  DataSetEtiket.CreateDataSet;
end;

procedure TLib_HastaTakip_FormHastaEtiketBas.FormShow(Sender: TObject);
begin
  DataSetAc;
end;

procedure TLib_HastaTakip_FormHastaEtiketBas.GridHastaKayitDblClick(Sender: TObject);
begin
   ActionDetayExecute(Self);
end;

procedure TLib_HastaTakip_FormHastaEtiketBas.GridHastaKayitKeyPress(Sender: TObject;
  var Key: Char);
begin
   if Key=Chr(13) then ActionDetayExecute(Self);
end;



procedure TLib_HastaTakip_FormHastaEtiketBas.GridHastaKayitTitleClick(Column: TColumn);
begin
  if Column.Index>0 then
  Begin
    GridHastaKayit.SelectCol:=Column.Index;
    If not DataSetListe.Active Then Exit;
    If DataSetListe.RecordCount=0 Then Exit;
    DataSetListe.IndexName:=DataSetListe.IndexDefs[GridHastaKayit.SelectCol].Name;
    DataSetListe.First;
  end;
end;

end.
