unit Lib_Tedavi_PlanHesap;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, DB, DBClient, ActnList, XPStyleActnCtrls, ActnMan, ExtCtrls,
  StdCtrls, OEdit, OLabel, OBitBtn, Grids, DBGrids, ODBGrid, OPanel, OCombo,
  Mask;

type
  TLib_Tedavi_Form_PlanHesap = class(TOForm)
    OPanel1: TOPanel;
    DataSourceToplam: TDataSource;
    ActionManager1: TActionManager;
    Esc: TAction;
    PanelBaslik: TOPanel;
    LabelBaslik: TOLabel;
    LabelNo: TOLabel;
    F8: TAction;
    F9: TAction;
    F10: TAction;
    DataSetToplam: TClientDataSet;
    DataSourceIslem: TDataSource;
    DataSetTedavi: TClientDataSet;
    DataSetKur: TClientDataSet;
    DataSet_Doktor: TClientDataSet;
    OPanel9: TOPanel;
    PanelGridTedavi: TOPanel;
    OPanel56: TOPanel;
    OBitBtn4: TOBitBtn;
    OBitBtn6: TOBitBtn;
    OPanel5: TOPanel;
    OLabel5: TOLabel;
    OBitBtn3: TOBitBtn;
    OPanel8: TOPanel;
    OBitBtn2: TOBitBtn;
    OLabel2: TOLabel;
    Image2: TImage;
    Image1: TImage;
    Image3: TImage;
    OPanel3: TOPanel;
    OPanel6: TOPanel;
    OPanel7: TOPanel;
    OLabel3: TOLabel;
    EditIndirimm: TOEdit;
    ParaBirimi: TOCombo;
    Image4: TImage;
    Image5: TImage;
    OPanel4: TOPanel;
    OPanel11: TOPanel;
    OPanel12: TOPanel;
    GridTedavi: TODBGrid;
    OPanel13: TOPanel;
    LabelIndirimi: TOLabel;
    Image6: TImage;
    OPanel14: TOPanel;
    OLabel1: TOLabel;
    LabelIndirim: TOLabel;
    LabelMaxIndirimHakki: TOLabel;
    OLabel7: TOLabel;
    OLabel8: TOLabel;
    Image7: TImage;
    Image8: TImage;
    OPanel15: TOPanel;
    EditTutar: TOEdit;
    OPanel2: TOPanel;
    ODBGrid3: TODBGrid;
    OLabel4: TOLabel;
    DataSetToplamALACAK: TFloatField;
    DataSetToplamBIRIM: TStringField;
    OBitBtn1: TOBitBtn;
    ActionKoruma: TAction;
    Image9: TImage;
    OBitBtn5: TOBitBtn;
    ActionKorumaKaldir: TAction;
    procedure EditTutarKeyPress(Sender: TObject; var Key: Char);
    procedure ActionKorumaKaldirExecute(Sender: TObject);
    procedure ActionKorumaExecute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure EscExecute(Sender: TObject);
    procedure F8Execute(Sender: TObject);
    procedure F9Execute(Sender: TObject);
    procedure F10Execute(Sender: TObject);
  private
    { Private declarations }
  public
    KapanisModu : String;
    TLTutari : Double;
    DOLARTutar : Double;
    EUROTutar : Double;
    STERLINTutar : Double;

    TLSeciliTutar : Double;
    DOLARSeciliTutar : Double;
    EUROSeciliTutar : Double;
    STERLINSeciliTutar : Double;


    HastaIndirimOrani : Integer;
    _MaxIndirimi : Integer;
    _MaxArttirimi : Integer;

    _TedaviNo : Integer;
    AcilisModu : String;
    Koruma : Boolean;

    Function ParaCeviri(Birim : String ;Para : Double):Double;
    Procedure Hesapla;
    { Public declarations }
  end;

var
  Lib_Tedavi_Form_PlanHesap: TLib_Tedavi_Form_PlanHesap;

implementation

uses Lib_MacroDB, _Lib_Const, _Lib_RightCode, Lib_Macro;

{$R *.dfm}

FuncTion TLib_Tedavi_Form_PlanHesap.ParaCeviri(Birim : String ;Para : Double):Double;
Var Sonuc : Double;
Begin
   Sonuc:=0;
   If Birim='YTL' Then Sonuc := DataSetKur.FieldByName('YTL').AsFloat*Para;
   If Birim='DOLAR' Then Sonuc := DataSetKur.FieldByName('DOLAR').AsFloat*Para;
   If Birim='EURO' Then Sonuc := DataSetKur.FieldByName('EURO').AsFloat*Para;
   If Birim='TL' Then Sonuc:=DataSetKur.FieldByName('TL').AsFloat*Para;
   Result:=Sonuc;
End;


Procedure TLib_Tedavi_Form_PlanHesap.Hesapla;
  Function Topla(Tur : String) : Double;
  Begin
    DataSetTedavi.First;
    Result:=0;
    Repeat
      Result:=Result+DataSetTedavi.FieldByName(TUR).AsFloat;
      DataSetTedavi.Next;
    Until DataSetTedavi.Eof;
  End;
  Function SeciliTopla(Tur : String) : Double;
  Begin
    DataSetTedavi.First;
    Result:=0;
    Repeat
      if DataSetTedavi.FieldByName('CHECKBOX').AsString='True' then
      Begin
        Result:=Result+DataSetTedavi.FieldByName(TUR).AsFloat;
      End;
      DataSetTedavi.Next;
    Until DataSetTedavi.Eof;
  End;
  Procedure Ekle(Brim : String);
  Begin
    DataSetTedavi.Filtered:=False;
    DataSetTedavi.Filter:='PARABIRIMI = '+Chr(39)+Brim+Chr(39);
    DataSetTedavi.Filtered:=True;
    DataSetToplam.Append;
    DataSetToplam.FieldByName('BIRIM').AsString:=Brim;
    DataSetToplam.FieldByName('ALACAK').AsFloat:=Topla('TUTAR');
    DataSetToplam.Post;

    if Brim='TL' then TLTutari:=Topla('LISTETUTAR');
    if Brim='DOLAR' then DOLARTutar:=Topla('LISTETUTAR');
    if Brim='EURO' then EUROTutar:=Topla('LISTETUTAR');
    if Brim='STERLIN' then STERLINTutar:=Topla('LISTETUTAR');

    if Brim='TL' then TLSeciliTutar:=SeciliTopla('LISTETUTAR');
    if Brim='DOLAR' then DOLARSeciliTutar:=SeciliTopla('LISTETUTAR');
    if Brim='EURO' then EUROSeciliTutar:=SeciliTopla('LISTETUTAR');
    if Brim='STERLIN' then STERLINSeciliTutar:=SeciliTopla('LISTETUTAR');
  End;
Begin
  DataSetToplam.EmptyDataSet;

  Ekle('TL');
  Ekle('DOLAR');
  Ekle('EURO');
  Ekle('STERLIN');

  DataSetToplam.First;

  DataSetTedavi.Filtered:=False;
  DataSetTedavi.First;
End;


procedure TLib_Tedavi_Form_PlanHesap.FormCreate(Sender: TObject);
begin
  DataSetToplam.CreateDataSet;
end;

procedure TLib_Tedavi_Form_PlanHesap.FormShow(Sender: TObject);
begin
   KapanisModu:='Iptal';

   Koruma:=False;
   if DataSetTedavi.FieldByName('KORUMA').AsString='True' then Koruma:=True;

   DataSetOpen(DataSetKur,'Select * From KUR WHERE ROWNO = '+Chr(39)+'0'+Chr(39));

   If Trim(UserType)='Doktor' Then
   Begin
     DataSetOpen(DataSet_Doktor,'Select * From KARTDOKTOR Where'
                      +' CARI_ID = '+Chr(39)+UserPersonnelID+Chr(39)
                      +' AND SILINDI <> '+Chr(39)+'True'+Chr(39));

     _MaxIndirimi:=0;
     if DataSet_Doktor.FieldByName('MAXINDIRIM').AsInteger>0 then
     Begin
       if HastaIndirimOrani>=DataSet_Doktor.FieldByName('MAXINDIRIM').AsInteger Then _MaxIndirimi:=HastaIndirimOrani;
       if HastaIndirimOrani<DataSet_Doktor.FieldByName('MAXINDIRIM').AsInteger Then _MaxIndirimi:=DataSet_Doktor.FieldByName('MAXINDIRIM').AsInteger;
       LabelMaxIndirimHakki.Caption:=IntToStr(_MaxIndirimi);
     end;

     _MaxArttirimi:=0;
     if DataSet_Doktor.FieldByName('MAXARTTIRIM').AsInteger>0 then
     Begin
       _MaxArttirimi:=DataSet_Doktor.FieldByName('MAXARTTIRIM').AsInteger;
     end;
   End;

   If _MaxIndirimi=0 Then LabelMaxIndirimHakki.Caption:='100';

   Hesapla;
end;

procedure TLib_Tedavi_Form_PlanHesap.ActionKorumaExecute(Sender: TObject);
begin
   If not UserRight(UserID, '1035') Then Exit;

   if Koruma then
   Begin
     Lib_Macro.MacroMessage(Message_Attention,'Zaten korumaya alýnmýþ !');
     Exit;
   end;


   if AcilisModu='T' then
   Begin
     SendSQL('Update TEDAVI Set KORUMA = '+Chr(39)+'True'+Chr(39)
                              +' WHERE HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39)
                              +' AND TEDAVINO = '+IntToStr(_TedaviNo)
                              +' AND DPT = '+Chr(39)+'DT'+Chr(39));
   end;

   if AcilisModu='P' then
   Begin
     SendSQL('Update TEDAVI Set KORUMA = '+Chr(39)+'True'+Chr(39)
                              +' WHERE HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39)
                              +' AND TEDAVINO = '+IntToStr(_TedaviNo)
                              +' AND DPT = '+Chr(39)+'DP'+Chr(39));
   end;

   Koruma:=True;
   KapanisModu := 'Tamam';
end;

procedure TLib_Tedavi_Form_PlanHesap.ActionKorumaKaldirExecute(Sender: TObject);
begin
   If not UserRight(UserID, '1036') Then Exit;

   if AcilisModu='T' then
   Begin
     SendSQL('Update TEDAVI Set KORUMA = '+Chr(39)+'False'+Chr(39)
                              +' WHERE HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39)
                              +' AND TEDAVINO = '+IntToStr(_TedaviNo)
                              +' AND DPT = '+Chr(39)+'DT'+Chr(39));
   end;

   if AcilisModu='P' then
   Begin
     SendSQL('Update TEDAVI Set KORUMA = '+Chr(39)+'False'+Chr(39)
                              +' WHERE HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39)
                              +' AND TEDAVINO = '+IntToStr(_TedaviNo)
                              +' AND DPT = '+Chr(39)+'DP'+Chr(39));
   end;

   Koruma:=False;
   KapanisModu := 'Tamam';
end;

procedure TLib_Tedavi_Form_PlanHesap.EditTutarKeyPress(Sender: TObject;
  var Key: Char);
begin
   if not (Key in ['1','2','3','4','5','6','7','8','9','0',',',Chr(8)]) then
   Begin
     Key:=#0;
     MessageBeep(0);
   end;
end;

procedure TLib_Tedavi_Form_PlanHesap.EscExecute(Sender: TObject);
begin
   Close;
end;

procedure TLib_Tedavi_Form_PlanHesap.F8Execute(Sender: TObject);
 Var
  Indirim : Real;
begin
   if DataSetTedavi.FieldByName('KORUMA').AsString='True' then
   Begin
     If Lib_Macro.MacroMessage(Message_Attention,'Kayit korumalý sayfada !#Öncelikle korumayý kaldýrmalýsýnýz...') Then
     Begin
       Exit;
     end;
   end;

   if not Lib_MacroDB.UserRight_Update(UserID, YetkiKodTedaviHesapOzeti) then Exit;

   If EditIndirimm.Text='' Then EditIndirimm.Text:='0';
   Indirim:=StrToFloat(EditIndirimm.Text);

   if _MaxIndirimi>0 then
   Begin
     if Indirim>_MaxIndirimi then
     Begin
       Lib_Macro.MacroMessage(Message_Attention,'Maximum indirim hakký sýnýrýný aþamassýnýz !');
       Exit;
     end;
   end;

   if _MaxArttirimi>0 then
   Begin
     if -1*(Indirim)>_MaxArttirimi then
     Begin
       Lib_Macro.MacroMessage(Message_Attention,'Maximum arttýrým hakký sýnýrýný aþamassýnýz !');
       Exit;
     end;
   end;

   If not DataSetTedavi.Active Then Exit;
   If DataSetTedavi.IsEmpty Then Exit;

   DataSetOpen(DataSetKur,'Select * From KUR WHERE ROWNO = '+Chr(39)+'0'+Chr(39));

   DataSetTedavi.First;
   Repeat
     if DataSetTedavi.FieldByName('CHECKBOX').AsString='True' then
     Begin
        DataSetTedavi.Edit;
        DataSetTedavi.FieldByName('TUTAR').AsFloat:=ParaCeviri(DataSetTedavi.FieldByName('LISTEPARABIRIMI').AsString,
                        DataSetTedavi.FieldByName('LISTETUTAR').AsFloat-(DataSetTedavi.FieldByName('LISTETUTAR').AsFloat*Indirim/100));
        DataSetTedavi.FieldByName('INDIRIMORANI').AsFloat:=Indirim;
        DataSetTedavi.FieldByName('PARABIRIMI').AsString:=DataSetTedavi.FieldByName('LISTEPARABIRIMI').AsString;
        DataSetTedavi.Post;

        SendSQL_NoCursor('Update TEDAVI SET'+
                ' TUTAR = '+DoubleToISOString(DoubleToDouble_Two(DataSetTedavi.FieldByName('TUTAR').AsFloat))+', '+
                ' INDIRIMORANI = '+DoubleToISOString(DoubleToDouble_Two(DataSetTedavi.FieldByName('INDIRIMORANI').AsFloat))+', '+
                ' PARABIRIMI = '+Chr(39)+DataSetTedavi.FieldByName('PARABIRIMI').AsString+Chr(39)+
                ' Where ROWNO = '+Chr(39)+DataSetTedavi.FieldByName('ROWNO').AsString+Chr(39));
     end;
     DataSetTedavi.Next;
   Until DataSetTedavi.Eof;
   Lib_MacroDB.ShowProgressBar;
   Hesapla;

   KapanisModu := 'Tamam';
   
end;

procedure TLib_Tedavi_Form_PlanHesap.F9Execute(Sender: TObject);
 Var
  Indirim : Double;
  Arttirim : Double;
  ListeTutari : Double;
  ToplamTutar : Double;
  _Sayac : Integer;
  _ToplamTutar : Double;
begin
   if DataSetTedavi.FieldByName('KORUMA').AsString='True' then
   Begin
     If Lib_Macro.MacroMessage(Message_Attention,'Kayit korumalý sayfada !#Öncelikle korumayý kaldýrmalýsýnýz...') Then
     Begin
       Exit;
     end;
   end;

   if not Lib_MacroDB.UserRight_Update(UserID, YetkiKodTedaviHesapOzeti) then Exit;

   If EditTutar.Text='' Then Exit;
   If not DataSetTedavi.Active Then Exit;
   if DataSetTedavi.RecordCount=0 then Exit;

   Hesapla;
   if ParaBirimi.Text='TL' then ToplamTutar:=TLSeciliTutar;
   if ParaBirimi.Text='DOLAR' then ToplamTutar:=DOLARSeciliTutar;
   if ParaBirimi.Text='EURO' then ToplamTutar:=EUROSeciliTutar;
   if ParaBirimi.Text='STERLIN' then ToplamTutar:=STERLINSeciliTutar;

   DataSetToplam.First;
   Repeat
      If DataSetToplam.FieldByName('BIRIM').AsString=ParaBirimi.Text  Then
      Begin
        Indirim:=((ToplamTutar-StrToFloat(EditTutar.Text))*100)/ToplamTutar;
        Arttirim:=-1*((ToplamTutar-StrToFloat(EditTutar.Text))*100)/ToplamTutar;
        
        if _MaxIndirimi>0 then
        Begin
          if Indirim>_MaxIndirimi then
          Begin
            Lib_Macro.MacroMessage(Message_Attention,'Maximum indirim hakký sýnýrýný aþamassýnýz !');
            Exit;
          end;
        end;

        if _MaxArttirimi>0 then
        Begin
          if Arttirim>_MaxArttirimi then
          Begin
            Lib_Macro.MacroMessage(Message_Attention,'Maximum Arttýrým hakký sýnýrýný aþamassýnýz !');
            Exit;
          end;
        end;

         DataSetTedavi.First;
         _ToplamTutar:=0;
         for _Sayac:=1 to DataSetTedavi.RecordCount Do
         Begin
           If DataSetTedavi.FieldByName('PARABIRIMI').AsString=ParaBirimi.Text Then
           Begin
              if DataSetTedavi.FieldByName('CHECKBOX').AsString='True' then
              Begin
                DataSetTedavi.Edit;
                ListeTutari:=DataSetTedavi.FieldByName('LISTETUTAR').AsFloat;

                DataSetTedavi.FieldByName('TUTAR').AsFloat:=DoubleToDouble_Two(ListeTutari - ListeTutari*Indirim/100);
                DataSetTedavi.FieldByName('INDIRIMORANI').AsFloat:=Indirim;
                DataSetTedavi.Post;

                _ToplamTutar:=_ToplamTutar+DataSetTedavi.FieldByName('TUTAR').AsFloat;

                SendSQL_NoCursor('Update TEDAVI SET'+
                   ' TUTAR = '+DoubleToISOString(DoubleToDouble_Two(DataSetTedavi.FieldByName('TUTAR').AsFloat))+', '+
                   ' INDIRIMORANI = '+DoubleToISOString(DoubleToDouble_Two(DataSetTedavi.FieldByName('INDIRIMORANI').AsFloat))+', '+
                   ' PARABIRIMI = '+Chr(39)+DataSetTedavi.FieldByName('PARABIRIMI').AsString+Chr(39)+
                   ' Where ROWNO = '+Chr(39)+DataSetTedavi.FieldByName('ROWNO').AsString+Chr(39));
              end;
           End;
           DataSetTedavi.Next;
         end;
      End;
      DataSetToplam.Next;
   Until DataSetToplam.Eof;

   If (_ToplamTutar<>StrToFloat(EditTutar.Text)) Then
   Begin
     DataSetTedavi.First;
     Repeat
       If DataSetTedavi.FieldByName('PARABIRIMI').AsString=ParaBirimi.Text Then
       Begin
         if DataSetTedavi.FieldByName('CHECKBOX').AsString='True' then
         Begin
           DataSetTedavi.Edit;
           DataSetTedavi.FieldByName('TUTAR').AsFloat:=DataSetTedavi.FieldByName('TUTAR').AsFloat-(_ToplamTutar-StrToFloat(EditTutar.Text));
           DataSetTedavi.Post;

           SendSQL_NoCursor('Update TEDAVI SET'+
                ' TUTAR = '+DoubleToISOString(DoubleToDouble_Two(DataSetTedavi.FieldByName('TUTAR').AsFloat))+
                ' Where ROWNO = '+Chr(39)+DataSetTedavi.FieldByName('ROWNO').AsString+Chr(39));
         End;
       end;
       DataSetTedavi.Next;
     Until (DataSetTedavi.FieldByName('PARABIRIMI').AsString=ParaBirimi.Text) or DataSetTedavi.Eof;
   end;

   ShowProgressBar;
   Hesapla;

   KapanisModu := 'Tamam';

end;

procedure TLib_Tedavi_Form_PlanHesap.F10Execute(Sender: TObject);
Var Indirim : Double;
begin
   if DataSetTedavi.FieldByName('KORUMA').AsString='True' then
   Begin
     If Lib_Macro.MacroMessage(Message_Attention,'Kayit korumalý sayfada !#Öncelikle korumayý kaldýrmalýsýnýz...') Then
     Begin
       Exit;
     end;
   end;
   
   if not Lib_MacroDB.UserRight_Update(UserID, YetkiKodTedaviHesapOzeti) then Exit;

   EditIndirimm.Text:='0';
   If EditIndirimm.Text='' Then EditIndirimm.Text:='0';
   Indirim:=StrToFloat(EditIndirimm.Text);
   If not DataSetTedavi.Active Then Exit;
   If DataSetTedavi.IsEmpty Then Exit;

   DataSetOpen(DataSetKur,'Select * From KUR WHERE ROWNO = '+Chr(39)+'0'+Chr(39));

   DataSetTedavi.First;
   Repeat
     DataSetTedavi.Edit;
     DataSetTedavi.FieldByName('TUTAR').AsFloat:=ParaCeviri(DataSetTedavi.FieldByName('LISTEPARABIRIMI').AsString,
                        DataSetTedavi.FieldByName('LISTETUTAR').AsFloat
                      -(DataSetTedavi.FieldByName('LISTETUTAR').AsFloat*Indirim/100));

     DataSetTedavi.FieldByName('INDIRIMORANI').AsFloat:=Indirim;
     DataSetTedavi.FieldByName('PARABIRIMI').AsString:=DataSetTedavi.FieldByName('LISTEPARABIRIMI').AsString;
     DataSetTedavi.Post;

     SendSQL_NoCursor('Update TEDAVI SET'+
             ' TUTAR = '+DoubleToISOString(DoubleToDouble_Two(DataSetTedavi.FieldByName('TUTAR').AsFloat))+', '+
             ' INDIRIMORANI = '+DoubleToISOString(DoubleToDouble_Two(DataSetTedavi.FieldByName('INDIRIMORANI').AsFloat))+', '+
             ' PARABIRIMI = '+Chr(39)+DataSetTedavi.FieldByName('PARABIRIMI').AsString+Chr(39)+
             ' Where ROWNO = '+Chr(39)+DataSetTedavi.FieldByName('ROWNO').AsString+Chr(39));

     DataSetTedavi.Next;
   Until DataSetTedavi.Eof;
   ShowProgressBar;
   Hesapla;

   KapanisModu := 'Tamam';

end;

end.
