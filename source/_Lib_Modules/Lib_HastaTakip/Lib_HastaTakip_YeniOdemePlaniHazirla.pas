unit Lib_HastaTakip_YeniOdemePlaniHazirla;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, DateUtils, DB, DBClient, ActnList, XPStyleActnCtrls, ActnMan, StdCtrls, DBCtrls,
  ExtCtrls, ODBCombo, OEdit, Mask, ODBEdit, OBitBtn, ODBtext, OPanel, OLabel,
  Oimage, Buttons, OCheckBox, OCombo;

type
  TLib_HastaTakip_FormYeniOdemePlaniOlustur = class(TOForm)
    OPanel1: TOPanel;
    PanelFooter: TOPanel;
    HastaKartlariKaydet: TOBitBtn;
    ButtonKapat: TOBitBtn;
    DataSourceOdeme: TDataSource;
    DataSetOdeme: TClientDataSet;
    PanelHeader: TOPanel;
    ODBtext2: TODBtext;
    OBitBtn4: TOBitBtn;
    DataSetPortfoy: TClientDataSet;
    DataSetAnlasmaliKurum: TClientDataSet;
    DataSetHasta: TClientDataSet;
    ActionList1: TActionList;
    ActionKaydet: TAction;
    ActionKapat: TAction;
    DataSetOdemeTipleri: TClientDataSet;
    PanelAnlasmaliKurum: TOPanel;
    LabelAdi: TOLabel;
    OLabel1: TOLabel;
    OLabel2: TOLabel;
    LabelAnlasmaliKurum: TOLabel;
    PanelKurumBosluk: TOPanel;
    OPanel3: TOPanel;
    OPanel9: TOPanel;
    OPanel16: TOPanel;
    OLabel3: TOLabel;
    OLabel4: TOLabel;
    KurumYuzde: TOLabel;
    KatilimPayi: TOLabel;
    DataSetLookUpPortfoy: TClientDataSet;
    DataSetYetkili: TClientDataSet;
    PanelPlan: TOPanel;
    PanelTarih: TOPanel;
    Vadetarihii: TODBEdit;
    OPanel10: TOPanel;
    PanelTutar: TOPanel;
    EditTutar: TODBEdit;
    ComboBirim: TODBCombo;
    OPanel12: TOPanel;
    OPanel20: TOPanel;
    PAnelAciklama: TOPanel;
    EditAciklama: TODBEdit;
    OPanel23: TOPanel;
    PanelOdemeTuru: TOPanel;
    OPanel5: TOPanel;
    ComboTeslimatTuru: TODBCombo;
    PanelPortfoy: TOPanel;
    ButtonPortFoySec: TOBitBtn;
    EditPortfoy: TOEdit;
    OPanel4: TOPanel;
    Panel3: TPanel;
    PanelEvrak: TOPanel;
    OPanel26: TOPanel;
    PanelKesinti: TOPanel;
    OPanel11: TOPanel;
    PanelOdemeDurumu: TOPanel;
    OPanel51: TOPanel;
    OPanel52: TOPanel;
    CheckDurumu: TOCheckBox;
    OPanel17: TOPanel;
    ODBtext1: TODBtext;
    OPanel24: TOPanel;
    PanelSon: TOPanel;
    ODBtext3: TODBtext;
    OPanel25: TOPanel;
    OPanel14: TOPanel;
    ODBEdit1: TODBEdit;
    EditKesinti: TODBEdit;
    PanelTaksit: TOPanel;
    OPanel6: TOPanel;
    EditTaksit: TODBEdit;
    DataSetPosTaksit: TClientDataSet;
    PanelDoktor: TOPanel;
    EditDoktor: TOEdit;
    Panel1: TPanel;
    ButtonDoktorSec: TOBitBtn;
    OPanel7: TOPanel;
    DataSetDoktor: TClientDataSet;
    DataSet_PrimAyarlari: TClientDataSet;
    procedure EditDoktorKeyPress(Sender: TObject; var Key: Char);
    procedure EditDoktorDblClick(Sender: TObject);
    procedure ButtonDoktorSecClick(Sender: TObject);
    procedure ComboTeslimatTuruChange(Sender: TObject);
    procedure EditPortfoyKeyPress(Sender: TObject; var Key: Char);
    procedure EditPortfoyDblClick(Sender: TObject);
    procedure ActionKaydetExecute(Sender: TObject);
    procedure ActionKapatExecute(Sender: TObject);
    procedure Oimage1Click(Sender: TObject);
    procedure ButtonPortFoySecClick(Sender: TObject);
    procedure OBitBtn4Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    AcilisModu : String;
    _SabitTutar : Double;
    _SabitBirim : String;
    _SabitAciklama : String;

    _AktifHastaID : String;
    AktifKayitID : String;
    DetayCariROWNO : String;

    Kasa : String;
    KasaID : String;
    KasaGrup : String;
    Kasa_Kesinti_Orani : Double;
    Kasa_Taksit_Sayisi : Integer;
    KasaSecimYetkisi : Boolean;

    _Pos : String;
    _PosID : String;
    _PosGrup : String;
    _Pos_Kesinti_Orani : Double;
    _Pos_Taksit_Sayisi : Integer;
    _PosSecimYetkisi : Boolean;
    _PosTekCekimde : Boolean;

    _Banka : String;
    _BankaID : String;
    _BankaGrup : String;
    _BankaSecimYetkisi : Boolean;

    _CekP : String;
    _CekPID : String;
    _CekPGrup : String;
    _CekPSecimYetkisi : Boolean;

    _SenetP : String;
    _SenetPID : String;
    _SenetPGrup : String;
    _SenetPSecimYetkisi : Boolean;

    OdemeTipleri : String;

    _Showing : Boolean;

    KalanBorc : Double;
    KurumYuzdesi : Integer;
    Bosluk : Integer;
    Procedure OdemeTipiSecildi;
    Procedure FormAyarla;
    Procedure PortFoyKontroluYap(Var _Portfoy : String; Var _PortFoyID :String; _Table : String; Var _Yetki : Boolean; YetkiKodu : String);
    { Public declarations }
  end;

var
  Lib_HastaTakip_FormYeniOdemePlaniOlustur: TLib_HastaTakip_FormYeniOdemePlaniOlustur;

implementation

Uses _Lib_Const, Lib_Macro, Lib_MacroDB, _Libs_Search, _Lib_RightCode;

{$R *.dfm}

Procedure TLib_HastaTakip_FormYeniOdemePlaniOlustur.OdemeTipiSecildi;
Begin
  CheckDurumu.Enabled:=True;

  PanelOdemeDurumu.Visible:=False;
  PanelEvrak.Visible:=False;
  PanelKesinti.Visible:=False;
  PanelTaksit.Visible:=False;
  PanelPortfoy.Visible:=False;

  DataSetOdeme.Edit;
  DataSetOdeme.FieldByName('HEDEF_CARI_ID').AsString:='';
  DataSetOdeme.FieldByName('HEDEF_CARIGRUP').AsString:='';
  DataSetOdeme.FieldByName('KESINTI_ORANI').AsInteger:=0;
  DataSetOdeme.FieldByName('TAKSIT_SAYISI').AsInteger:=1;

  EditPortfoy.Text:='';


  if Copy(ComboTeslimatTuru.Text,1,2)='01' then
  Begin
    PanelPortfoy.Visible:=True;
    PanelTaksit.Visible:=True;
    PanelOdemeDurumu.Visible:=True;
    PanelPortfoy.Caption:='KASA';
    DataSetOdeme.FieldByName('HEDEF_CARIGRUP').AsString:=KasaGrup;
    DataSetOdeme.FieldByName('HEDEF_CARI_ID').AsString:=KasaID;
    DataSetOdeme.FieldByName('KESINTI_ORANI').AsFloat:=0;
    DataSetOdeme.FieldByName('TAKSIT_SAYISI').AsInteger:=Kasa_Taksit_Sayisi;
    EditPortfoy.Text:=Kasa;
    CheckDurumu.Checked:=False;
  end;

  if Copy(ComboTeslimatTuru.Text,1,2)='02' then
  Begin
    PanelPortfoy.Visible:=True;
    PanelTaksit.Visible:=True;
    PanelKesinti.Visible:=True;

    DataSetOdeme.Edit;
    CheckDurumu.Enabled:=False;
    PanelPortfoy.Caption:='POS PORTFÖYÜ';
    DataSetOdeme.FieldByName('HEDEF_CARIGRUP').AsString:=_PosGrup;
    DataSetOdeme.FieldByName('HEDEF_CARI_ID').AsString:=_PosID;

    if not _Showing then
    Begin
      if _PosTekCekimde then
      Begin
        IF TaksitSec(DataSetPosTaksit, _PosID) then
        Begin
          _Pos_Kesinti_Orani := DataSetPosTaksit.FieldByName('NAKIT_ORANI').AsFloat;
          _Pos_Taksit_Sayisi := DataSetPosTaksit.FieldByName('TAKSIT_SAYISI').AsInteger;
        end;
      end;
    end;
    
    DataSetOdeme.FieldByName('KESINTI_ORANI').AsFloat:=_Pos_Kesinti_Orani;
    DataSetOdeme.FieldByName('TAKSIT_SAYISI').AsInteger:=_Pos_Taksit_Sayisi;
    if _PosTekCekimde then EditTaksit.Enabled:=False;  
    EditPortfoy.Text:=_Pos;
    CheckDurumu.Checked:=True;
  end;

  if Copy(ComboTeslimatTuru.Text,1,2)='03' then
  Begin
    PanelPortfoy.Visible:=True;
    PanelEvrak.Visible:=True;
    DataSetOdeme.Edit;
    DataSetOdeme.FieldByName('DURUM').AsString:='True';
    PanelPortfoy.Caption:='BANKA PORTFÖYÜ';
    PanelEvrak.Caption:='Dekont Numarasý';
    DataSetOdeme.FieldByName('HEDEF_CARIGRUP').AsString:=_BankaGrup;
    DataSetOdeme.FieldByName('HEDEF_CARI_ID').AsString:=_BankaID;
    EditPortfoy.Text:=_Banka;
    CheckDurumu.Checked:=True;
  end;

  if Copy(ComboTeslimatTuru.Text,1,2)='04' then
  Begin
    PanelPortfoy.Visible:=True;
    PanelEvrak.Visible:=True;
    PanelOdemeDurumu.Visible:=True;

    DataSetOdeme.Edit;
    PanelPortfoy.Caption:='ÇEK PORTFÖYÜ';
    PanelEvrak.Caption:='Çek Numarasý';
    DataSetOdeme.FieldByName('HEDEF_CARIGRUP').AsString:=_CekPGrup;
    DataSetOdeme.FieldByName('HEDEF_CARI_ID').AsString:=_CekPID;
    EditPortfoy.Text:=_CekP;
    CheckDurumu.Checked:=True;
  end;

  if Copy(ComboTeslimatTuru.Text,1,2)='05' then
  Begin
    PanelPortfoy.Visible:=True;
    PanelEvrak.Visible:=True;
    PanelOdemeDurumu.Visible:=True;

    DataSetOdeme.Edit;
    PanelPortfoy.Caption:='SENET PORTFÖYÜ';
    PanelEvrak.Caption:='Senet Numarasý';
    DataSetOdeme.FieldByName('HEDEF_CARIGRUP').AsString:=_SenetPGrup;
    DataSetOdeme.FieldByName('HEDEF_CARI_ID').AsString:=_SenetPID;
    EditPortfoy.Text:=_SenetP;
    CheckDurumu.Checked:=True;
  end;

  if Copy(ComboTeslimatTuru.Text,1,2)='06' then
  Begin
    PanelOdemeDurumu.Visible:=True;
  end;

  if Copy(ComboTeslimatTuru.Text,1,2)='99' then
  Begin
    DataSetOdeme.Edit;
    CheckDurumu.Checked:=False;
  end;

  FormAyarla;
End;

Procedure TLib_HastaTakip_FormYeniOdemePlaniOlustur.PortFoyKontroluYap(Var _Portfoy : String; Var _PortFoyID :String; _Table : String; Var _Yetki : Boolean; YetkiKodu : String);
Begin
   _Yetki:=False;
   _Portfoy := '';
   _PortfoyID := '';

   DataSetOpen(DataSetLookUpPortFoy,'Select * From '+_Table+' Where SILINDI <> '+Chr(39)+'True'+Chr(39));
   if DataSetLookUpPortFoy.RecordCount=1 then
   Begin
     _Portfoy := DataSetLookUpPortFoy.FieldByName('UNVANI').AsString;
     _PortfoyID := DataSetLookUpPortFoy.FieldByName('CARI_ID').AsString;
   end else
   Begin
     DataSetOpen(DataSetYetkili,'Select * From KULLANICI Where ROWNO = '+Chr(39)+UserID+Chr(39));

     If Trim(DataSetYetkili.FieldByName('HESAPCARIID').AsString)<>'' Then
     Begin
       DataSetOpen(DataSetLookUpPortFoy,'Select * From '+_Table+' Where SILINDI <> '+Chr(39)+'True'+Chr(39)+
                    ' AND YETKILI_CARI_ID = '+Chr(39)+Trim(DataSetYetkili.FieldByName('HESAPCARIID').AsString)+Chr(39)+
                    ' AND YETKILI_CARI_GRUP = '+Chr(39)+Trim(DataSetYetkili.FieldByName('HESAPTURU').AsString)+Chr(39));

       if DataSetLookUpPortFoy.RecordCount>0 then
       Begin
         _Portfoy := DataSetLookUpPortFoy.FieldByName('UNVANI').AsString;
         _PortfoyID := DataSetLookUpPortFoy.FieldByName('CARI_ID').AsString;
       end;
     end;
   end;
   if Lib_MacroDB.UserRight_NoMessage(UserID,YetkiKodu) then
   Begin
     _Yetki:=True;
   end;
   {---------------------------------------------------------------------------------------}

   if UserID='0' then
   Begin
     _Yetki:=True;
   end;
End;

Procedure TLib_HastaTakip_FormYeniOdemePlaniOlustur.FormAyarla;
 Var
  Ekle : Integer;
Begin
  PanelPlan.Height:=191-25;

  DataSetOpen(DataSet_PrimAyarlari,'select * from DOKTOR_PRIM_AYARLARI'+
                      ' Where ROWNO = '+Chr(39)+'0'+Chr(39));

  if DataSet_PrimAyarlari.FieldByName('HESAPLAMA_TIPI').AsString='02' then
  Begin
    PanelDoktor.Visible:=True;
  end;

  if PanelPortfoy.Visible then PanelPlan.Height:=PanelPlan.Height+25;
  if PanelTaksit.Visible then PanelPlan.Height:=PanelPlan.Height+25;
  if PanelKesinti.Visible then PanelPlan.Height:=PanelPlan.Height+25;
  if PanelEvrak.Visible then PanelPlan.Height:=PanelPlan.Height+25;
  If PanelOdemeDurumu.Visible Then PanelPlan.Height:=PanelPlan.Height+25;
  If PanelDoktor.Visible Then PanelPlan.Height:=PanelPlan.Height+25;

  Ekle:=0;
  if PanelAnlasmaliKurum.Visible then Ekle:=PanelAnlasmaliKurum.Height+6;

  Height:=25+10*2+7+PanelPlan.Height+Ekle+PanelHeader.Height+6+PanelFooter.Height+6;

  Self.FormYerlestir;
end;


procedure TLib_HastaTakip_FormYeniOdemePlaniOlustur.OBitBtn4Click(Sender: TObject);
begin
   HastaDetayiGoster(_AktifHastaID);
end;

procedure TLib_HastaTakip_FormYeniOdemePlaniOlustur.Oimage1Click(Sender: TObject);
begin
  ActiveControl:=EditPortfoy;
end;

procedure TLib_HastaTakip_FormYeniOdemePlaniOlustur.ActionKapatExecute(
  Sender: TObject);
begin
  Close;
end;

procedure TLib_HastaTakip_FormYeniOdemePlaniOlustur.ActionKaydetExecute(
  Sender: TObject);
  Var
   i,j : Integer;
   Alacak : Double;
   Gun,Gunn, Ay,Yil,TSayi : Integer;
   IslemTarihi,Tarih : String;
   Aciklama,Birim,ISLEM_TIPI_ID : String;
   Portfoy, PortfoyGrubu :String;
   y,m,d,GeciciD : Word;
   Tarihler : TDateTime;
   SonAlacak: Double;
   Taksit_Sayisi : Integer;
   Kesinti_Orani : Double;
begin
   If KayitModu='Edit' Then
   Begin
     If not UserRight_Update(UserID, YetkiKodHastaHesabi) then Exit;
   end;

   If KayitModu='Insert' Then
   Begin
     If not UserRight_Insert(UserID, YetkiKodHastaHesabi) then Exit;
   end;


   if DataSetOdeme.FieldByName('ALACAK').AsFloat=0 then
   Begin
     Lib_Macro.MacroMessage(Message_Attention,'Tutarý girmediniz ! ');
     ActiveControl:=EditTutar;
     Exit;
   end;

   if DataSetOdeme.FieldByName('BIRIM').AsString='' then
   Begin
     Lib_Macro.MacroMessage(Message_Attention,'Para Birimini Seçmediniz ! ');
     ActiveControl:=ComboBirim;
     Exit;
   end;

   if Trim(ComboTeslimatTuru.Text)='' then
   Begin
     Lib_Macro.MacroMessage(Message_Attention,'Ýþlem Türünü Seçmediniz ! ');
     ActiveControl:=ComboTeslimatTuru;
     Exit;
   end;

    if (Copy(ComboTeslimatTuru.Text,1,2)='01') Or
       (Copy(ComboTeslimatTuru.Text,1,2)='02') Or
       (Copy(ComboTeslimatTuru.Text,1,2)='03') Or
       (Copy(ComboTeslimatTuru.Text,1,2)='04') Or
       (Copy(ComboTeslimatTuru.Text,1,2)='05') Then
    Begin
     if Trim(EditPortfoy.Text)='' then
     Begin
       Lib_Macro.MacroMessage(Message_Attention,'Hedef Portfoy Seçimi Yapmadýnýz !');
       ActiveControl:=EditPortfoy;
       Exit;
     end;
   end;

   If PanelDoktor.Visible Then
   Begin
     if Trim(EditDoktor.Text)='' then
     Begin
       If not Lib_Macro.MacroMessage(Message_Question,'Ödeme yapýlacak doktor seçimi yapmadýnýz.#Yine de devam etmek istiyor musunuz ?') Then
       Begin
         Exit;
       end;
     end;
   end;

   PanelPlan.Visible:=False;

   If KayitModu='Insert' Then
   Begin
      TSayi:=DataSetOdeme.FieldByName('TAKSIT_SAYISI').AsInteger;
      Taksit_Sayisi:=DataSetOdeme.FieldByName('TAKSIT_SAYISI').AsInteger;

      If TSayi<1 Then Begin TSayi:=1; Taksit_Sayisi:=1; end;

      if (Copy(ComboTeslimatTuru.Text,1,2) ='02') And _PosTekCekimde Then TSayi:=1;

      Alacak:=Trunc(DataSetOdeme.FieldByName('ALACAK').AsFloat/TSayi);
      SonAlacak:= Alacak+DataSetOdeme.FieldByName('ALACAK').AsFloat-Alacak*TSayi;

      Aciklama := DataSetOdeme.FieldByName('ACIKLAMA').AsString;
      Birim := DataSetOdeme.FieldByName('BIRIM').AsString;
      ISLEM_TIPI_ID := Copy(ComboTeslimatTuru.Text,1,2);
      IslemTarihi := DataSetOdeme.FieldByName('TARIH').AsString;
      Portfoy := DataSetOdeme.FieldByName('HEDEF_CARI_ID').AsString;
      PortfoyGrubu := DataSetOdeme.FieldByName('HEDEF_CARIGRUP').AsString;

      DecodeDate(DataSetOdeme.FieldByName('VADETARIHI').AsDateTime,y,m,d);
      Tarihler:=DataSetOdeme.FieldByName('VADETARIHI').AsDateTime;
      Kesinti_Orani:=DataSetOdeme.FieldByName('KESINTI_ORANI').AsFloat;

      For i:=1 To TSayi Do
      Begin
        If not (KayitModu='Insert') Then DataSetOdeme.Insert;

        Tarih:=DateToStr(Tarihler);
        if i=TSayi then Alacak:=SonAlacak;

        DataSetOdeme.FieldByName('ROWNO').AsString:=NewRowNo+IntToStr(i);
        DataSetOdeme.FieldByName('KAYNAK_CARIGRUP').AsString:='1';
        DataSetOdeme.FieldByName('KAYNAK_CARI_ID').AsString:=_AktifHastaID;
        DataSetOdeme.FieldByName('TARIH').AsString:=IslemTarihi;
        DataSetOdeme.FieldByName('HEDEF_CARI_ID').AsString:=Portfoy;
        DataSetOdeme.FieldByName('HEDEF_CARIGRUP').AsString:=PortfoyGrubu;
        DataSetOdeme.FieldByName('VADETARIHI').AsDateTime:=Tarihler;
        DataSetOdeme.FieldByName('KAYIT_OLUSTURAN').AsString:=UserName;
        DataSetOdeme.FieldByName('ALACAK').AsFloat:=Alacak;
        DataSetOdeme.FieldByName('ACIKLAMA').AsString:=Aciklama;
        DataSetOdeme.FieldByName('BIRIM').AsString:=Birim;
        DataSetOdeme.FieldByName('ISLEM_TIPI_ID').AsString:=ISLEM_TIPI_ID;
        DataSetOdeme.FieldByName('KAYNAK_KURUM_CARI_ID').AsString:=DataSetAnlasmaliKurum.FieldByName('CARI_ID').AsString;

        DataSetOdeme.FieldByName('TAKSIT_SAYISI').AsInteger:=Taksit_Sayisi;
        DataSetOdeme.FieldByName('KESINTI_ORANI').AsFloat:=Kesinti_Orani;
        DataSetOdeme.FieldByName('TAKSIT_NO').AsInteger:=i;

        if DataSetDoktor.Active And (DataSetDoktor.RecordCount>=1) then
        Begin
          DataSetOdeme.FieldByName('HEDEF_ILGILI_DOKTOR_ID').AsString:=DataSetDoktor.FieldByName('CARI_ID').AsString;
          DataSetOdeme.FieldByName('HEDEF_ILGILI_DOKTOR_PIRIM').AsString:='0';
          if DataSetDoktor.FieldByName('PIRIMSEKLI').AsString='01' then
          Begin
            DataSetOdeme.FieldByName('HEDEF_ILGILI_DOKTOR_PIRIM').AsString:=DataSetDoktor.FieldByName('PRIMYUZDE').AsString;
          end;
        end;

        DataSetOdeme.FieldByName('DURUM').AsString:='False';

        if i=1 then
        Begin
          if CheckDurumu.Checked then DataSetOdeme.FieldByName('DURUM').AsString:='True';
        end;

        if Copy(ComboTeslimatTuru.Text,1,2)='02' then DataSetOdeme.FieldByName('DURUM').AsString:='True';
        if Copy(ComboTeslimatTuru.Text,1,2)='99' then DataSetOdeme.FieldByName('DURUM').AsString:='False';

        DataSetOdeme.FieldByName('KAYITTARIHI').AsString:=DateToStr(Date);
        DataSetOdeme.FieldByName('KAYIT_OLUSTURAN').AsString:=UserName;
        DataSetOdeme.FieldByName('SILINDI').AsString:='False';
        DataSetOdeme.Post;

        AktifKayitID := DataSetOdeme.FieldByName('ROWNO').AsString;
        If i=1 Then SaveTable(DataSetOdeme);
        If i>=2 Then SaveTable_NoCursor(DataSetOdeme);

        GeciciD:=d;
        m:=m+1;
        if m>12 then Begin m:=1;y:=y+1;End;
        If d>DaysInAMonth(y,m) Then GeciciD:=DaysInAMonth(y,m);
        Tarihler := EncodeDate(y,m,GeciciD);

        KayitModu := 'Edit';
      End;

      FormKapanisModu := 'Tamam';
      Close;
   End else
   If KayitModu='Edit' Then
   Begin
      DataSetOdeme.FieldByName('DURUM').AsString:='False';
      if CheckDurumu.Checked then DataSetOdeme.FieldByName('DURUM').AsString:='True';
      DataSetOdeme.FieldByName('CARICHECKBOX').AsString:='False';
      DataSetOdeme.FieldByName('KAYNAK_KURUM_CARI_ID').AsString:=DataSetAnlasmaliKurum.FieldByName('CARI_ID').AsString;
      DataSetOdeme.Post;
      SaveTable(DataSetOdeme);
      KayitModu:='Edit';
      FormKapanisModu:='Tamam';
      AktifKayitID := DataSetOdeme.FieldByName('ROWNO').AsString;
      Close;
   End;
end;

procedure TLib_HastaTakip_FormYeniOdemePlaniOlustur.ButtonDoktorSecClick(
  Sender: TObject);
begin
   if DoktorBul(DataSetDoktor,AktifSube_ID) then
   Begin
      DataSetOdeme.Edit;
      DataSetOdeme.FieldByName('HEDEF_ILGILI_DOKTOR_ID').AsString:=DataSetDoktor.FieldByName('CARI_ID').AsString;
      EditDoktor.Text:=DataSetDoktor.FieldByName('UNVANI').AsString;

      DataSetOdeme.FieldByName('HEDEF_ILGILI_DOKTOR_PIRIM').AsString:='0';
      if DataSetDoktor.FieldByName('PIRIMSEKLI').AsString='01' then
      Begin
        DataSetOdeme.FieldByName('HEDEF_ILGILI_DOKTOR_PIRIM').AsString:=DataSetDoktor.FieldByName('PRIMYUZDE').AsString;
      end;
   end;
end;

procedure TLib_HastaTakip_FormYeniOdemePlaniOlustur.ButtonPortFoySecClick(Sender: TObject);
begin
   if Copy(ComboTeslimatTuru.Text,1,2) ='01' then
   Begin
     If KasaSecimYetkisi=False Then
     Begin
       Lib_Macro.MacroMessage(Message_Attention,'Kasa Seçme Yetkiniz Yok !');
       Exit;
     end;
     if KasaSec(DataSetPortFoy,AktifSube_ID) then
     Begin
       Kasa:=DataSetPortfoy.FieldByName('UNVANI').AsString;
       KasaID := DataSetPortfoy.FieldByName('CARI_ID').AsString;
       DataSetOdeme.FieldByName('HEDEF_CARI_ID').AsString:=KasaID;
       DataSetOdeme.FieldByName('HEDEF_CARIGRUP').AsString:=KasaGrup;
       EditPortfoy.Text:=Kasa;
     end;
   end;

   if Copy(ComboTeslimatTuru.Text,1,2) ='02' then
   Begin
     if PosSec(DataSetPortFoy,AktifSube_ID) then
     Begin
       _Pos:=DataSetPortfoy.FieldByName('UNVANI').AsString;
       _PosID := DataSetPortfoy.FieldByName('CARI_ID').AsString;
       DataSetOdeme.FieldByName('HEDEF_CARI_ID').AsString:=_PosID;
       DataSetOdeme.FieldByName('HEDEF_CARIGRUP').AsString:=_PosGrup;
       DataSetOdeme.FieldByName('KESINTI_ORANI').AsFloat:=0;

       EditPortfoy.Text:=_Pos;

       _PosTekCekimde := False;
       EditTaksit.Enabled:=True;

       if DataSetPortFoy.FieldByName('BANKADAN_NAKITE').AsString='True' then
       Begin
         IF TaksitSec(DataSetPosTaksit, _PosID) then
         Begin
           EditTaksit.Enabled:=False;
           _Pos_Kesinti_Orani := DataSetPosTaksit.FieldByName('NAKIT_ORANI').AsFloat;
           _Pos_Taksit_Sayisi := DataSetPosTaksit.FieldByName('TAKSIT_SAYISI').AsInteger;
           DataSetOdeme.FieldByName('KESINTI_ORANI').AsFloat:=_Pos_Kesinti_Orani;
           DataSetOdeme.FieldByName('TAKSIT_SAYISI').AsInteger:=_Pos_Taksit_Sayisi;
           _PosTekCekimde := True;
         end;
       end;

     end;
   end;

   if Copy(ComboTeslimatTuru.Text,1,2) ='03' then
   Begin
     if BankaSec(DataSetPortFoy,AktifSube_ID) then
     Begin
       _Banka:=DataSetPortfoy.FieldByName('UNVANI').AsString;
       _BankaID := DataSetPortfoy.FieldByName('CARI_ID').AsString;
       DataSetOdeme.FieldByName('HEDEF_CARI_ID').AsString:=_BankaID;
       DataSetOdeme.FieldByName('HEDEF_CARIGRUP').AsString:=_BankaGrup;
       EditPortfoy.Text:=_Banka;
     end;
   end;

   if Copy(ComboTeslimatTuru.Text,1,2) ='04' then
   Begin
     If _CekPSecimYetkisi=False Then
     Begin
       Lib_Macro.MacroMessage(Message_Attention,'Çek Portföyü Seçme Yetkiniz Yok !');
       Exit;
     end;
     if CekPortfoySec(DataSetPortFoy,AktifSube_ID) then
     Begin
       _CekP:=DataSetPortfoy.FieldByName('UNVANI').AsString;
       _CekPID := DataSetPortfoy.FieldByName('CARI_ID').AsString;
       DataSetOdeme.FieldByName('HEDEF_CARI_ID').AsString:=_CekPID;
       DataSetOdeme.FieldByName('HEDEF_CARIGRUP').AsString:=_CekPGrup;
       EditPortfoy.Text:=_CekP;
     end;
   end;

   if Copy(ComboTeslimatTuru.Text,1,2) ='05' then
   Begin
     If _SenetPSecimYetkisi=False Then
     Begin
       Lib_Macro.MacroMessage(Message_Attention,'Senet Portföyü Seçme Yetkiniz Yok !');
       Exit;
     end;
     if SenetPortfoySec(DataSetPortFoy,AktifSube_ID) then
     Begin
       _SenetP:=DataSetPortfoy.FieldByName('UNVANI').AsString;
       _SenetPID := DataSetPortfoy.FieldByName('CARI_ID').AsString;
       DataSetOdeme.FieldByName('HEDEF_CARI_ID').AsString:=_SenetPID;
       DataSetOdeme.FieldByName('HEDEF_CARIGRUP').AsString:=_SenetPGrup;
       EditPortfoy.Text:=_SenetP;
     end;
   end;

end;

procedure TLib_HastaTakip_FormYeniOdemePlaniOlustur.ComboTeslimatTuruChange(
  Sender: TObject);
begin
  OdemeTipiSecildi;
end;

procedure TLib_HastaTakip_FormYeniOdemePlaniOlustur.EditDoktorDblClick(
  Sender: TObject);
begin
  ButtonDoktorSecClick(Sender);
end;

procedure TLib_HastaTakip_FormYeniOdemePlaniOlustur.EditDoktorKeyPress(
  Sender: TObject; var Key: Char);
begin
  if Key=Chr(32) then
  Begin
    ButtonDoktorSecClick(Sender);
  end;
end;

procedure TLib_HastaTakip_FormYeniOdemePlaniOlustur.EditPortfoyDblClick(
  Sender: TObject);
begin
  ButtonPortFoySecClick(Self);
end;

procedure TLib_HastaTakip_FormYeniOdemePlaniOlustur.EditPortfoyKeyPress(
  Sender: TObject; var Key: Char);
begin
  if Key=Chr(32) Then ButtonPortFoySecClick(Self);
end;

procedure TLib_HastaTakip_FormYeniOdemePlaniOlustur.FormShow(Sender: TObject);
begin
   _Showing:=True;
   FormKapanisModu:='Iptal';

   if not Lib_MacroDB.UserRight_NoMessage(UserID,'1057') then
   Begin
     VadeTarihii.Enabled:=False;
     ActiveControl:=EditTutar;
   end else ActiveControl:=VadeTarihii;

   ComboTeslimatTuru.Items.Clear;
   OdemeTipleri:=GetFieldText(DataSetOdemeTipleri,'Select * from ODEME_SEKILLERI '+
             ' Where ROWNO = '+Chr(39)+'01'+Chr(39)+
             ' or ROWNO = '+Chr(39)+'02'+Chr(39)+
             ' or ROWNO = '+Chr(39)+'03'+Chr(39)+
             ' or ROWNO = '+Chr(39)+'04'+Chr(39)+
             ' or ROWNO = '+Chr(39)+'05'+Chr(39)+
             ' or ROWNO = '+Chr(39)+'06'+Chr(39),'ROWNO,ADI');
   ComboTeslimatTuru.Items.Text:=OdemeTipleri;


    KasaGrup := '100';
   _PosGrup := '101';
   _BankaGrup := '102';
   _CekPGrup := '103';
   _SenetPGrup := '104';

   PortFoyKontroluYap(Kasa,KasaID,'KASALAR',KasaSecimYetkisi,'1052');
   PortFoyKontroluYap(_Pos,_PosID,'POSLAR',_PosSecimYetkisi,'1053');
   PortFoyKontroluYap(_Banka,_BankaID,'BANKALAR',_BankaSecimYetkisi,'1054');
   PortFoyKontroluYap(_CekP,_CekPID,'CEK_PORTFOYLERI',_CekPSecimYetkisi,'1055');
   PortFoyKontroluYap(_SenetP,_SenetPID,'SENET_PORTFOYLERI',_SenetPSecimYetkisi,'1056');

   _PosTekCekimde := False;
   DataSetOpen(DataSetPosTaksit,'Select * From POSLAR Where CARI_ID = '+Chr(39)+_PosID+Chr(39));
   if DataSetPosTaksit.FieldByName('BANKADAN_NAKITE').AsString='True' then
   Begin
     _PosTekCekimde := True;
   end;

   DataSetOpen(DataSetHasta,'Select * From KARTHASTA Where HASTA_ID = '+Chr(39)+_AktifHastaID+Chr(39));

   PanelAnlasmaliKurum.Visible:=False;
   LabelAnlasmaliKurum.Caption:='';

   DataSetOpen(DataSetAnlasmaliKurum,'SELECT * From KARTANLASMALIKURUM WHERE CARI_ID = '+Chr(39)+'0'+Chr(39));

   If Trim(DataSetHasta.FieldByName('KURUMREFERANSI').AsString)<>'' Then
   Begin
     DataSetOpen(DataSetAnlasmaliKurum,'SELECT * From KARTANLASMALIKURUM WHERE CARI_ID = '+Chr(39)+DataSetHasta.FieldByName('KURUMREFERANSI').AsString+Chr(39));
     LabelAnlasmaliKurum.Caption:=DataSetAnlasmaliKurum.FieldByName('UNVANI').AsString;
     If DataSetAnlasmaliKurum.RecordCount>0 Then
     Begin
       DataSetOpen(DataSetOdemeTipleri,'Select * from ODEME_SEKILLERI Where ROWNO ='+Chr(39)+'99'+Chr(39));
       ComboTeslimatTuru.Items.Add('99. '+DataSetOdemeTipleri.FieldByName('ADI').AsString);
       KurumYuzdesi:=0;
       Try KurumYuzdesi:=DataSetAnlasmaliKurum.FieldByName('KURUM_YUZDESI').AsInteger; Except end;
       KurumYuzde.Caption:=IntToStr(KurumYuzdesi);
       KatilimPayi.Caption:=IntToStr(100-KurumYuzdesi);
       PanelAnlasmaliKurum.Visible:=True;
       PanelKurumBosluk.Visible:=True;
     end;
   end;


   If KayitModu='Edit' Then
   Begin
      PanelTaksit.Visible:=False;
      DataSetOpen(DataSetOdeme,'Select * From CARIHAREKET Where ROWNO = '+Chr(39)+DetayCariROWNO+Chr(39));
      DataSetOdeme.Edit;

      DatasetOpen(DataSetDoktor,'Select * From KARTDOKTOR Where CARI_ID = '+Chr(39)+DataSetOdeme.FieldByName('HEDEF_ILGILI_DOKTOR_ID').AsString+Chr(39));
      EditDoktor.Text:=DataSetDoktor.FieldByName('UNVANI').AsString;

      If DataSetOdeme.FieldByName('HEDEF_CARIGRUP').AsString='100' Then
      Begin
        KasaID:=DataSetOdeme.FieldByName('HEDEF_CARI_ID').AsString;
        DataSetOpen(DataSetPortFoy,'Select * From KASALAR where CARI_ID = '+Chr(39)+KasaID+Chr(39));
        Kasa:=DataSetPortFoy.FieldByName('UNVANI').AsString;
        Kasa_Kesinti_Orani := DataSetOdeme.FieldByName('KESINTI_ORANI').AsFloat;
        Kasa_Taksit_Sayisi := DataSetOdeme.FieldByName('TAKSIT_SAYISI').AsInteger;
      end;

      If DataSetOdeme.FieldByName('HEDEF_CARIGRUP').AsString='101' Then
      Begin
        _PosID:=DataSetOdeme.FieldByName('HEDEF_CARI_ID').AsString;
        DataSetOpen(DataSetPortFoy,'Select * From POSLAR where CARI_ID = '+Chr(39)+_PosID+Chr(39));
        _Pos:=DataSetPortFoy.FieldByName('UNVANI').AsString;
        _Pos_Kesinti_Orani := DataSetOdeme.FieldByName('KESINTI_ORANI').AsFloat;
        _Pos_Taksit_Sayisi := DataSetOdeme.FieldByName('TAKSIT_SAYISI').AsInteger;
      end;

      If DataSetOdeme.FieldByName('HEDEF_CARIGRUP').AsString='102' Then
      Begin
        _BankaID:=DataSetOdeme.FieldByName('HEDEF_CARI_ID').AsString;
        DataSetOpen(DataSetPortFoy,'Select * From BANKALAR where CARI_ID = '+Chr(39)+_BankaID+Chr(39));
        _Banka:=DataSetPortFoy.FieldByName('UNVANI').AsString;
      end;

      If DataSetOdeme.FieldByName('HEDEF_CARIGRUP').AsString='103' Then
      Begin
        _CekPID:=DataSetOdeme.FieldByName('HEDEF_CARI_ID').AsString;
        DataSetOpen(DataSetPortFoy,'Select * From CEK_PORTFOYLERI where CARI_ID = '+Chr(39)+_CekPID+Chr(39));
        _CekP:=DataSetPortFoy.FieldByName('UNVANI').AsString;
      end;

      If DataSetOdeme.FieldByName('HEDEF_CARIGRUP').AsString='104' Then
      Begin
        _SenetPID:=DataSetOdeme.FieldByName('HEDEF_CARI_ID').AsString;
        DataSetOpen(DataSetPortFoy,'Select * From SENET_PORTFOYLERI where CARI_ID = '+Chr(39)+_SenetPID+Chr(39));
        _SenetP:=DataSetPortFoy.FieldByName('UNVANI').AsString;
      end;

      OdemeTipiSecildi;

      EditTaksit.Enabled:=False;
      CheckDurumu.Checked:=False;
      If DataSetOdeme.FieldByName('DURUM').AsString='True' Then CheckDurumu.Checked:=True;

   End;

   If KayitModu='Insert' Then
   Begin
      CheckDurumu.Checked:=False;

      EditPortfoy.Text:='';

      DataSetOpen(Lib_HastaTakip_FormYeniOdemePlaniOlustur.DataSetOdeme,'Select * From CARIHAREKET Where ROWNO = '+Chr(39)+'0'+Chr(39));

      Lib_HastaTakip_FormYeniOdemePlaniOlustur.DataSetOdeme.Insert;
      Lib_HastaTakip_FormYeniOdemePlaniOlustur.DataSetOdeme.FieldByName('KAYNAK_CARIGRUP').AsString:='1';
      Lib_HastaTakip_FormYeniOdemePlaniOlustur.DataSetOdeme.FieldByName('KAYNAK_CARI_ID').AsString:=_AktifHastaID;
      Lib_HastaTakip_FormYeniOdemePlaniOlustur.DataSetOdeme.FieldByName('TARIH').AsString:=DateToStr(Date);
      Lib_HastaTakip_FormYeniOdemePlaniOlustur.DataSetOdeme.FieldByName('VADETARIHI').AsString:=DateToStr(Date);
      Lib_HastaTakip_FormYeniOdemePlaniOlustur.DataSetOdeme.FieldByName('KAYIT_OLUSTURAN').AsString:=UserName;
      Lib_HastaTakip_FormYeniOdemePlaniOlustur.DataSetOdeme.FieldByName('BIRIM').AsString:=ActiveMoney;
      Lib_HastaTakip_FormYeniOdemePlaniOlustur.DataSetOdeme.FieldByName('TAKSIT_SAYISI').AsInteger:=1;
      Lib_HastaTakip_FormYeniOdemePlaniOlustur.DataSetOdeme.FieldByName('KESINTI_ORANI').AsFloat:=0;
      Lib_HastaTakip_FormYeniOdemePlaniOlustur.DataSetOdeme.FieldByName('SUBE_ID').AsString:=AktifSube_ID;
      Lib_HastaTakip_FormYeniOdemePlaniOlustur.DataSetOdeme.FieldByName('DURUM').AsString:='False';

      if AcilisModu='Sabit_Kurum' then
      Begin
        EditTutar.Enabled:=False;
        ComboBirim.Enabled:=False;
        EditAciklama.Enabled:=False;
        DataSetOdeme.Edit;
        DataSetOdeme.FieldByName('ISLEM_TIPI_ID').AsString:='99';
        DataSetOdeme.FieldByName('ALACAK').AsFloat:=_SabitTutar*KurumYuzdesi/100;
        DataSetOdeme.FieldByName('BIRIM').AsString:=_SabitBirim;
        DataSetOdeme.FieldByName('ACIKLAMA').AsString:=_SabitAciklama;
        ComboTeslimatTuru.Enabled:=False;
      end;

      if AcilisModu='Sabit_Katilim' then
      Begin
        EditTutar.Enabled:=False;
        ComboBirim.Enabled:=False;
        EditAciklama.Enabled:=False;
        DataSetOdeme.Edit;
        DataSetOdeme.FieldByName('ALACAK').AsFloat:=_SabitTutar*(100-KurumYuzdesi)/100;
        DataSetOdeme.FieldByName('BIRIM').AsString:=_SabitBirim;
        DataSetOdeme.FieldByName('ACIKLAMA').AsString:=_SabitAciklama;
      end;

      if AcilisModu='Sabit_Tutar' then
      Begin
        EditTutar.Enabled:=False;
        ComboBirim.Enabled:=False;
        DataSetOdeme.Edit;
        DataSetOdeme.FieldByName('ALACAK').AsFloat:=_SabitTutar;
        DataSetOdeme.FieldByName('BIRIM').AsString:=_SabitBirim;
      end;
   End;

   FormAyarla;
   _Showing:=False;


end;

end.
