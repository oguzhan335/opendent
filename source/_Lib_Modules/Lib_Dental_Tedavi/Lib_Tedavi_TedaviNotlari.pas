unit Lib_Tedavi_TedaviNotlari;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, Grids, DBGrids, ODBGrid, ExtCtrls, OBitBtn, OPanel, DB, DBClient,
  ActnList;

type
  TLib_Tedavi_Form_TedaviNotlari = class(TOForm)
    ActionList1: TActionList;
    ActionKapat: TAction;
    ActionYeni: TAction;
    ActionDetay: TAction;
    ActionSil: TAction;
    DataSet: TClientDataSet;
    DataSource: TDataSource;
    PanelDisbilgisi: TOPanel;
    OPanel32: TOPanel;
    OBitBtn65: TOBitBtn;
    OBitBtn66: TOBitBtn;
    OBitBtn67: TOBitBtn;
    ButtonKapa: TOBitBtn;
    Image1: TImage;
    Image2: TImage;
    OPanel3: TOPanel;
    OPanel20: TOPanel;
    GridKisaNotlar: TODBGrid;
    procedure GridKisaNotlarKeyPress(Sender: TObject; var Key: Char);
    procedure GridKisaNotlarDblClick(Sender: TObject);
    procedure ActionSilExecute(Sender: TObject);
    procedure ActionDetayExecute(Sender: TObject);
    procedure ActionYeniExecute(Sender: TObject);
    procedure ActionKapatExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    AktifDoktor : String;
    Procedure KayitAc;    
    { Public declarations }
  end;

var
  Lib_Tedavi_Form_TedaviNotlari: TLib_Tedavi_Form_TedaviNotlari;

implementation

uses _Lib_Const, Lib_MacroDB, Lib_Tedavi_KisaNot, _Lib_RightCode;

{$R *.dfm}

Procedure TLib_Tedavi_Form_TedaviNotlari.KayitAc;
Var
  AktifRowNo : String;
  Tamam : Boolean;
begin

     ActiveControl:=nil;
     AktifRowNo := '0';
     Tamam:=False;
     
     Lib_Tedavi_Form_KisaNot:=TLib_Tedavi_Form_KisaNot.Create(Application);
     Try
       if KayitModu='Insert' then Lib_Tedavi_Form_KisaNot.AktifRowNo:='0';
       if KayitModu='Edit' then Lib_Tedavi_Form_KisaNot.AktifRowNo:=DataSet.FieldByName('ROWNO').AsString;
       Lib_Tedavi_Form_KisaNot.DoktorAdi:=AktifDoktor;
       Lib_Tedavi_Form_KisaNot.KapanisModu:='Iptal';
       Lib_Tedavi_Form_KisaNot.ShowModal;
       AktifRowNo:=Lib_Tedavi_Form_KisaNot.AktifRowNo;
       If Lib_Tedavi_Form_KisaNot.KapanisModu='Tamam' Then Tamam:=True;
     finally
       Lib_Tedavi_Form_KisaNot.Free;
       Lib_Tedavi_Form_KisaNot:=nil;
     end;

     if Tamam then
     Begin
       DataSetOpen(DataSet,'Select * From IZLEMNOTLARI Where '
                 +'HASTAID = '+Chr(39)+AktifHastaID+Chr(39)
                 +' Order By TARIH Desc');
       DataSet.Locate('ROWNO',AktifRowNo,[loCaseInsensitive]);
     end;

end;

procedure TLib_Tedavi_Form_TedaviNotlari.ActionDetayExecute(Sender: TObject);
begin
  if DataSet.RecordCount=0 then Exit;
  KayitModu:='Edit';
  KayitAc;
end;

procedure TLib_Tedavi_Form_TedaviNotlari.ActionKapatExecute(Sender: TObject);
begin
  Close;
end;

procedure TLib_Tedavi_Form_TedaviNotlari.ActionSilExecute(Sender: TObject);
begin
  if not Lib_MacroDB.UserRight_Delete(UserID,YetkiKodTedavi) then Exit;

  DeleteTable(DataSet);

end;

procedure TLib_Tedavi_Form_TedaviNotlari.ActionYeniExecute(Sender: TObject);
begin
  if not Lib_MacroDB.UserRight_Insert(UserID, YetkiKodTedavi) then Exit;
  KayitModu:='Insert';
  KayitAc;
end;

procedure TLib_Tedavi_Form_TedaviNotlari.FormShow(Sender: TObject);
begin   
  DataSetOpen(DataSet,'Select * From IZLEMNOTLARI Where '
                 +'HASTAID = '+Chr(39)+AktifHastaID+Chr(39)
                 +' Order By TARIH Desc');

end;

procedure TLib_Tedavi_Form_TedaviNotlari.GridKisaNotlarDblClick(Sender: TObject);
begin
  ActionDetayExecute(Self);
end;

procedure TLib_Tedavi_Form_TedaviNotlari.GridKisaNotlarKeyPress(Sender: TObject;
  var Key: Char);
begin
  If Key=Chr(13) Then
  Begin
    ActionDetayExecute(Self);
  end;

end;

End.
