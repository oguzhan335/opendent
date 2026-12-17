unit UserPasswordChange;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, ActnList, ExtCtrls, Oimage, StdCtrls, OEdit, OLabel, OBitBtn, OPanel,
  Mask;

type
  TFormUserPasswordChange = class(TOForm)
    OPanel4: TOPanel;
    OPanel1: TOPanel;
    OPanel3: TOPanel;
    OBitBtn1: TOBitBtn;
    OBitBtn2: TOBitBtn;
    OPanel2: TOPanel;
    OPanel5: TOPanel;
    OLabel4: TOLabel;
    KullaniciAdi: TOLabel;
    OPanel7: TOPanel;
    OPanel9: TOPanel;
    OPanel11: TOPanel;
    OLabel1: TOLabel;
    OLabel2: TOLabel;
    OLabel3: TOLabel;
    Sifre: TOEdit;
    Sifre1: TOEdit;
    Sifre2: TOEdit;
    OPanel14: TOPanel;
    OPanel15: TOPanel;
    OPanel16: TOPanel;
    OPanel17: TOPanel;
    OPanel18: TOPanel;
    OLabel7: TOLabel;
    OPanel19: TOPanel;
    OLabel8: TOLabel;
    OPanel20: TOPanel;
    OLabel9: TOLabel;
    Oimage1: TOimage;
    Oimage2: TOimage;
    Oimage3: TOimage;
    ActionList1: TActionList;
    ActionKapat: TAction;
    procedure ActionKapatExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure OBitBtn2Click(Sender: TObject);
    procedure OBitBtn1Click(Sender: TObject);
    procedure Sifre2KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
     Procedure SifreDegistir;
    { Public declarations }
  end;

var
  FormUserPasswordChange: TFormUserPasswordChange;

implementation

uses Lib_MacroDB, Lib_Macro, _Lib_Const;

{$R *.dfm}

Procedure TFormUserPasswordChange.SifreDegistir;
 Var
  SQLText : String;
Begin
   If Not ExistRecord('Select * From KULLANICI Where'
                  +' KULLANICIADI = '+Chr(39)+UserName+Chr(39)
                  +' AND SIFRE = '+Chr(39)+Sifre.Text+Chr(39)) Then
   Begin
     Lib_Macro.MacroMessage(Message_Attention,'Eski þifreyi yanlýþ girdiniz !');
     Exit;
   End;

   If (Sifre1.Text='') or (Sifre2.Text='') Then
   Begin
     Lib_Macro.MacroMessage(Message_Attention,'Þifre alanlarý boþ girilemez !');
     Exit;
   End;

   If Sifre1.Text<>Sifre2.Text Then
   Begin
     Lib_Macro.MacroMessage(Message_Attention,'Sifre ve þifre-tekrarý ayný deðil !');
     Exit;
   End;

   If Length(Sifre1.Text)<5 Then
   Begin
     Lib_Macro.MacroMessage(Message_Attention,'Þifre en az beþ karakter olmalýdýr');
     Exit;
   End;

   SQLText:='Update KULLANICI Set '
      +' SIFRE = '+Chr(39)+Sifre1.Text+Chr(39)
      +' Where KULLANICIADI = '+Chr(39)+UserName+Chr(39)
      +' AND SILINDI = '+Chr(39)+'False'+Chr(39);

   SendSQL(SQLText);
   Lib_Macro.MacroMessage(Message_Okey,'Þifreniz baþarý ile deðiþtirildi...');
   Close;

End;

procedure TFormUserPasswordChange.OBitBtn2Click(Sender: TObject);
begin
  Close;
end;

procedure TFormUserPasswordChange.FormShow(Sender: TObject);
begin
  ActiveControl:=Sifre;
  KullaniciAdi.Caption:=UserName;
  Sifre.Text:='';
  Sifre1.Text:='';
  Sifre2.Text:='';
  Lib_Macro.MacroSoundPlay('Ayar.Wav');
end;

procedure TFormUserPasswordChange.OBitBtn1Click(Sender: TObject);
begin
  SifreDegistir;
end;

procedure TFormUserPasswordChange.Sifre2KeyPress(Sender: TObject;
  var Key: Char);
begin
  If Key=Chr(13) Then SifreDegistir;
end;

procedure TFormUserPasswordChange.ActionKapatExecute(Sender: TObject);
begin
   Close;
end;

end.
