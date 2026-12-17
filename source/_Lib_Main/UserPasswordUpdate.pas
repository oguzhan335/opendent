unit UserPasswordUpdate;

interface

uses
  Windows, Messages, SysUtils,  Classes, Graphics, Controls, Forms, OForms, ActnList,
  OBitBtn, StdCtrls, OEdit, OLabel, ExtCtrls, OPanel, Oimage, Mask;

type
  TFormUserPasswordUpdate = class(TOForm)
    OPanel1: TOPanel;
    OPanel4: TOPanel;
    OBitBtn1: TOBitBtn;
    OBitBtn2: TOBitBtn;
    OPanel5: TOPanel;
    ActionList1: TActionList;
    Kapat: TAction;
    OPanel3: TOPanel;
    OPanel7: TOPanel;
    OLabel2: TOLabel;
    OPanel14: TOPanel;
    OPanel18: TOPanel;
    OLabel7: TOLabel;
    Sifre1: TOEdit;
    OPanel2: TOPanel;
    OLabel3: TOLabel;
    OPanel9: TOPanel;
    OPanel10: TOPanel;
    OLabel8: TOLabel;
    Sifre2: TOEdit;
    Oimage1: TOimage;
    procedure Sifre2KeyPress(Sender: TObject; var Key: Char);
    procedure KapatExecute(Sender: TObject);
    procedure OBitBtn1Click(Sender: TObject);
    procedure EscExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    Procedure ButtonTamam;  
    { Public declarations }
  end;

var
  FormUserPasswordUpdate: TFormUserPasswordUpdate;

implementation

Uses _Lib_Const, Lib_MacroDB, Lib_Macro, User_Input, ScreenClient;

{$R *.dfm}

Procedure TFormUserPasswordUpdate.ButtonTamam;
Begin

  If (Sifre1.Text='') or (Sifre2.Text='') Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'Þirfe boþ girilemez !');
    Exit;
  End;

  If Sifre1.Text<>Sifre2.Text Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'Þifre ve þifre tekrarý ayný deðil !');
    Exit;
  End;

  If Length(Sifre1.Text)<5 Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'Þifre en az 5 karakter olmalýdýr');
    Exit;
  End;

  Lib_MacroDB.SendSQL_NoError('Insert Into KULLANICI (ROWNO,KULLANICIADI,SIFRE,SILINDI) '
                        +'Values('
                        +Chr(39)+'0'+Chr(39)+','
                        +Chr(39)+'admin'+Chr(39)+','
                        +Chr(39)+Sifre1.Text+Chr(39)+','
                        +Chr(39)+'False'+Chr(39)+')');

  Lib_MacroDB.SendSQL('Update KULLANICI Set '
                        +'SIFRE = '+Chr(39)+Sifre1.Text+Chr(39)
                        +',KULLANICIADI = '+Chr(39)+'admin'+Chr(39)
                        +',SILINDI = '+Chr(39)+'False'+Chr(39)
                        +' Where ROWNO = '+Chr(39)+'0'+Chr(39));

   Lib_Macro.MacroMessage(Message_Okey,'Þifre baþarý ile deðiþtirildi##Yeni þifreniz ile giriþ yapabilirsiniz...');
   Close;
End;

procedure TFormUserPasswordUpdate.OBitBtn1Click(Sender: TObject);
begin
   ButtonTamam;

End;

procedure TFormUserPasswordUpdate.Sifre2KeyPress(Sender: TObject;
  var Key: Char);
begin
  If Key=Chr(13) Then
  Begin
    Key:=Chr(0);
    ButtonTamam;
    Exit;
  End;
end;

procedure TFormUserPasswordUpdate.EscExecute(Sender: TObject);
begin
   Close;
end;


procedure TFormUserPasswordUpdate.FormShow(Sender: TObject);
begin
   ActiveControl:=Sifre1;
end;

procedure TFormUserPasswordUpdate.KapatExecute(Sender: TObject);
begin
  Close;
end;

end.
