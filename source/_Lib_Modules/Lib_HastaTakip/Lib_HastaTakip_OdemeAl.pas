unit Lib_HastaTakip_OdemeAl;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, ExtCtrls, OPanel, ActnList, Oimage, OBitBtn, DB, DBClient;

type
  TLib_HastaTakip_FormOdemeAl = class(TOForm)
    ActionList1: TActionList;
    ActionKurumOdemesi: TAction;
    ActionKatlimPayiOdemesi: TAction;
    ActionIptal: TAction;
    OPanel1: TOPanel;
    OPanel2: TOPanel;
    ButtonKurumOdemesi: TOBitBtn;
    Oimage1: TOimage;
    OBitBtn2: TOBitBtn;
    ButtonKatilimPayiOdemesi: TOBitBtn;
    Oimage2: TOimage;
    procedure FormShow(Sender: TObject);
    procedure ActionKatlimPayiOdemesiExecute(Sender: TObject);
    procedure ActionKurumOdemesiExecute(Sender: TObject);
    procedure ActionIptalExecute(Sender: TObject);
  private
    { Private declarations }
  public
    KapanisModu:String;

    Toplam : Double;
    Aciklama : String;
    Birim : String;

    KurumYuzdesi : Integer;
    Kurum : String;
    { Public declarations }
  end;

var
  Lib_HastaTakip_FormOdemeAl: TLib_HastaTakip_FormOdemeAl;

implementation

Uses O_ComponentConst, Lib_HastaTakip_HastaHesabi, Lib_Macro, Lib_MacroDB;

{$R *.dfm}

procedure TLib_HastaTakip_FormOdemeAl.ActionIptalExecute(Sender: TObject);
begin
  Close;
end;

procedure TLib_HastaTakip_FormOdemeAl.ActionKatlimPayiOdemesiExecute(
  Sender: TObject);
begin
  if not ButtonKatilimPayiOdemesi.Enabled then Exit;

  if Lib_Macro.MacroMessage(Message_Question,'Toplam : '+Lib_MacroDB.DoubleToString(Toplam,MacroFormat)+' '+Birim+' Tutarý üzerinden;#'+
                        'Hasta katýlým payý : %'+IntToStr(100-KurumYuzdesi)+' üzerinden,##'+
                        'Hastadan alýnacak tutar : '+Lib_MacroDB.DoubleToString(Toplam*(100-KurumYuzdesi)/100,MacroFormat)+' '+Birim+'#onaylýyor musunuz ?') Then
  Begin
    If Lib_HastaTakip_FormHastaHesap.YeniOdemeGirisi('Sabit_Katilim',Toplam,Birim,'Kurum : '+Kurum+' - '+'Hasta katýlým payý ödemesi') Then
    Begin
      ButtonKatilimPayiOdemesi.Enabled:=False;
      KapanisModu:='Tamam';
      if not ButtonKurumOdemesi.Enabled then Close;
    end;
  end;
end;

procedure TLib_HastaTakip_FormOdemeAl.ActionKurumOdemesiExecute(
  Sender: TObject);
begin
  if not ButtonKurumOdemesi.Enabled then Exit;

  if Lib_Macro.MacroMessage(Message_Question,'Toplam : '+Lib_MacroDB.DoubleToString(Toplam,MacroFormat)+' '+Birim+' Tutarý üzerinden;#'+
                        'Anlaþmalý kurum yüzdesi : %'+IntToStr(KurumYuzdesi)+' üzerinden,##'+
                        'Kurumdan alýnacak tutar : '+Lib_MacroDB.DoubleToString(Toplam*KurumYuzdesi/100,MacroFormat)+' '+Birim+'#onaylýyor musunuz ?') Then
  Begin
    If Lib_HastaTakip_FormHastaHesap.YeniOdemeGirisi('Sabit_Kurum',Toplam,Birim,'Kurum : '+Kurum+' - '+'Kurumdan alýnacak ödeme') Then
    Begin
      ButtonKurumOdemesi.Enabled:=False;
      KapanisModu:='Tamam';
      if not ButtonKatilimPayiOdemesi.Enabled then Close;
    end;
  end;
end;

procedure TLib_HastaTakip_FormOdemeAl.FormShow(Sender: TObject);
begin
  KapanisModu:='Iptal';
end;

end.
