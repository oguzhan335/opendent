unit Lib_MacroDB_Connection_Control;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, ExtCtrls, OLabel, OBitBtn, StdCtrls, AdvCircularProgress, jpeg,
  OPanel;
  
type
  TFormConnectionControl = class(TOForm)
    Timer: TTimer;
    OPanel1: TOPanel;
    OPanel2: TOPanel;
    Image1: TImage;
    Bar: TAdvCircularProgress;
    LabelHata: TLabel;
    PanelIstek: TOPanel;
    OBitBtn1: TOBitBtn;
    OBitBtn2: TOBitBtn;
    OPanel4: TOPanel;
    PanelDenetleniyor: TOPanel;
    OLabel1: TOLabel;
    OLabel2: TOLabel;
    OLabel3: TOLabel;
    Image2: TImage;
    Image3: TImage;
    OLabel4: TOLabel;
    M: TMemo;
    procedure FormShow(Sender: TObject);
    procedure OBitBtn1Click(Sender: TObject);
    procedure OBitBtn2Click(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
  private
    { Private declarations }
  public
    AcilisModu : String;
    Parametter1 : String;
    Parametter2 : String;
    Parametter3 : String;
    KapanisModu : String;
    Mesaj : String;
    { Public declarations }
  end;

var
  FormConnectionControl: TFormConnectionControl;

implementation

Uses Lib_MacroDB;


{$R *.dfm}

procedure TFormConnectionControl.FormShow(Sender: TObject);
begin
  LabelHata.Caption:=Mesaj+Chr(13)+Parametter1;
  Bar.Enabled:=True;
  Timer.Enabled:=True;
end;

procedure TFormConnectionControl.OBitBtn1Click(Sender: TObject);
begin
  Try
    M.Text:=LabelHata.Caption;
    M.Lines.SaveToFile('c:\log.txt');
  Except
  end;

  PanelDenetleniyor.Visible:=True;
  PanelIstek.Visible:=False;
  Bar.Enabled:=True;
  Timer.Enabled:=True;
end;

procedure TFormConnectionControl.OBitBtn2Click(Sender: TObject);
begin
   KapanisModu := 'Halt';
   Close;
End;

procedure TFormConnectionControl.TimerTimer(Sender: TObject);
 Var
  IslemTamam : Boolean;
begin
  Timer.Enabled:=False;

  IslemTamam:=False;
  if DataBaseConnect then
  Begin
    Try
      if AcilisModu='SQLGonder' then GonderSQL(Parametter1);
      if AcilisModu='DataSetOpen' then OpenDataSet(Parametter1);
      if AcilisModu='GetRecordIsExist' then GetRecordIsExist(Parametter1);
      if AcilisModu='GetRecordCount' then GetRecordCount(Parametter1);
      IslemTamam:=True;
    Except
      IslemTamam:=False;
    end;
  end;

  If not IslemTamam then
  Begin
    PanelIstek.Visible:=True;
    PanelDenetleniyor.Visible:=False;
    Bar.Enabled:=False;
  end;

  if IslemTamam then Close;

end;

end.
