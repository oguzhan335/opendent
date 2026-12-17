unit Lib_HastaTakip_AileGurubu;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, ActnList, Grids, DBGrids, ODBGrid, ExtCtrls, OBitBtn, DB, DBClient,
  StdCtrls, OLabel, OPanel;

type
  TLib_HastaTakip_FormAileGurubu = class(TOForm)
    OPanel1: TOPanel;
    OPanel4: TOPanel;
    DataSourceAileGurubu: TDataSource;
    AileGurubuID: TOLabel;
    Hasta: TOLabel;
    OLabel1: TOLabel;
    OLabel2: TOLabel;
    DataSetAileGurubu: TClientDataSet;
    DataSetKartHasta: TClientDataSet;
    DataSetHastaSec: TClientDataSet;
    PanelTool: TOPanel;
    OBitBtn3: TOBitBtn;
    OBitBtn4: TOBitBtn;
    OBitBtn5: TOBitBtn;
    OBitBtn1: TOBitBtn;
    Image27: TImage;
    Image2: TImage;
    Image3: TImage;
    OPanel2: TOPanel;
    OPanel7: TOPanel;
    GridAile: TODBGrid;
    OPanel3: TOPanel;
    ActionList1: TActionList;
    ActionEkle: TAction;
    ActionDetay: TAction;
    ActionKaldir: TAction;
    ActionKapat: TAction;
    procedure ActionKapatExecute(Sender: TObject);
    procedure ActionKaldirExecute(Sender: TObject);
    procedure ActionDetayExecute(Sender: TObject);
    procedure ActionEkleExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure GridAileKeyPress(Sender: TObject; var Key: Char);
    procedure ButtonKapatClick(Sender: TObject);
    procedure GridAileDblClick(Sender: TObject);
  private
    { Private declarations }
  public
    SecilenHastaID : String;
    { Public declarations }
  end;

var
  Lib_HastaTakip_FormAileGurubu: TLib_HastaTakip_FormAileGurubu;

implementation

uses _Lib_Const, Lib_Macro, Lib_MacroDB, _Libs_Search;

{$R *.dfm}

procedure TLib_HastaTakip_FormAileGurubu.ActionDetayExecute(Sender: TObject);
begin
  HastaDetayiGoster(DataSetAileGurubu.FieldByName('HASTA_ID').AsString);

end;

procedure TLib_HastaTakip_FormAileGurubu.ActionEkleExecute(Sender: TObject);
begin

  If HastaBul('2',DataSetKartHasta) Then
  Begin
    If Lib_Macro.MacroMessage(Message_Question,'Hastayý gruba eklemek istediðinizden eminmisiniz ?#Eðer hasta baþka bir aile grubunda ise ordan çýkarmýþ olursunuz') Then
    Begin
      SendSQL('Update KARTHASTA  Set AILEGURUBU = '+Chr(39)+AileGurubuID.Caption+Chr(39)
             +' Where HASTA_ID = '+Chr(39)+DataSetKartHasta.FieldByName('HASTA_ID').AsString+Chr(39));
      DataSetOpen(DataSetAileGurubu,'SELECT * From KARTHASTA WHERE AILEGURUBU = '+Chr(39)+AileGurubuID.Caption+Chr(39));
      ActiveControl:=GridAile;
    end;
  end;

end;

procedure TLib_HastaTakip_FormAileGurubu.ActionKaldirExecute(Sender: TObject);
 Var
  AileGrubu : String;
begin

  If not Lib_Macro.MacroMessage(Message_Question,'Hastayý aile grubundan çýkarmak istediðinize eminmisiniz ?') Then Exit;

  If not PanelTool.Visible Then Exit;
  If DataSetAileGurubu.IsEmpty Then Exit;

  If AktifHastaID=DataSetAileGurubu.FieldByName('HASTA_ID').AsString Then
  Begin
     Lib_Macro.MacroMessage(Message_Attention,Hasta.Caption+' ile ilgili hastaya ait aile grubu,#listesinden hastanýn kendisini çýkaramssýnýz !');
     Exit;
  End;

  DataSetAileGurubu.Edit;
  DataSetAileGurubu.FieldByName('AILEGURUBU').AsString:=NewRowNo;
  DataSetAileGurubu.Post;
  SaveTable(DataSetAileGurubu);

  DataSetOpen(DataSetAileGurubu,'SELECT * From KARTHASTA WHERE AILEGURUBU = '+Chr(39)+AileGurubuID.Caption+Chr(39));

end;

procedure TLib_HastaTakip_FormAileGurubu.ActionKapatExecute(Sender: TObject);
begin
  Close;

end;

procedure TLib_HastaTakip_FormAileGurubu.ButtonKapatClick(Sender: TObject);
begin
   SecilenHastaID:='Kapat';
   Close;
end;

procedure TLib_HastaTakip_FormAileGurubu.FormShow(Sender: TObject);
begin
  SecilenHastaID:='Kapat';
end;

procedure TLib_HastaTakip_FormAileGurubu.GridAileDblClick(Sender: TObject);
begin
  ActionDetayExecute(Self);
end;

procedure TLib_HastaTakip_FormAileGurubu.GridAileKeyPress(Sender: TObject; var Key: Char);
begin
  if Key=Chr(13) then ActionDetayExecute(Self);
end;

end.
