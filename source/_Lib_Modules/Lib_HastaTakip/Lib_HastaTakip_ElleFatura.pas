unit Lib_HastaTakip_ElleFatura;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, ExtCtrls, DB, DBClient, ActnList, StdCtrls, Mask, OEdit, OLabel,
  OBitBtn, OPanel;

type
  TLib_HastaTakip_FormElleFatura = class(TOForm)
    OPanel1: TOPanel;
    OPanel5: TOPanel;
    ButtonDetay: TOBitBtn;
    OBitBtn2: TOBitBtn;
    ActionList1: TActionList;
    ActionTamam: TAction;
    ActionKapat: TAction;
    DataSetIslem: TClientDataSet;
    OPanel2: TOPanel;
    OLabel1: TOLabel;
    OLabel2: TOLabel;
    ImageLogo: TImage;
    OPanel3: TOPanel;
    OPanel4: TOPanel;
    OPanel6: TOPanel;
    OPanel7: TOPanel;
    EditIslem: TOEdit;
    EditTutar: TOEdit;
    Image1: TImage;
    Image2: TImage;
    OLabel3: TOLabel;
    EditKDV: TOEdit;
    Timer: TTimer;
    procedure FormActivate(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
    procedure ActionTamamExecute(Sender: TObject);
    procedure ActionKapatExecute(Sender: TObject);
  private
    { Private declarations }
  public
    _AktifHastaID : String;
    { Public declarations }
  end;

var
  Lib_HastaTakip_FormElleFatura: TLib_HastaTakip_FormElleFatura;

implementation

uses _Lib_Const, Lib_HastaTakip_FaturaDetayi, Lib_MacroDB, _Lib_Money;

{$R *.dfm}

procedure TLib_HastaTakip_FormElleFatura.ActionKapatExecute(Sender: TObject);
begin
  Close;
end;

procedure TLib_HastaTakip_FormElleFatura.ActionTamamExecute(Sender: TObject);
 Var
  EvrakNo : String;
  KDVHaric : Double;
  Tutar : Double;
begin

   Lib_HastaTakip_FormFaturaDetayi:=TLib_HastaTakip_FormFaturaDetayi.Create(Application);
   Try
     KayitModu:='Yeni';
     Lib_HastaTakip_FormFaturaDetayi.ImageLogo.Picture:=ImageLogo.Picture;
     DataSetOpen(Lib_HastaTakip_FormFaturaDetayi.DataSetKur,'Select * From KUR WHERE ROWNO = '+Chr(39)+'0'+Chr(39));
     DataSetOpen(Lib_HastaTakip_FormFaturaDetayi.DataSetFatura,'SELECT * From FATURA Where ROWNO = '+Chr(39)+'0'+Chr(39));
     DataSetOpen(Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay,'SELECT * From FATURADETAY Where EVRAKNO = '+Chr(39)+'0'+Chr(39));
     DataSetOpen(Lib_HastaTakip_FormFaturaDetayi.DataSetKartHasta,'SELECT * From KARTHASTA Where HASTA_ID = '+Chr(39)+_AktifHastaID+Chr(39));
     DataSetOpen(Lib_HastaTakip_FormFaturaDetayi.DataSetKlinikk,'Select * From KARTKLINIK WHERE ROWNO = '+Chr(39)+'0'+Chr(39));

     Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.Insert;
     EvrakNo:=NewRowNo;
     Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('ROWNO').AsString:=EvrakNo;
     Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('SILINDI').AsString:='False';
     Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('KAYITTARIHI').AsString:=DateToStr(Date);
     Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('KAYDEDEN').AsString:=UserName;
     Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('CARI_ID').AsString:=_AktifHastaID;
     Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('UNVANI').AsString:=Lib_HastaTakip_FormFaturaDetayi.DataSetKartHasta.FieldByName('UNVANI').AsString;
     Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('ADISOYADI').AsString:=Lib_HastaTakip_FormFaturaDetayi.DataSetKartHasta.FieldByName('UNVANI').AsString;
     Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('TARIH').AsString:=DateToStr(Date);
     Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('SAAT').AsString:=TimeToStr(Time);
     Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('ADRES').AsString:=Lib_HastaTakip_FormFaturaDetayi.DataSetKartHasta.FieldByName('ADRESI').AsString;
     Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('IL').AsString:=Lib_HastaTakip_FormFaturaDetayi.DataSetKartHasta.FieldByName('IL').AsString;
     Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('ILCE').AsString:=Lib_HastaTakip_FormFaturaDetayi.DataSetKartHasta.FieldByName('ILCE').AsString;
     Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('TEL').AsString:=Lib_HastaTakip_FormFaturaDetayi.DataSetKartHasta.FieldByName('EVTELEFONU').AsString;
     Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('FAX').AsString:=Lib_HastaTakip_FormFaturaDetayi.DataSetKartHasta.FieldByName('FAX').AsString;

     Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.Insert;
     Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('EVRAKNO').AsString:=EvrakNo;
     Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('CINS').AsString:=EditIslem.Text;
     Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('MIKTAR').AsString:='1';
     Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('BIRIM').AsString:='Adet';
     Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('KDV').AsString:='8';
     Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('FIYAT').AsString:=EditTutar.Text;
     KDVHARIC:=Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('FIYAT').AsFloat -
              ((Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('FIYAT').AsFloat) * (Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('KDV').AsFloat))/100;
     Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('KDVHARIC').AsFloat:=KDVHARIC;
     Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('PARABIRIMI').AsString:=ActiveMoney;
     Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('TUTAR').AsString:=EditTutar.Text;

     Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('FIYATKARSILIK').AsString:=EditTutar.Text;

     Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('KDVHARICKARSILIK').AsFloat:=KDVHARIC;

     Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('KBIRIM').AsString:=ActiveMoney;
     Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('SILINDI').AsString:='False';
     Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('KAYDEDEN').AsString:=UserName;
     Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.FieldByName('KAYITTARIHI').AsString:=DateToStr(Date);
     Lib_HastaTakip_FormFaturaDetayi.DataSetFaturaDetay.Post;

     Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('TOPLAMTUTAR').AsString:=EditTutar.Text;
     Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.Post;
     Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.Edit;
     Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('TOPLAMTUTAR_YAZIILE').AsString:=SayiYaziKurus(Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('TOPLAMTUTAR').AsFloat,'TÜRK LÝRASI','KURUÞ',2);
     Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('TOPLAMKDV').AsFloat:=Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('TOPLAMTUTAR').AsFloat-KDVHARIC;
     Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('KDVHARIC').AsFloat:=KDVHARIC;
     Lib_HastaTakip_FormFaturaDetayi.DataSetFatura.FieldByName('PARABIRIMI').AsString:=ActiveMoney;

     Lib_HastaTakip_FormFaturaDetayi.AcilisModu:='Elle';

     Lib_HastaTakip_FormFaturaDetayi.ShowModal;
   finally
     Lib_HastaTakip_FormFaturaDetayi.Free;
     Lib_HastaTakip_FormFaturaDetayi:=nil;
   end;

   Close;

end;

procedure TLib_HastaTakip_FormElleFatura.FormActivate(Sender: TObject);
begin
  ActiveControl:=nil;
  Timer.Enabled:=True;
end;

procedure TLib_HastaTakip_FormElleFatura.TimerTimer(Sender: TObject);
begin
  Timer.Enabled:=False;
  ActiveControl:=EditIslem;
end;

end.
