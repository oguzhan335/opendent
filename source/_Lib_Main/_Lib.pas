unit _Lib;

interface

Uses
  SysUtils,
  Classes,
  Windows,
  Forms,
  OForms,
  Dialogs,
  IniFiles,
  DBClient;

  Procedure SetSystemColors;
  Procedure GetMenuStyle(Path : String);
  Function GetMacroXmlData(_Mod:String) : Boolean;
  Function ScreenControl:Boolean;
  Procedure SetFormClientSettings;
  Function ModOku : String;

implementation

Uses
      O_ComponentConst,
      Lib_Macro,
      Lib_MacroDB,
      _Lib_Const,
      ScreenClient,
      DataSets,
      _Lib_Aktivasyon;

Procedure SetSystemColors;
 var
  V1: array [1..5] of integer;
  V2: array [1..5] of longint;
  NCMet: TNonClientMetrics;
Begin
  V1[1] := COLOR_HIGHLIGHT;
  V1[2] := COLOR_HIGHLIGHTTEXT;
  V1[3] := COLOR_WINDOWTEXT;
  V1[4] := COLOR_WINDOW;
  V2[1]:=Component_BurushHighLight;
  V2[2]:=$00FFFFFF;
  V2[3]:=$00000000;
  V2[4]:=$00FFFFFF;
  SetSysColors(4,V1,V2);
end;

Procedure GetMenuStyle(Path : String);
 Var
  IniFile : TIniFile;
  RenkStyle : Integer;
Begin
  IniFile:=TIniFile.Create(Path+'\Renkler.ini');
  Try
    RenkStyle :=IniFile.ReadInteger('COLOR','Type',2);
    SetComponentsColor(RenkStyle);
    SetSystemColors;
  finally
    IniFile.Free;
  end;

  IniFile:=TIniFile.Create(Path+'\Menu.ini');
  Try
    MainFormAlignment :=IniFile.ReadString('MENU','Align','Left');
  finally
    IniFile.Free;
  end;
End;

Function GetMacroXmlData(_Mod:String) : Boolean;
 Var
  AktifHastalar : TStringList;
  CariListe : String;
  HastaID : String;
  HastaNo : Integer;
  i : Integer;
  F: TextFile;
  Gun, Ay, Yil : Integer;
  ff, kk : String;
  St : String;
  Toplam : Integer;
  _Tarih : TDateTime;
  _KayitSayisi : Integer;
  _IptalEdilmis : Boolean;
Begin
  Result:=True;
  _IptalEdilmis:=False;

  Macro_Xml:='xml';
  HastaID:='none';
  Gun:= 16;
  Ay := 11;
  Yil := 2005;
  ff:='Macro';
  ff:=ff+Chr(105);
  ff:=ff+Chr(100);
  ff:=ff+Chr(46);
  ff:=ff+Chr(105);
  ff:=ff+Chr(110);
  ff:=ff+Chr(105);

  Try
    AktifHastalar := TStringList.Create;
    Lib_Macro.GetMacroID(HastaID, ProductCode);
    AktifHastalar.Clear;
    AktifHastalar.Add(HastaID);
    AktifHastalar.SaveToFile(ActivePath+'\'+ff);
  Except
  end;

  Try
    FreeAndNil(AktifHastalar);
  Except
  end;

  if _Mod<>'normal' then
  Begin
    HastaID:=_Mod;
  end;

  Try
    _Lib_Form_Aktivasyon:=T_Lib_Form_Aktivasyon.Create(Application);
    Try
      If _Lib_Form_Aktivasyon.MakineIptal_mi(HastaID) Then
      Begin
        Result:=False;
        _IptalEdilmis:=True;
        Lib_Macro.MacroMessage(Message_Attention,'Hata Oluþtu Üreticiniz ile görüþünüz');
      end;
      DemoBitisTarihi:=_Lib_Form_Aktivasyon.AktivasyonBitis(HastaID);
    finally
      _Lib_Form_Aktivasyon.Free;
    end;
  Except
  end;

  {Hasta Kimligi---------------------------------------------------------------------------------}
  kk:=Chr(107);
  kk:=kk+Chr(101);
  kk:=kk+Chr(121);
  kk:=kk+Chr(46);
  kk:=kk+Chr(105);
  kk:=kk+Chr(110);
  kk:=kk+Chr(105);
  Try
    AssignFile(F,ActivePath+'\'+kk);
    Reset(F);
    Readln(F,CariListe);
    CloseFile(F);
    Toplam:=0;
    for i:=1 to Length(HastaID) do
    Begin
      Toplam:=Toplam+Ord(HastaID[i])*i;
    end;
    St:='';
    for i := 1 to Length(HastaID) do
    Begin
      HastaNo := Ord(HastaID[i]);
      HastaNo := (HastaNo+Yil)*Ay+Gun;
      St:=St+IntToStr(HastaNo);
      St:=St+IntToStr(HastaNo+Toplam*i);
    end;

    if not _IptalEdilmis Then
    Begin
      if St+IntToStr(HastaNo*33+13)=CariListe then Macro_Xml:='1Tedavi';
      if St+IntToStr(HastaNo*34+14)=CariListe then Macro_Xml:='2Tedavi';
      if St+IntToStr(HastaNo*35+15)=CariListe then Macro_Xml:='3Tedavi';
    end;

    if Copy(CariListe,1,9)='SaglikNet' then
    Begin
      Macro_Xml:='SaglikNet';
      if (not _IptalEdilmis) And (_Mod<>'normal') then
      Begin
        if St+IntToStr(HastaNo*35+15)=Copy(CariListe,11,Length(CariListe)-10) then Macro_Xml:='SaglikNet_Lisans';
      end;
    end;
    if Copy(CariListe,1,4)='Demo' then
    Begin
      Macro_Xml:='Demo';
    end;
  Except
    Macro_Xml := 'xml';
  end;
  {Hasta Kimligi---------------------------------------------------------------------------------}

  if Copy(Macro_XML,2,1)='T' then Exit;
  if Copy(Macro_XML,1,9)='SaglikNet' then Exit;

  if Macro_XML='Demo' then
  Begin
    Try
      _KayitSayisi:=100;
      _KayitSayisi:=RecordCount('Select HASTA_ID From KARTHASTA Where SILINDI <> '+Chr(39)+'True'+Chr(39));

      If (_KayitSayisi>=50) Then
      Begin
        Result:=False;
        Lib_Macro.MacroMessage(Message_Attention,'Demo sürümünde sadece 50 hasta girilebilir...#Lisans için iletiþime geçiniz...#www.macrodental.com.tr');
        _Lib_Form_Aktivasyon:=T_Lib_Form_Aktivasyon.Create(Application);
        Try
          _Lib_Form_Aktivasyon.ShowModal;
          finally
          _Lib_Form_Aktivasyon.Free;
        end;
      end
      else If (_KayitSayisi>=30) Then
      Begin
        Lib_Macro.MacroMessage(Message_Okey,'Demo modunda '+IntToStr(50-_KayitSayisi)+' hasta hakkýnýz kaldý...');
      end;
    Except
    End;
    Exit;
  end;

  Try
    IF (Copy(CariListe,1,9)<>'SaglikNet') And (Macro_XML<>'Demo') Then
    Begin
      Result:=False;
      _Lib_Form_Aktivasyon:=T_Lib_Form_Aktivasyon.Create(Application);
      Try
        _Lib_Form_Aktivasyon.ShowModal;
      finally
        _Lib_Form_Aktivasyon.Free;
      end;
    end;
  Except
  end;
End;

Function ScreenControl:Boolean;
Begin
  Result:=True;
  If (Screen.Width<1024) or (Screen.Height<600) Then
  Begin
    Lib_Macro.MacroMessage(Message_Okey,'Yazýlýmýn çalýþmasý için ekran çözünürlüðü en az'+Chr(13)+'1024x600 pixel olmalýdýr !');
    Result:=False;
  End;
End;


Procedure SetFormClientSettings;
Begin
  FFormX:=FormScreenClient.Left;
  FFormY:=FormScreenClient.Top;
  FFormWidth:=FormScreenClient.Width;
  FFormHeight:=FormScreenClient.Height;
end;

Function ModOku : String;
 Var
  _DataSet : TClientDataSet;
  _Mod : String;
Begin
  _Mod:='1';
  
  Try
    _DataSet:=TClientDataSet.Create(nil);
    Try
      DataSetOpen(_DataSet, 'Select A40 From AYAR Where ROWNO = '+Chr(39)+'0'+Chr(39));
      if _DataSet.RecordCount>0 then _Mod := _DataSet.FieldByName('A40').AsString;
    finally
      _DataSet.Free;
      _DataSet:=nil;
    end;
  Except
  end;

  if (_Mod<>'1') And (_Mod<>'2') then _Mod:='1';
  
  Result:=_Mod;
end;



end.
