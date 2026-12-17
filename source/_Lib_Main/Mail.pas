unit Mail;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  ExtCtrls, ActnList, DB, DBClient, OMemo, OEdit, StdCtrls, ODBMemo, Mask,
  ODBEdit, DBCtrls, OBitBtn, ODBtext, Grids, DBGrids, ODBGrid,
  AdvCircularProgress, Oimage, OLabel, ComCtrls, OPanel;

type
  TFormMail = class(TOForm)
    DataSourceMesajlar: TDataSource;
    DataSourceGonder: TDataSource;
    DataSetMesajlar: TClientDataSet;
    DataSetGonder: TClientDataSet;
    DataSetDetay: TClientDataSet;
    DataSetKullaniciSec: TClientDataSet;
    ActionList1: TActionList;
    ActionKapat: TAction;
    TimerGelenKutusuAc: TTimer;
    TimerGonderilenKutusuAc: TTimer;
    OPanel2: TOPanel;
    PageGelen: TPageControl;
    TabGelen1: TTabSheet;
    PanelGelenler: TOPanel;
    OPanel8: TOPanel;
    OPanel45: TOPanel;
    PanelMesajimYok: TOPanel;
    OLabel4: TOLabel;
    Oimage25: TOimage;
    PanelGridGelen: TOPanel;
    AdvCircularProgress2: TAdvCircularProgress;
    GridGelenler: TODBGrid;
    OPanel29: TOPanel;
    TabGelen2: TTabSheet;
    PanelGelenMesaj: TOPanel;
    OPanel46: TOPanel;
    TabGelen3: TTabSheet;
    OPanel39: TOPanel;
    OPanel51: TOPanel;
    TabGelenGonderildi: TTabSheet;
    OPanel17: TOPanel;
    Oimage15: TOimage;
    OLabel9: TOLabel;
    TabGonderimYeni: TTabSheet;
    OPanel36: TOPanel;
    OPanel18: TOPanel;
    OPanel54: TOPanel;
    TabGonderilenler: TTabSheet;
    GridGonderileneler: TOPanel;
    OPanel21: TOPanel;
    PanelGonderilenYok: TOPanel;
    OLabel12: TOLabel;
    Oimage24: TOimage;
    PanelGridGonderilen: TOPanel;
    AdvCircularProgress1: TAdvCircularProgress;
    GridGondcerileneler: TODBGrid;
    OPanel23: TOPanel;
    TabDetay: TTabSheet;
    OPanel33: TOPanel;
    OPanel30: TOPanel;
    OPanel31: TOPanel;
    OPanel1: TOPanel;
    OPanel25: TOPanel;
    TabTopluMesaj: TTabSheet;
    OPanel43: TOPanel;
    OPanel32: TOPanel;
    OPanel3: TOPanel;
    OPanel5: TOPanel;
    OPanel34: TOPanel;
    OBitBtn26: TOBitBtn;
    OBitBtn27: TOBitBtn;
    OBitBtn28: TOBitBtn;
    OBitBtn29: TOBitBtn;
    OBitBtn30: TOBitBtn;
    OBitBtn50: TOBitBtn;
    Image4: TImage;
    Image5: TImage;
    Image6: TImage;
    Image7: TImage;
    OPanel14: TOPanel;
    Image3: TImage;
    OPanel9: TOPanel;
    OPanel6: TOPanel;
    OPanel13: TOPanel;
    OPanel12: TOPanel;
    dere: TOPanel;
    Oimage3: TOimage;
    OPanel10: TOPanel;
    OPanel48: TOPanel;
    Oimage2: TOimage;
    ODBEdit1: TODBEdit;
    OPanel49: TOPanel;
    OBitBtn10: TOBitBtn;
    Oimage1: TOimage;
    OPanel15: TOPanel;
    EditKime: TODBtext;
    OPanel11: TOPanel;
    OBitBtn9: TOBitBtn;
    OPanel55: TOPanel;
    OPanel56: TOPanel;
    OPanel27: TOPanel;
    ODBMemo1: TODBMemo;
    ODBMemo2: TODBMemo;
    OPanel44: TOPanel;
    OPanel57: TOPanel;
    OPanel58: TOPanel;
    Oimage4: TOimage;
    Oimage5: TOimage;
    Oimage6: TOimage;
    OPanel62: TOPanel;
    OPanel63: TOPanel;
    OPanel64: TOPanel;
    OPanel22: TOPanel;
    OPanel19: TOPanel;
    OPanel41: TOPanel;
    OBitBtn51: TOBitBtn;
    OPanel65: TOPanel;
    OPanel66: TOPanel;
    Oimage7: TOimage;
    OPanel68: TOPanel;
    Oimage8: TOimage;
    OPanel69: TOPanel;
    EditTopluKonu: TOEdit;
    OPanel70: TOPanel;
    Oimage9: TOimage;
    OLabel5: TOLabel;
    OPanel35: TOPanel;
    OPanel37: TOPanel;
    EditTopluMesaj: TOMemo;
    OPanel24: TOPanel;
    OPanel77: TOPanel;
    OPanel4: TOPanel;
    OPanel75: TOPanel;
    OPanel72: TOPanel;
    Oimage11: TOimage;
    OPanel73: TOPanel;
    OPanel40: TOPanel;
    Oimage10: TOimage;
    OPanel42: TOPanel;
    OPanel76: TOPanel;
    Sil: TOBitBtn;
    Image1: TImage;
    OBitBtn6: TOBitBtn;
    OPanel47: TOPanel;
    OPanel50: TOPanel;
    DBMemo1: TDBMemo;
    OPanel20: TOPanel;
    OLabel1: TOLabel;
    OPanel79: TOPanel;
    LabelOkunmayan: TOLabel;
    OPanel82: TOPanel;
    OLabel2: TOLabel;
    LabelYeniMesaj: TOLabel;
    OPanel86: TOPanel;
    OPanel16: TOPanel;
    OPanel52: TOPanel;
    OPanel53: TOPanel;
    DBMemo2: TDBMemo;
    OPanel7: TOPanel;
    OPanel26: TOPanel;
    OPanel28: TOPanel;
    Oimage12: TOimage;
    OPanel78: TOPanel;
    Oimage13: TOimage;
    OPanel87: TOPanel;
    Oimage14: TOimage;
    OPanel89: TOPanel;
    OBitBtn7: TOBitBtn;
    Oimage16: TOimage;
    ODBtext6: TODBtext;
    ODBtext7: TODBtext;
    ODBtext4: TODBtext;
    LabelToluGonderen: TODBtext;
    ODBtext1: TODBtext;
    ODBtext10: TODBtext;
    ODBtext8: TODBtext;
    ODBtext2: TODBtext;
    OPanel59: TOPanel;
    OPanel60: TOPanel;
    ODBtext3: TODBtext;
    OPanel38: TOPanel;
    ODBtext5: TODBtext;
    procedure GridGelenlerDblClick(Sender: TObject);
    procedure TimerGonderilenKutusuAcTimer(Sender: TObject);
    procedure OBitBtn26Click(Sender: TObject);
    procedure GridGondcerilenelerDblClick(Sender: TObject);
    procedure TimerGelenKutusuAcTimer(Sender: TObject);
    procedure ActionKapatExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ButtonTumClick(Sender: TObject);
    procedure OBitBtn51Click(Sender: TObject);
    procedure OBitBtn3Click(Sender: TObject);
    procedure OBitBtn6Click(Sender: TObject);
    procedure OBitBtn7Click(Sender: TObject);
    procedure OBitBtn10Click(Sender: TObject);
    procedure OBitBtn13Click(Sender: TObject);
    procedure OBitBtn14Click(Sender: TObject);
    procedure SilClick(Sender: TObject);
  private
    { Private declarations }
  public
    Procedure GonderilenKutusuAc;
    Procedure GelenKutusuAc;
    Procedure GelenKutusunuAc;    
    { Public declarations }
  end;

var
  FormMail: TFormMail;

implementation

uses Lib_MacroDB, Lib_Macro, _Lib_Const, _Libs_Search;

{$R *.dfm}

Procedure TFormMail.GonderilenKutusuAc;
 Var
  Sayac : Integer;
begin
  DataSetOpen(DataSetMesajlar,'Select * FROM KULLANICIMESAJLARI Where '
                   +' GONDERNKULLANICIID = '+Chr(39)+UserID+Chr(39)
                   +' AND GONDERENSILDI <> '+Chr(39)+'True'+Chr(39)
                   +' Order By TARIH Desc, SAAT Desc');
  If DataSetMesajlar.RecordCount=0 Then PanelGridGonderilen.Visible:=False Else PanelGridGonderilen.Visible:=True;
  Sayac := 0;
  DataSetMesajlar.First;
  If DataSetMesajlar.RecordCount>0 Then
  Repeat
    If DataSetMesajlar.FieldByName('OKUNDU').AsString='False' Then Inc(Sayac);
    DataSetMesajlar.Next;
  Until DataSetMesajlar.Eof;
  DataSetMesajlar.First;
  LabelOkunmayan.Caption:=IntToStr(Sayac);
  GridGondcerileneler.Visible:=True;
  if PanelGridGonderilen.Visible then ActiveControl:=GridGondcerileneler;
end;



Procedure TFormMail.GelenKutusuAc;
 Var
  Sayac: Integer;
Begin
  DataSetOpen(DataSetMesajlar,'Select * FROM KULLANICIMESAJLARI Where '
                   +' KULLANICIID = '+Chr(39)+UserID+Chr(39)
                   +' AND ALICISILDI <> '+Chr(39)+'True'+Chr(39)
                   +' Order By TARIH Desc, SAAT Desc');
  If DataSetMesajlar.RecordCount=0 Then PanelGridGelen.Visible:=False Else PanelGridGelen.Visible:=True;
  Sayac := 0;
  DataSetMesajlar.First;
  If DataSetMesajlar.RecordCount>0 Then
  Repeat
    If DataSetMesajlar.FieldByName('OKUNDU').AsString='False' Then Inc(Sayac);
    DataSetMesajlar.Next;
  Until DataSetMesajlar.Eof;
  DataSetMesajlar.First;
  LabelYeniMesaj.Caption:=IntToStr(Sayac);
  GridGelenler.Visible:=True;
  if PanelGridGelen.Visible then ActiveControl:=GridGelenler;
End;

Procedure TFormMail.GelenKutusunuAc;
Begin
  LabelYeniMesaj.Caption:='0';
  PageGelen.ActivePage:=TabGelen1;
  GridGelenler.Visible:=False;
  PanelGridGelen.Visible:=True;
  TimerGelenKutusuAc.Enabled:=True;
end;

procedure TFormMail.OBitBtn3Click(Sender: TObject);
begin
  LabelOkunmayan.Caption:='0';
  PageGelen.ActivePage:=TabGonderilenler;
  GridGondcerileneler.Visible:=False;
  PAnelGridGonderilen.Visible:=True;
  TimerGonderilenKutusuAc.Enabled:=True;
end;

procedure TFormMail.OBitBtn51Click(Sender: TObject);
Var Sayac:Integer;
    Kime : String;
begin
   DataSetOpen(DataSetGonder,'Select * FROM KULLANICIMESAJLARI Where '
                   +'ROWNO = '+Chr(39)+'0'+Chr(39));
   Sayac:=0;

   If KullaniciSec('2',DataSetKullaniciSec) Then
   Begin
     DataSetKullaniciSec.First;
     Repeat
       DataSetGonder.Insert;
       DataSetGonder.FieldByName('ROWNO').AsString:='KO'+IntToStr(Sayac)+NewRowNo;
       DataSetGonder.FieldByName('TARIH').AsString:=DateToStr(Date);
       DataSetGonder.FieldByName('SAAT').AsString:=TimeToStr(Time);
       DataSetGonder.FieldByName('GONDERNKULLANICIID').AsString:=UserID;
       DataSetGonder.FieldByName('GONDEREN').AsString:=UserName;
       DataSetGonder.FieldByName('OKUNDU').AsString:='False';
       DataSetGonder.FieldByName('GONDERENSILDI').AsString:='False';
       DataSetGonder.FieldByName('ALICISILDI').AsString:='False';
       If DataSetKullaniciSec.FieldByName('UNVANI').AsString<>'' Then Kime := DataSetKullaniciSec.FieldByName('UNVANI').AsString
         else Kime := DataSetKullaniciSec.FieldByName('KULLANICIADI').AsString;

       DataSetGonder.FieldByName('KULLANICIID').AsString:=DataSetKullaniciSec.FieldByName('ROWNO').AsString;
       DataSetGonder.FieldByName('KIME').AsString:=Kime;
       DataSetGonder.FieldByName('MESAJ').AsString:=EditTopluMesaj.Text;
       DataSetGonder.FieldByName('KONU').AsString:=EditTopluKonu.Text;
       DataSetGonder.Post;
       SaveTable(DataSetGonder);
       Inc(Sayac);
       DataSetKullaniciSec.Next;
     Until DataSetKullaniciSec.Eof;
     PageGelen.ActivePage:=TabGelenGonderildi;     
   end;

end;

procedure TFormMail.OBitBtn26Click(Sender: TObject);
begin
   GelenKutusunuAc;
end;

procedure TFormMail.GridGelenlerDblClick(Sender: TObject);
begin
  If DataSetMesajlar.IsEmpty Then Exit;
  PageGelen.ActivePage:=TabGelen2;
  DataSetOpen(DataSetMesajlar,'Select * FROM KULLANICIMESAJLARI Where '
                 +' KULLANICIID = '+Chr(39)+UserID+Chr(39)
                 +' AND ROWNO = '+Chr(39)+DataSetMesajlar.FieldByName('ROWNO').AsString+Chr(39));

  DataSetMesajlar.Edit;
  DataSetMesajlar.FieldByName('OKUNDU').AsString:='True';
  DataSetMesajlar.Post;
  SaveTable(DataSetmesajlar);
end;

procedure TFormMail.OBitBtn6Click(Sender: TObject);
begin
PageGelen.ActivePage:=TabGelen3;
DataSetOpen(DataSetGonder,'Select * FROM KULLANICIMESAJLARI Where '
                   +'ROWNO = '+Chr(39)+'0'+Chr(39));
DataSetGonder.Insert;
DataSetGonder.FieldByName('ROWNO').AsString:=NewRowNo;
DataSetGonder.FieldByName('TARIH').AsString:=DateToStr(Date);
DataSetGonder.FieldByName('SAAT').AsString:=TimeToStr(Time);
DataSetGonder.FieldByName('KULLANICIID').AsString:=DataSetMesajlar.FieldByName('GONDERNKULLANICIID').AsString;
DataSetGonder.FieldByName('KIME').AsString:=DataSetMesajlar.FieldByName('GONDEREN').AsString;
DataSetGonder.FieldByName('GONDERNKULLANICIID').AsString:=UserID;
DataSetGonder.FieldByName('KONU').AsString:=DataSetMesajlar.FieldByName('KONU').AsString;
DataSetGonder.FieldByName('GONDEREN').AsString:=UserName;
DataSetGonder.FieldByName('MESAJ').AsString:='Cevap : '+#13#10+#13#10+DataSetMesajlar.FieldByName('MESAJ').AsString;
DataSetGonder.FieldByName('OKUNDU').AsString:='False';
DataSetGonder.FieldByName('GONDERENSILDI').AsString:='False';
DataSetGonder.FieldByName('ALICISILDI').AsString:='False';
DataSetGonder.FieldByName('CHECKBOX').AsString:='False';
DataSetGonder.Post;
DataSetGonder.Edit;

end;

procedure TFormMail.OBitBtn7Click(Sender: TObject);
begin
  If EditKime.Caption='' Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'Eksik Bilgi Girdiniz !');
    Exit;
  End;
  DataSetGonder.Post;
  SaveTable(DataSetGonder);
  PageGelen.ActivePage:=TabGelenGonderildi;
end;

procedure TFormMail.OBitBtn10Click(Sender: TObject);
Var Kime : String;
begin

   If KullaniciSec('1',DataSetKullaniciSec) Then
   Begin
     DataSetGonder.Edit;
     DataSetGonder.FieldByName('KULLANICIID').AsString:=DataSetKullaniciSec.FieldByName('ROWNO').AsString;
     If DataSetKullaniciSec.FieldByName('UNVANI').AsString<>'' Then
        Kime := DataSetKullaniciSec.FieldByName('UNVANI').AsString
        else Kime := DataSetKullaniciSec.FieldByName('KULLANICIADI').AsString;
     DataSetGonder.FieldByName('KIME').AsString:=Kime;
     DataSetGonder.Post;
     DataSetGonder.Edit;
   end;

end;

procedure TFormMail.OBitBtn13Click(Sender: TObject);
begin
  PageGelen.ActivePage:=TabGonderimYeni;
  DataSetOpen(DataSetGonder,'Select * FROM KULLANICIMESAJLARI Where '
                           +'ROWNO = '+Chr(39)+'0'+Chr(39));
  DataSetGonder.Insert;
  DataSetGonder.FieldByName('ROWNO').AsString:=NewRowNo;
  DataSetGonder.FieldByName('TARIH').AsString:=DateToStr(Date);
  DataSetGonder.FieldByName('SAAT').AsString:=TimeToStr(Time);
  DataSetGonder.FieldByName('GONDERNKULLANICIID').AsString:=UserID;
  DataSetGonder.FieldByName('KONU').AsString:='';
  DataSetGonder.FieldByName('GONDEREN').AsString:=UserName;
  DataSetGonder.FieldByName('MESAJ').AsString:='';
  DataSetGonder.FieldByName('OKUNDU').AsString:='False';
  DataSetGonder.FieldByName('GONDERENSILDI').AsString:='False';
  DataSetGonder.FieldByName('ALICISILDI').AsString:='False';
  DataSetGonder.Post;
  DataSetGonder.Edit;
end;

procedure TFormMail.OBitBtn14Click(Sender: TObject);
begin
   If PageGelen.ActivePage=TabGonderilenler Then
   Begin
     DataSetMesajlar.First;
     If DataSetMesajlar.RecordCount>0 Then
     Repeat
       DataSetMesajlar.Edit;
       If DataSetMesajlar.FieldByName('CHECKBOX').AsString='True' Then
       Begin
         DataSetMesajlar.FieldByName('GONDERENSILDI').AsString:='True';
         DataSetMesajlar.FieldByName('CHECKBOX').AsString:='False';
       end;
       DataSetMesajlar.Post;
       DataSetMesajlar.Next;
     Until DataSetMesajlar.Eof;
     SaveTable(DataSetMesajlar);
     GonderilenKutusuAc;     
     DataSetMesajlar.First;
   End;

   If PageGelen.ActivePage=TabGelen1 Then
   Begin
     DataSetMesajlar.First;
     If DataSetMesajlar.RecordCount>0 Then
     Repeat
       DataSetMesajlar.Edit;
       If DataSetMesajlar.FieldByName('CHECKBOX').AsString='True' Then
       Begin
         DataSetMesajlar.FieldByName('ALICISILDI').AsString:='True';
         DataSetMesajlar.FieldByName('OKUNDU').AsString:='True';
         DataSetMesajlar.FieldByName('CHECKBOX').AsString:='False';
       end;
       DataSetMesajlar.Post;
       DataSetMesajlar.Next;
     Until DataSetMesajlar.Eof;
     SaveTable(DataSetMesajlar);
     GelenKutusuAc;
     DataSetMesajlar.First;
   end;

end;


procedure TFormMail.ButtonTumClick(Sender: TObject);
begin
  PageGelen.ActivePage:=TabTopluMesaj;
  EditTopluKonu.Text:='';
  EditTopluMesaj.Text:='';
end;

procedure TFormMail.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action:=CaFree;
  FormMail:=nil;
end;

procedure TFormMail.ActionKapatExecute(Sender: TObject);
begin
  Close;
end;

procedure TFormMail.GridGondcerilenelerDblClick(Sender: TObject);
begin
  If DataSetMesajlar.IsEmpty Then Exit;
  PageGelen.ActivePage:=TabDetay;
  DataSetOpen(DataSetGonder,'Select * FROM KULLANICIMESAJLARI Where '
                   +' GONDERNKULLANICIID = '+Chr(39)+UserID+Chr(39)
                   +' AND ROWNO = '+Chr(39)+DataSetMesajlar.FieldByName('ROWNO').AsString+Chr(39));
end;

procedure TFormMail.SilClick(Sender: TObject);
begin
  DataSetMesajlar.Edit;
  DataSetMesajlar.FieldByName('ALICISILDI').AsString:='True';
  DataSetMesajlar.FieldByName('OKUNDU').AsString:='True';
  DataSetMesajlar.FieldByName('CHECKBOX').AsString:='False';
  DataSetMesajlar.Post;
  SaveTable(DataSetMesajlar);
  GelenKutusunuAc;
end;

procedure TFormMail.TimerGelenKutusuAcTimer(Sender: TObject);
begin
  TimerGelenKutusuAc.Enabled:=False;
  GelenKutusuAc;
end;

procedure TFormMail.TimerGonderilenKutusuAcTimer(Sender: TObject);
begin
  TimerGonderilenKutusuAc.Enabled:=False;
  GonderilenKutusuAc;
end;

end.
