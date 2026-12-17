unit _Clinic_Register;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, ActnList, DB, DBClient, OBitBtn, StdCtrls, Mask, ODBEdit, ExtCtrls,
  OPanel;

type
  TForm_Clinic_Register = class(TOForm)
    DataSet: TClientDataSet;
    DataSource: TDataSource;
    ActionList1: TActionList;
    ActionKaydet: TAction;
    ActionKapat: TAction;
    OPanel121: TOPanel;
    OPanel22: TOPanel;
    EditAdi: TODBEdit;
    OPanel131: TOPanel;
    OPanel23: TOPanel;
    EditTelefon: TODBEdit;
    OPanel132: TOPanel;
    OPanel3: TOPanel;
    OPanel4: TOPanel;
    EditKlinik: TODBEdit;
    OPanel41: TOPanel;
    OBitBtn10: TOBitBtn;
    OPanel1: TOPanel;
    OPanel2: TOPanel;
    EditEmaili: TODBEdit;
    procedure ActionKaydetExecute(Sender: TObject);
    procedure ActionKapatExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form_Clinic_Register: TForm_Clinic_Register;

implementation

uses Lib_MacroDB, Lib_Macro, Lib_Message_Mesaj;

{$R *.dfm}


procedure TForm_Clinic_Register.ActionKapatExecute(Sender: TObject);
begin
  Exit;
end;

procedure TForm_Clinic_Register.ActionKaydetExecute(Sender: TObject);
var
  _ComputerName : array[0..255] of char;
  _UserName : array[0..255] of char;
  Size: dword;
begin
  size := 256;
  GetComputerName(_ComputerName, size);
  GetUserName(_UserName, size);


  if Trim(EditAdi.Text)='' then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'Ad Soyad bölümünü boþ geçemessiniz !');
    Exit;
  end;

  if Trim(EditEMaili.Text)='' then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'e-mail bölümünü boþ geçemessiniz !');
    Exit;
  end;

  DataSet.Post;

 { Lib_Message_Mesaj.EmailGonder( 'MacroDental-Demo '+Trim(DataSet.FieldByName('YETKILI1').AsString),
                         'demo@macrodental.com.tr',
                         'Demo Talebi - '+DateToStr(Date),

                         'Adý Soyadý : '+Trim(DataSet.FieldByName('YETKILI1').AsString)+Chr(13)+
                         'e-Mail : '+Trim(DataSet.FieldByName('EMAIL').AsString)+Chr(13)+
                         'Telefon : '+Trim(DataSet.FieldByName('TELEFON1').AsString)+Chr(13)+
                         'Klinik : '+Trim(DataSet.FieldByName('UNVANI').AsString)+Chr(13)+
                         'Bilgisayar Adý : '+Trim(_ComputerName)+Chr(13)+
                         'Kullanýcý Adý : '+Trim(_UserName)+Chr(13)+Chr(13)+
                         'Saygýlarýmla'+Chr(13),

                         'mail.macrodental.com.tr',
                         'demo@macrodental.com.tr',
                         'syncmaster1',
                         '587');   }

  SaveTable(DataSet);

  Close;
end;

procedure TForm_Clinic_Register.FormShow(Sender: TObject);
begin
  DataSetOpen(DataSet,'Select * From KARTKLINIK Where ROWNO = '+Chr(39)+'0'+Chr(39));

  if DataSet.RecordCount=0 then
  Begin
    DataSet.Insert;
    DataSet.FieldByName('ROWNO').AsString:='0';
  end;
end;

end.
