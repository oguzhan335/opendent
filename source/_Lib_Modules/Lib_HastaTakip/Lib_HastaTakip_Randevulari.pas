unit Lib_HastaTakip_Randevulari;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, ExtCtrls, OBitBtn, OPanel, ActnList, StdCtrls, OLabel, Grids,
  DBGrids, ODBGrid, DB, DBClient;

type
  TLib_HastaTakip_FormRandevulari = class(TOForm)
    OPanel1: TOPanel;
    ActionList1: TActionList;
    ActionKapat: TAction;
    OPanel3: TOPanel;
    OBitBtn6: TOBitBtn;
    HastaAdi: TOLabel;
    Label11: TLabel;
    ImageLogo: TImage;
    DataSource: TDataSource;
    DataSet: TClientDataSet;
    DataSetKlinik: TClientDataSet;
    OPanel5: TOPanel;
    OBitBtn1: TOBitBtn;
    DataSetDoktor: TClientDataSet;
    DataSetPersonel: TClientDataSet;
    OPanel4: TOPanel;
    GridHastaKayit: TODBGrid;
    OPanel25: TOPanel;
    OPanel2: TOPanel;
    procedure FormShow(Sender: TObject);
    procedure OBitBtn6Click(Sender: TObject);
    procedure ActionKapatExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Lib_HastaTakip_FormRandevulari: TLib_HastaTakip_FormRandevulari;

implementation

{$R *.dfm}

Uses Lib_MacroDB, _Libs_Search, _Lib_Const;

procedure TLib_HastaTakip_FormRandevulari.ActionKapatExecute(Sender: TObject);
begin
  Close;
end;

procedure TLib_HastaTakip_FormRandevulari.FormShow(Sender: TObject);
 Var
   Kaynak:String;
   CariID:String;
   CariTur:String;
begin
  DataSetOpen(DataSet,'Select * From RANDEVU Where HASTAID = '+Chr(39)+AktifHastaID+Chr(39)+' Order by TARIH Desc, SAATSTART Desc');

  DataSetOpen(DataSetPersonel,'Select * From KARTPERSONEL');
  DataSetOpen(DataSetDoktor,'Select * From KARTDOKTOR');

  If DataSet.RecordCount>0 Then
  Begin
    DataSet.First;
    Repeat
      DataSet.Edit;
      Kaynak:='';
      CariTur:=Copy(DataSet.FieldByName('KAYNAKID').AsString,1,3);
      CariID:=Copy(DataSet.FieldByName('KAYNAKID').AsString,5,Length(DataSet.FieldByName('KAYNAKID').AsString)-4);
      if CariTur='PER' then
      Begin
        DataSetPersonel.Filter:='CARI_ID='+Chr(39)+CariID+Chr(39);
        DataSetPersonel.Filtered:=True;
        Kaynak:=DataSetPersonel.FieldByName('UNVANI').AsString;
      end;
      if CariTur='DOK' then
      Begin
        DataSetDoktor.Filter:='CARI_ID='+Chr(39)+CariID+Chr(39);
        DataSetDoktor.Filtered:=True;
        Kaynak:=DataSetDoktor.FieldByName('UNVANI').AsString;
      end;
      DataSet.FieldByName('KAYNAK').AsString:=Kaynak;
      DataSet.Post;
      DataSet.Next;
    until DataSet.Eof;
  end;
  DataSet.First;

end;

procedure TLib_HastaTakip_FormRandevulari.OBitBtn6Click(Sender: TObject);
begin
  HastaDetayiGoster(AktifHastaID);
end;

end.
