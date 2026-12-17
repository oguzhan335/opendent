unit _Lib_Aktivasyon;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, xmldom, XMLIntf, msxmldom, XMLDoc, ActnList, DB, DBClient, ExtCtrls,
  MemDS, DBAccess, Uni, UniProvider, SQLServerUniProvider, StdCtrls, OMemo,
  OBitBtn, OCombo, Mask, OEdit, OPanel;

type
  T_Lib_Form_Aktivasyon = class(TOForm)
    _Panel: TOPanel;
    Image25: TImage;
    OPanel44: TOPanel;
    OPanel50: TOPanel;
    OPanel197: TOPanel;
    OPanel110: TOPanel;
    OBitBtn13: TOBitBtn;
    OBitBtn8: TOBitBtn;
    OPanel107: TOPanel;
    Memo: TOMemo;
    OPanel196: TOPanel;
    ListKimlik: TListBox;
    OBitBtn1: TOBitBtn;
    Connection: TUniConnection;
    SQLServerUniProvider1: TSQLServerUniProvider;
    _Q: TUniQuery;
    Timer: TTimer;
    Label1: TLabel;
    Open: TOpenDialog;
    D: TClientDataSet;
    Panel1: TPanel;
    Image2: TImage;
    Label2: TLabel;
    OBitBtn28: TOBitBtn;
    Image3: TImage;
    Image4: TImage;
    Image5: TImage;
    Image6: TImage;
    OPanel3: TOPanel;
    OPanel4: TOPanel;
    OPanel5: TOPanel;
    OPanel6: TOPanel;
    OPanel7: TOPanel;
    AktifHastaAdi: TOEdit;
    _Urun: TOCombo;
    MusteriKodu: TOEdit;
    OPanel8: TOPanel;
    OPanel9: TOPanel;
    OPanel10: TOPanel;
    ActionList1: TActionList;
    ActionKapat: TAction;
    Image: TImage;
    Button1: TButton;
    _XML: TXMLDocument;
    TimerLisansla: TTimer;
    ListBox1: TListBox;
    procedure TimerLisanslaTimer(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure ActionKapatExecute(Sender: TObject);
    procedure Image29Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
    procedure OBitBtn28Click(Sender: TObject);
    procedure OBitBtn13Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure OBitBtn8Click(Sender: TObject);
  private
    { Private declarations }
  public
    _MusteriKodu : String;
    _UrunKodu : String;
    _HastaIDD : String;
    Function Baglan:Boolean;
    Procedure MusteriBilgileriniGetirr;
    Procedure LisansAl;
    Function _Active(_ID : String):String;
    Function DemoKayit : Boolean;
    Function MakineIptal_mi(_ID : String):Boolean;
    Function AktivasyonBitis(_ID : String):TDate;
    Function _Decode(_ID : String):String;
    Function _Encode(_ID : String):String;
    { Public declarations }
  end;

var
  _Lib_Form_Aktivasyon: T_Lib_Form_Aktivasyon;

implementation

uses _Lib_Const, Lib_Macro, Lib_MacroDB, DateUtils, ShellApi;

{$R *.dfm}

Function T_Lib_Form_Aktivasyon._Decode(_ID : String):String;
Var
  i : Integer;
  St : String;
  Sayi : String;
  Toplam : LongInt;
  Ek : String;
begin
  Result:='';
  St:='';
  Try
    for i:=1 to Length(_ID) do
    Begin
      Toplam:=Ord(_ID[i])*3+33;
      Sayi:=IntToStr(Toplam);
      if Length(Sayi)=3 then Sayi:='0'+Sayi;
      if Length(Sayi)=2 then Sayi:='00'+Sayi;
      if Length(Sayi)=1 then Sayi:='000'+Sayi;
      if Length(Sayi)=0 then Sayi:='0000'+Sayi;
      Ek:=IntToStr(i);
      if Length(Ek)=1 then Ek:='0'+Ek;
      St:=St+Sayi+Ek;
    end;
  Except
  end;
  Result:=St;
End;

Function T_Lib_Form_Aktivasyon._Encode(_ID : String):String;
 Var
  i : Integer;
  St : String;
begin
  Result:='';
  St:='';
  for i:=0 to Trunc(Length(_ID)/6)-1 do
  Begin
    St:=St+Chr(Trunc((StrToInt(Copy(_ID,i*6+1,4))-33)/3));
  end;
  Result:=St;
End;

Function T_Lib_Form_Aktivasyon.MakineIptal_mi(_ID : String): Boolean;
Begin
  Result:=False;
  If Baglan Then
  Begin
    Try
      _Q.Close;
      _Q.SQL.Text:='Select * From MACRO_MUSTERI_AKTIVASYONLARI'+
           ' Where _MAKINA_KODU = '+Chr(39)+Trim(_ID)+Chr(39)+
            ' And _AKTIF = '+Chr(39)+'False'+Chr(39);
      _Q.Open;
      if _Q.RecordCount>0 then
      Begin
         Result:=True;
      end;
    Except
    end;
  end;
end;

Function T_Lib_Form_Aktivasyon.AktivasyonBitis(_ID : String):TDate;
Begin
  If Baglan Then
  Begin
    Try
      _Q.Close;
      _Q.SQL.Text:='Select * From MACRO_MUSTERI_AKTIVASYONLARI'+
           ' Where _MAKINA_KODU = '+Chr(39)+Trim(_ID)+Chr(39);
      _Q.Open;
      Result:=_Q.FieldByName('_AKTIVASYON_BITIS_TARIHI').AsDateTime;
      Musteri_Kodu:=_Q.FieldByName('_MUSTERI_KODU').AsString;
    Except
    end;
  end;
end;

Function T_Lib_Form_Aktivasyon.DemoKayit : Boolean;
 Var
  _MakineID : String;
Begin
    {Result:=True;
    _MakineID:=Trim(AktifHastaAdi.Text);

    Try
      Lib_MacroDB.DataBaseCreate('localhost','macrodental','root','ozeratamasterkey');
      If Lib_MacroDB.DataBaseConnect Then
      Begin
        Lib_MacroDB.DataSetTimerOpen(D,'Select * From AYAR Where ROWNO = '+Chr(39)+'0'+Chr(39));
        if D.FieldByName('A39').AsString='Codec' then
        Begin
          Lib_Macro.MacroMessage(Message_Attention,'Demo süreniz sona ermiþ...');
          Result:=False;
          Exit;
        end;
      end;

      If Baglan Then
      Begin
        _Q.Close;
        _Q.SQL.Text:='Select * From MACRO_MUSTERI_DEMOLARI'+
          ' Where _MAKINA_KODU = '+Chr(39)+_MakineID+Chr(39);
        _Q.Open;

        if _Q.RecordCount=0 then
        Begin
          _Q.Edit;
          _Q.FieldByName('_MAKINA_KODU').AsString:=_MakineID;
          _Q.FieldByName('_AKTIVASYON_KODU').AsString:='Demo';
          _Q.FieldByName('_AKTIF').AsString:='True';
          _Q.FieldByName('_AKTIVASYON_TARIHI').AsDateTime:=Date;
          _Q.FieldByName('_DEMO_BITIS').AsDateTime:=DateUtils.IncDay(Date,8);
          _Q.Post;
          Result:=True;
        end;

        if _Q.RecordCount>0 then
        Begin
          if _Q.FieldByName('_AKTIF').AsString='False' then
          Begin
            Lib_MacroDB.DataBaseCreate(ServerIP,'macrodental','root','ozeratamasterkey');
            Lib_MacroDB.DataBaseConnect;
            Lib_MacroDB.DataSetOpen(D,'Select * From AYAR Where ROWNO = '+Chr(39)+'0'+Chr(39));

            D.Edit;
            D.FieldByName('ROWNO').AsString:='0';
            D.FieldByName('A39').AsString:='Codec';
            D.Post;
            Lib_MacroDB.SaveTable_NoCursor(D);

            Lib_Macro.MacroMessage(Message_Attention,'Demo süreniz sona ermiþ...');
            Result:=False;
            Exit;
          end;

          if Date>=_Q.FieldByName('_DEMO_BITIS').AsDateTime then
          Begin
            _Q.Edit;
            _Q.FieldByName('_AKTIF').AsString:='False';
            _Q.Post;

            Lib_MacroDB.DataBaseCreate(ServerIP,'macrodental','root','ozeratamasterkey');
            Lib_MacroDB.DataBaseConnect;
            Lib_MacroDB.DataSetOpen(D,'Select * From AYAR Where ROWNO = '+Chr(39)+'0'+Chr(39));

            D.Edit;
            D.FieldByName('ROWNO').AsString:='0';
            D.FieldByName('A39').AsString:='Codec';
            D.Post;
            Lib_MacroDB.SaveTable_NoCursor(D);

            Lib_Macro.MacroMessage(Message_Attention,'Demo süreniz sona ermiþ...');
            Result:=False;
            Exit;
          end;
        end;
      end;
    Except
    end;}
end;

Function T_Lib_Form_Aktivasyon._Active(_ID : String):String;
Var
  i : Integer;
  Numara : LongInt;
  St : String;
  Key : String;
  Toplam : LongInt;
begin
  Result:='';

  St:=_ID;
  If Length(_ID)>0 Then
  Begin
    Toplam:=0;
    for i:=1 to Length(St) do
    Begin
      Toplam:=Toplam+Ord(St[i])*i;
    end;
    Key:='';
    for i:=1 to Length(St) do
    Begin
      Numara:=Ord(St[i]);
      Numara:=(Numara+2005)*11+16;
      Key:=Key+IntToStr(Numara);
      Key:=Key+IntToStr(Numara+Toplam*i);
    end;
  end;

  Numara:=Numara*35+15;Key:=Key+IntToStr(Numara);
  Result:=Key;
End;

Procedure T_Lib_Form_Aktivasyon.MusteriBilgileriniGetirr;
Begin
 Try
   _Q.Close;
   _Q.SQL.Text:='Select * From MACRO_MUSTERI_AKTIVASYONLARI'+
         ' Where _MAKINA_KODU = '+Chr(39)+Trim(AktifHastaAdi.Text)+Chr(39)+
         ' And _AKTIF = '+Chr(39)+'True'+Chr(39);
   _Q.Open;

   if _Q.RecordCount>0 then
   Begin
     _MusteriKodu := _Q.FieldByName('_MUSTERI_KODU').AsString;
     _UrunKodu := _Q.FieldByName('_URUN_KODU').AsString;
     MusteriKodu.Text:=_MusteriKodu;
     if _UrunKodu='MDPro' then _Urun.ItemIndex:=0;
     if _UrunKodu='SaglikNet' then _Urun.ItemIndex:=1;
   end;
 Except
 end;
End;

procedure T_Lib_Form_Aktivasyon.ActionKapatExecute(Sender: TObject);
begin
  Close;
end;

Function T_Lib_Form_Aktivasyon.Baglan : Boolean;
begin
  Result:=False;

  Try
    _XML.Active:=False;
    _XML.XML.Clear;
    _XML.Active:=True;

    Connection.Password:=_Encode(Copy(_XML.XML[4],5,Length(_XML.XML[4])-7));
    Connection.Username:=_Encode(Copy(_XML.XML[3],5,Length(_XML.XML[3])-7));
    Connection.Database:=_Encode(Copy(_XML.XML[2],5,Length(_XML.XML[2])-7));
    Connection.Server:=_Encode(Copy(_XML.XML[1],5,Length(_XML.XML[1])-7));

    //ShowMessage(Connection.Server+'/'+Connection.Database+'/'+Connection.Username+'/'+Connection.Password);

    if Trim(Connection.Server)<>'' then
    Begin
      Connection.Disconnect;
      Connection.ProviderName:='SQL Server';
      Connection.LoginPrompt:=False;
      Connection.Connected;
      Result:=True;
    end;
  Except
    Result:=False;
  end;
end;

procedure T_Lib_Form_Aktivasyon.Button1Click(Sender: TObject);
begin
  ListBox1.Items.Add('<macrodental>');
  ListBox1.Items.Add('<a>'+_Decode('ip')+'</a>');
  ListBox1.Items.Add('<b>'+_Decode('sc')+'</b>');
  ListBox1.Items.Add('<c>'+_Decode('usr')+'</c>');
  ListBox1.Items.Add('<d>'+_Decode('pw')+'</d>');
  ListBox1.Items.Add('</macrodental>');
  ListBox1.Items.SaveToFile('c:\macro.xml');
end;

Procedure T_Lib_Form_Aktivasyon.LisansAl;
 Var
  _UrunKodu : String;
  _MakineID : String;
Begin
  If not Baglan Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'Sunucuya Eriþilemiyor Lütfen Tekrar Deneyiniz...');
    Exit;
  end;

  if Trim(MusteriKodu.Text)='' then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'Müþteri kodunuzu girmediniz...');
    Exit;
  end;

  Try
    _Q.Close;
    _Q.SQL.Text:='Select * From MACRO_MUSTERILER Where _KOD = '+Chr(39)+MusteriKodu.Text+Chr(39);
    _Q.Open;

    if _Q.RecordCount>0 then
    Begin
      if _Urun.ItemIndex=0 then
      Begin
        _UrunKodu:='MDPro';
        _MakineID:=Trim(AktifHastaAdi.Text);
      end;

      if _Urun.ItemIndex=1 then
      Begin
        _MakineID:='0';
        _UrunKodu:='SaglikNet';

        _MakineID:=Trim(_Q.FieldByName('_KURUM_KODU').AsString);
        _UrunKodu:='SaglikNet';

        If _MakineID='' Then
        Begin
          Lib_Macro.MacroMessage(Message_Attention,'Bayiniz saðlýk net için kurum kodunuzu tanýmlamamýþ !');
          Exit;
        end;
      End;

      _Q.Close;
      _Q.SQL.Text:='Select * From MACRO_MUSTERI_AKTIVASYONLARI'+
          ' Where _MAKINA_KODU = '+Chr(39)+_MakineID+Chr(39)+
          ' And _URUN_KODU = '+Chr(39)+_UrunKodu+Chr(39)+
          ' And _AKTIF = '+Chr(39)+'True'+Chr(39);
      _Q.Open;

      if _Q.RecordCount>0 then
      Begin
        Memo.Text:=_Q.FieldByName('_AKTIVASYON_KODU').AsString;
      end;

      if _Q.RecordCount=0 then
      Begin
        _Q.Close;
        _Q.SQL.Text:='Select * From MACRO_MUSTERI_AKTIVASYONLARI'+
            ' Where _MUSTERI_KODU = '+Chr(39)+MusteriKodu.Text+Chr(39)+
            ' And _AKTIF = '+Chr(39)+'True'+Chr(39)+
            ' And _URUN_KODU = '+Chr(39)+_UrunKodu+Chr(39)+
            ' And _MAKINA_KODU ='+Chr(39)+'none'+Chr(39)+
            ' Order By _KOD';
        _Q.Open;

        If _Q.RecordCount>0 Then
        Begin
          if _Q.FieldByName('_URUN_KODU').AsString='MDPro' then
          Begin
            Memo.Text:=_Active(_MakineID);
            _Q.Edit;
            _Q.FieldByName('_MAKINA_KODU').AsString:=_MakineID;
            _Q.FieldByName('_AKTIVASYON_KODU').AsString:=Memo.Text;
            _Q.FieldByName('_AKTIVASYON_TARIHI').AsDateTime:=Date;
            _Q.Post;
          end else
          if _Q.FieldByName('_URUN_KODU').AsString='SaglikNet' then
          Begin
            Memo.Text:='SaglikNet-'+_Active(_MakineID);
            _Q.Edit;
            _Q.FieldByName('_MAKINA_KODU').AsString:=_MakineID;
            _Q.FieldByName('_AKTIVASYON_KODU').AsString:=Memo.Text;
            _Q.FieldByName('_AKTIVASYON_TARIHI').AsDateTime:=Date;
            _Q.Post;
          end else
          Begin
            Lib_Macro.MacroMessage(Message_Attention,'Lisans Hakkýnýz Bulunmamaktadýr !');
            Exit;
          end;
        end else
        Begin
          Lib_Macro.MacroMessage(Message_Attention,'Lisans Hakkýnýz Bulunmamaktadýr !');
          Exit;
        end;
      end;
    end else
    Begin
      Lib_Macro.MacroMessage(Message_Attention,'Kayýtlý bir müþteri deðilsiniz !');
      Exit;
    end;
  Except
    Lib_Macro.MacroMessage(Message_Attention,'Sunucuya Eriþilemiyor Lütfen Tekrar Deneyiniz...');
    Exit;
  end;

  Lib_Macro.MacroMessage(Message_Okey,'Aktivasyon Baþarýlý !');
  OBitBtn8Click(Self);

end;

procedure T_Lib_Form_Aktivasyon.FormActivate(Sender: TObject);
begin
  Timer.Enabled:=True;
end;

procedure T_Lib_Form_Aktivasyon.FormShow(Sender: TObject);
begin
  Lib_Macro.GetMacroID(_HastaIDD,ProductCode);
  If Trim(_HastaIDD) <> 'none' Then AktifHastaAdi.Text:=_HastaIDD;

  Try
    Memo.Lines.LoadFromFile(ActivePAth+'\Key.ini');
  Except
  end;
end;

procedure T_Lib_Form_Aktivasyon.Image29Click(Sender: TObject);
begin
  ShellExecute(Handle,
               'open',
               'http://www.macrodental.com.tr',
                nil,
                nil,
                sw_ShowMaximized);
end;

procedure T_Lib_Form_Aktivasyon.OBitBtn13Click(Sender: TObject);
begin
  If (_Urun.ItemIndex<>1) And  (Trim(_HastaIDD)='none') Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'Yazýlýmý yönetici modunda çalýþtýrýnýz !#(Sürekli yönetici modunda çalýþacak þekilde ayarlayýnýz)');
    close;
  end else
  Begin
    if Open.Execute then
    Begin
      Memo.Lines.Clear;
      Memo.Lines.LoadFromFile(Open.FileName);
      Memo.Lines.SaveToFile(ActivePath+'\Key.ini');
      Lib_Macro.MacroMessage(Message_Okey,'Ayarlarýnýzýn etkinleþebilmesi için,#Programdan çýkýp tekrar giriþ yapýnýz...');
      Close;
    end;
  end;
end;

procedure T_Lib_Form_Aktivasyon.OBitBtn28Click(Sender: TObject);
begin
  _Panel.Visible:=False;
  TimerLisansla.Enabled:=True;
end;

procedure T_Lib_Form_Aktivasyon.OBitBtn8Click(Sender: TObject);
 Var
  _MakineID : String;
begin
  If (_Urun.ItemIndex<>1) And  (Trim(_HastaIDD)='none') Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'Yazýlýmý yönetici modunda çalýþtýrýnýz !#(Sürekli yönetici modunda çalýþacak þekilde ayarlayýnýz)');
    close;
  end else
  Begin
    Lib_Macro.MacroMessage(Message_Okey,'Bilgiler Kaydedildi Lütfen Yazýlýmý Yeniden Baþlatýnýz...');
    Try
      Memo.Lines.SaveToFile(ActivePAth+'\Key.ini');
    Except
    end;
    Close;
  end;
end;

procedure T_Lib_Form_Aktivasyon.TimerLisanslaTimer(Sender: TObject);
begin
  TimerLisansla.Enabled:=False;

  If (_Urun.ItemIndex<>1) And (Trim(_HastaIDD)='none') Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'Yazýlýmý yönetici modunda çalýþtýrýnýz !#(Sürekli yönetici modunda çalýþacak þekilde ayarlayýnýz)');
    close;
  end else
  Begin
    If Trim(MusteriKodu.Text)='' Then
    Begin
      _Panel.Visible:=True;
      Lib_Macro.MacroMessage(Message_Attention,'Musteri Kodunu girmediniz !');
      Exit;
    end;
    LisansAl;
  end;

  _Panel.Visible:=True;
end;

procedure T_Lib_Form_Aktivasyon.TimerTimer(Sender: TObject);
begin
  Timer.Enabled:=False;

  IF Baglan Then MusteriBilgileriniGetirr;
  _Panel.Visible:=True;
end;

end.
