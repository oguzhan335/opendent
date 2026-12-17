unit Lib_HastaTakip_GonderdigiReferansala;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, ActnList, XPStyleActnCtrls, ActnMan, DB, DBClient, Oimage, ExtCtrls,
  OBitBtn, Grids, DBGrids, ODBGrid, StdCtrls, OLabel, OPanel;

type
  TLib_HastaTakip_FormGonderdigiReferanslar = class(TOForm)
    OPanel1: TOPanel;
    OPanel10: TOPanel;
    OBitBtn2: TOBitBtn;
    DataSource: TDataSource;
    OPanel2: TOPanel;
    OLabel1: TOLabel;
    LabelSayi: TOLabel;
    DataSet: TClientDataSet;
    HastaAdi: TOLabel;
    ActionList1: TActionList;
    ActionKapat: TAction;
    OPanel4: TOPanel;
    GridHastaKayit: TODBGrid;
    OPanel3: TOPanel;
    OPanel5: TOPanel;
    OLabel2: TOLabel;
    procedure ActionKapatExecute(Sender: TObject);
    procedure GridHastaKayitKeyPress(Sender: TObject; var Key: Char);
    procedure GridHastaKayitDblClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Lib_HastaTakip_FormGonderdigiReferanslar: TLib_HastaTakip_FormGonderdigiReferanslar;

implementation

uses Lib_MacroDB, _Libs_Search, _Lib_Const;

{$R *.dfm}

procedure TLib_HastaTakip_FormGonderdigiReferanslar.ActionKapatExecute(
  Sender: TObject);
begin
   Close;
end;

procedure TLib_HastaTakip_FormGonderdigiReferanslar.FormShow(Sender: TObject);
begin
  GridHastaKayit.Visible:=False;
  DataSetOpen(DataSet,'Select HASTA_ID, UNVANI From KARTHASTA Where '
               +'REFERANSI = '+Chr(39)+AktifHastaID+Chr(39));
  LabelSayi.Caption:=IntToStr(DataSet.RecordCount);
  If DataSet.RecordCount>0 Then GridHastaKayit.Visible:=True;
end;

procedure TLib_HastaTakip_FormGonderdigiReferanslar.GridHastaKayitDblClick(Sender: TObject);
begin
  HastaDetayiGoster(DataSet.FieldByName('HASTA_ID').AsString);
end;

procedure TLib_HastaTakip_FormGonderdigiReferanslar.GridHastaKayitKeyPress(Sender: TObject;
  var Key: Char);
begin
    If Key=Chr(13) Then HastaDetayiGoster(DataSet.FieldByName('HASTA_ID').AsString);
end;

end.
