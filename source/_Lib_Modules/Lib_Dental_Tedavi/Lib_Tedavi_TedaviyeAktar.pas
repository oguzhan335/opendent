unit Lib_Tedavi_TedaviyeAktar;

interface

uses             
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, OForms,
  Dialogs, DB, DBClient, ActnList, XPStyleActnCtrls, ActnMan, ExtCtrls,
  StdCtrls, OEdit, OBitBtn, OLabel, OPanel, OCombo, Grids, DBGrids, ODBGrid,
  Mask, Oimage;

type
  TLib_Tedavi_Form_TedaviyeAktar = class(TOForm)
    OPanel1: TOPanel;
    OPanel4: TOPanel;
    OBitBtn1: TOBitBtn;
    OBitBtn2: TOBitBtn;
    ActionManager1: TActionManager;
    Esc: TAction;
    F2: TAction;
    F6: TAction;
    OPanel5: TOPanel;
    DataSetTedavi: TClientDataSet;
    DataSetPlan: TClientDataSet;
    DataSource: TDataSource;
    DataSet: TClientDataSet;
    DataSetInsert: TClientDataSet;
    OPanel6: TOPanel;
    GridTedavi: TODBGrid;
    OPanel2: TOPanel;
    OPanel3: TOPanel;
    OPanel7: TOPanel;
    OPanel8: TOPanel;
    TedaviNo: TOCombo;
    OBitBtn3: TOBitBtn;
    OLabel1: TOLabel;
    OPanel9: TOPanel;
    OPanel10: TOPanel;
    OPanel11: TOPanel;
    OLabel2: TOLabel;
    LabelPlanNo: TOLabel;
    Panel_Tedavi_Tarihi: TOPanel;
    OLabel3: TOLabel;
    OPanel13: TOPanel;
    Oimage2: TOimage;
    DataSetDoktor: TClientDataSet;
    DoktorTarifesi: TClientDataSet;
    OPanel14: TOPanel;
    OLabel4: TOLabel;
    OPanel15: TOPanel;
    Oimage3: TOimage;
    ComboStatu: TOCombo;
    OPanel12: TOPanel;
    EditTarih: TOEdit;
    PAnelTarih: TOPanel;
    OLabel6: TOLabel;
    procedure LabelDoktorKeyPress(Sender: TObject; var Key: Char);
    procedure LabelDoktorDblClick(Sender: TObject);
    procedure ButtonDoktorSecClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure F2Execute(Sender: TObject);
    procedure EscExecute(Sender: TObject);
    procedure F6Execute(Sender: TObject);
  private
    { Private declarations }
  public
    PlanNo : String;
    KapanisModu : String;
    _Statu : Integer;
    AktarilanNo : String;
    DoktorAdi : String;
    DoktorIDi : String;
    DoktorPirimi : Integer;
    DoktorPirimTipii : String;

    Plandan_Islenen_Yapilmadi_Olsun : Boolean;
    Dogrudan_Islenen_Yapilmadi_Olsun : Boolean;
    Dogrudan_Islenen_Tedavilerin_Yapilma_Tarihi_Bos_Olsun : Boolean;

    Procedure Set_Doktor;

    { Public declarations }
  end;

var
  Lib_Tedavi_Form_TedaviyeAktar: TLib_Tedavi_Form_TedaviyeAktar;

implementation

uses Lib_MacroDB, Lib_Macro, _Lib_Const, _Lib_RightCode, _Libs_Search, O_ComponentConst;

{$R *.dfm}

Procedure TLib_Tedavi_Form_TedaviyeAktar.Set_Doktor;
Begin
   DataSetOpen(DataSetDoktor,'Select * From KARTDOKTOR Where CARI_ID = '+Chr(39)+DoktorIDi+Chr(39));

   DoktorPirimi:=0;
   DoktorPirimTipii:='0';

   if DataSetDoktor.FieldByName('PIRIMSEKLI').AsString='01' then
   Begin
     DoktorPirimTipii:='01';
     DoktorPirimi:=DataSetDoktor.FieldByName('PRIMYUZDE').AsInteger;
   end;

   if DataSetDoktor.FieldByName('PIRIMSEKLI').AsString='02' then
   Begin
     DoktorPirimTipii:='02';
     DoktorPirimi:=0;
   end;

   if DataSetDoktor.FieldByName('PIRIMSEKLI').AsString='03' then
   Begin
     DoktorPirimTipii:='03';
     DoktorPirimi:=0;
   end;

   if DataSetDoktor.FieldByName('CALISMASEKLI').AsString='01' then
   Begin
     DoktorPirimi:=0;
     DoktorPirimTipii:='0';
   end;

   DataSetOpen(DoktorTarifesi,'Select * From PERSONEL_ISLEM Where CARI_ID = '+Chr(39)+DoktorIDi+Chr(39));

end;

procedure TLib_Tedavi_Form_TedaviyeAktar.FormShow(Sender: TObject);
 Var
   Sayac : Integer;
begin
   If Dogrudan_Islenen_Tedavilerin_Yapilma_Tarihi_Bos_Olsun Then
   Begin
     PanelTarih.Visible:=True;
     Panel_Tedavi_Tarihi.Enabled:=False;
   end;

   ComboStatu.ItemIndex:=0;
   ActiveControl:=GridTedavi;
   DataSetOpen(DataSet,'Select * From TEDAVI Where ROWNO ='+Chr(39)+'yok'+Chr(39));
   DataSetOpen(DataSetInsert,'Select * From TEDAVI Where ROWNO ='+Chr(39)+'yok'+Chr(39));

   Set_Doktor;
   EditTarih.Text:=Lib_MacroDB.TarihToString(Date,MacroFormat);

   If DataSetPlan.RecordCount>0 Then
   Begin
     DataSetPlan.First;
     Repeat
       If DataSetPlan.FieldByName('AKTARILDI').AsString<>'True' Then
       Begin
         DataSet.Insert;
         for Sayac:=0 To DataSetPlan.FieldCount-1 do
         Begin
           DataSet.Fields[Sayac].AsString:=DataSetPlan.Fields[Sayac].AsString;
         end;
         DataSet.Post;
       end;
       DataSetPlan.Next;
     until DataSetPlan.Eof;
     DataSet.First;
   End;
end;

procedure TLib_Tedavi_Form_TedaviyeAktar.LabelDoktorDblClick(Sender: TObject);
begin
  ButtonDoktorSecClick(Self);
end;

procedure TLib_Tedavi_Form_TedaviyeAktar.LabelDoktorKeyPress(Sender: TObject;
  var Key: Char);
begin
  if Key=#32 then ButtonDoktorSecClick(Self);
end;

procedure TLib_Tedavi_Form_TedaviyeAktar.F2Execute(Sender: TObject);
 Var
  Sayac : Integer;
  RowNo : String;
  RowSayac : Integer;
  _No : String;
begin

   if not Lib_MacroDB.UserRight_NoMessage(UserID,YetkiKodGecmisTarihYetkisi) then
   Begin
     If Lib_MacroDB.StringToTarih(EditTarih.Text,MacroFormat)<Date Then
     Begin
       Lib_Macro.MacroMessage(Message_Attention,'Geçmiþ Tarihe Aktarým Yetkiniz Yok !');
       Exit;
     end;
   end;


   If TedaviNo.Text='' Then
   Begin
     Lib_Macro.MacroMessage(Message_Attention,'Aktarmak Ýstediðiniz Tedavi Numarasýný Giriniz.');
     Exit;
   End;

   RowSayac:=0;
   RowNo:=NewRowNo;

   If DataSet.RecordCount>0 Then
   Begin
     if ComboStatu.ItemIndex=0 then DataSetOpen(DataSetInsert,'Select * From TEDAVI Where HASTA_ID ='+Chr(39)+AktifHastaID+Chr(39)
                                      +' AND TEDAVINO = '+Chr(39)+TedaviNo.Text+Chr(39)
                                      +' AND DPT = '+Chr(39)+'DT'+Chr(39));

     if ComboStatu.ItemIndex=1 then DataSetOpen(DataSetInsert,'Select * From TEDAVI Where HASTA_ID ='+Chr(39)+AktifHastaID+Chr(39)
                                      +' AND TEDAVINO = '+Chr(39)+TedaviNo.Text+Chr(39)
                                      +' AND DPT = '+Chr(39)+'DP'+Chr(39));

     If (DataSetInsert.RecordCount>0) Then
     Begin
       If not Lib_Macro.MacroMessage(Message_Question,'Dikkat ! Dolu bir Tedavi sayfasýna aktarým yapýyorsunuz !#Yine de yapmak istediðinizden eminmisiniz ?') Then Exit;
       if DataSetInsert.FieldByName('KORUMA').AsString='True' then
       Begin
         MacroMessage(Message_Attention,'Aktarýlacak sayfa numarasý kesinleþtirilmiþ ve korumaya alýnmýþ. Aktarým yapamassýnýz !');
         Exit;
       end;
     end;

     DataSet.First;
     Repeat
       if DataSet.FieldByName('SILINDI').AsString='True' then
       Begin
         DataSetInsert.Insert;
         for Sayac := 0 to DataSet.FieldCount-1 do DataSetInsert.Fields[Sayac].AsString:=DataSet.Fields[Sayac].AsString;

         inc(RowSayac);
         _No:=IntToStr(RowSayac);
         if Length(_No)=1 then _No:='00'+_No;
         if Length(_No)=2 then _No:='0'+_No;
         DataSetInsert.FieldByName('ROWNO').AsString:=RowNo+'-'+_No;
         if ComboStatu.ItemIndex=0 then DataSetInsert.FieldByName('DPT').AsString:='DT';
         if ComboStatu.ItemIndex=1 then DataSetInsert.FieldByName('DPT').AsString:='DP';
         DataSetInsert.FieldByName('TEDAVINO').AsString:=TedaviNo.Text;
         DataSetInsert.FieldByName('SAAT').AsString:=TimeToStr(Time);

         DataSetInsert.FieldByName('PLAN_TARIHI').AsDateTime:=Date;

         DataSetInsert.FieldByName('TARIH').AsDateTime:=Lib_MacroDB.StringToTarih(EditTarih.Text,MacroFormat);
         If Dogrudan_Islenen_Tedavilerin_Yapilma_Tarihi_Bos_Olsun Then DataSetInsert.FieldByName('TARIH').AsString:='';

         DataSetInsert.FieldByName('DURUM').AsString:='True';
         If Plandan_Islenen_Yapilmadi_Olsun Then DataSetInsert.FieldByName('DURUM').AsString:='False';

         if ComboStatu.ItemIndex=0 then DataSetInsert.FieldByName('AKTARILDI').AsString:='True';

{         If Trim(LabelDoktor.Text)<>'' Then
         Begin
           DataSetInsert.FieldByName('DOKTOR_ID').AsString:=DoktorIDi;
           DataSetInsert.FieldByName('PIRIM_YUZDESI').AsInteger:=DoktorPirimi;
           DataSetInsert.FieldByName('DOKTOR_PRIM_TIPI').AsString:=DoktorPirimTipii;
           If DoktorPirimTipii = '02' Then
           Begin
             DataSetInsert.FieldByName('PIRIM_YUZDESI').AsInteger:=0;
             DoktorTarifesi.Filtered:=False;
             DoktorTarifesi.Filter:='ISLEM_ID = '+Chr(39)+DataSet.FieldByName('ISLEMID').AsString+Chr(39);
             DoktorTarifesi.Filtered:=True;
             if DoktorTarifesi.RecordCount>0 then DataSetInsert.FieldByName('PIRIM_YUZDESI').AsInteger:=DoktorTarifesi.FieldByName('PRIM_YUZDESI').AsInteger;
           end;

           If DoktorPirimTipii = '03' Then
           Begin
             DataSetInsert.FieldByName('PIRIM').AsInteger:=0;
             DoktorTarifesi.Filtered:=False;
             DoktorTarifesi.Filter:='ISLEM_ID = '+Chr(39)+DataSet.FieldByName('ISLEMID').AsString+Chr(39);
             DoktorTarifesi.Filtered:=True;
             if DoktorTarifesi.RecordCount>0 then DataSetInsert.FieldByName('PIRIM').AsFloat:=DoktorTarifesi.FieldByName('PRIM_TUTARI').AsFloat;
           end;
         end;  }

         DataSetInsert.Post;
         SaveTable_NoCursor(DataSetInsert);
         if ComboStatu.ItemIndex=0 Then SendSQL_NoCursor('Update TEDAVI Set AKTARILDI = '+Chr(39)+'True'+Chr(39)+' Where ROWNO = '+Chr(39)+DataSet.FieldByName('ROWNO').AsString+Chr(39));
       end;
       DataSet.Next;
     Until DataSet.Eof;

     SaveTable(DataSetInsert);
     _Statu:=ComboStatu.ItemIndex;
     AktarilanNo := TedaviNo.Text;
     KapanisModu:='Tamam';
     Close;
   End;

end;

procedure TLib_Tedavi_Form_TedaviyeAktar.ButtonDoktorSecClick(Sender: TObject);
begin
   If not UserRight_NoMessage(UserID,YetkiKodTedaviDoktorSecme) Then
   Begin
     Lib_Macro.MacroMessage(Message_Attention,'Doktor seçme yetkiniz yok !');
     Exit;
   end;

   if DoktorBul(DataSetDoktor,AktifSube_ID) then
   Begin
      DoktorIDi:=DataSetDoktor.FieldByName('CARI_ID').AsString;
      DoktorAdi:=DataSetDoktor.FieldByName('UNVANI').AsString;
      Set_Doktor;
   end;

end;

procedure TLib_Tedavi_Form_TedaviyeAktar.EscExecute(Sender: TObject);
begin
  KapanisModu:='Iptal';
  Close;
end;

procedure TLib_Tedavi_Form_TedaviyeAktar.F6Execute(Sender: TObject);
Var Sayac:Integer;
begin
  DataSetOpen(DataSetTedavi,'SELECT * From TEDAVI WHERE HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39));
  Sayac:=0;

  if ComboStatu.ItemIndex=0 then
  Begin
    Repeat
       Sayac:=Sayac+1;
       DataSetTedavi.Filtered:=False;
       DataSetTedavi.Filter:='DPT = '+Chr(39)+'DT'+Chr(39)
                            +' AND TEDAVINO = '+Chr(39)+IntToStr(Sayac)+Chr(39);
       DataSetTedavi.Filtered:=True;
    Until (Sayac>998) or (DataSetTedavi.RecordCount=0);
    If DataSetTedavi.RecordCount=0 Then TedaviNo.ItemIndex:=Sayac-1 Else
    Begin
      Lib_Macro.MacroMessage(Message_Attention,'Boþ Olan Herhangi bir Tedavi Numarasý Bulunamadý !');
    End;
  end;
  if ComboStatu.ItemIndex=1 then
  Begin
    Repeat
       Sayac:=Sayac+1;
       DataSetTedavi.Filtered:=False;
       DataSetTedavi.Filter:='DPT = '+Chr(39)+'DP'+Chr(39)
                            +' AND TEDAVINO = '+Chr(39)+IntToStr(Sayac)+Chr(39);
       DataSetTedavi.Filtered:=True;
    Until (Sayac>998) or (DataSetTedavi.RecordCount=0);
    If DataSetTedavi.RecordCount=0 Then TedaviNo.ItemIndex:=Sayac-1 Else
    Begin
      Lib_Macro.MacroMessage(Message_Attention,'Boþ Olan Herhangi bir Plan Numarasý Bulunamadý !');
    End;
  end;
end;

end.
