unit Lib_MacroDB;

interface

Uses
  SysUtils,
  Classes,
  SimpleDS,
  DB,
  DBClient,
  SqlExpr,
  DateUtils,
  Forms,
  Dialogs,
  XMLDoc,
  Uni,
  UniProvider,
  SQLServerUniProvider,
  Windows,
  TypInfo;

  {---------------------------------------------------------------------------------------------------------}
  Function DataBaseCreate(Server:String; Schema:String; UserName:String; Password:String):Boolean;
  Function DataBaseFree:Boolean;
  Function DataBaseConnect:Boolean;
  Function ExistRecord(SQLText : String):Boolean;
  Function RecordCount(SQLText : String):Integer;
  Function GetFieldText(Var DataSet : TClientDataSet; SQLString : String; Field : String):String;
  {---------------------------------------------------------------------------------------------------------}
  Procedure DataSetOpen(Var DataSet : TClientDataSet; SQLString : String);
  Procedure DataSetTimerOpen(Var DataSet : TClientDataSet; SQLString : String);
  Procedure SendSQL(SQLString : String);
  Procedure SendSQL_NoCursor(SQLString : String);
  Function SendSQL_NoError(SQLString : String):Boolean;
  Function SendSQL_NoError_NoLog(SQLString : String):Boolean;
  Procedure SaveTable(Var Dataset : TClientDataSet);
  Procedure SaveTable_NoCursor(Var Dataset : TClientDataSet);
  Procedure DeleteTable(Var Dataset : TClientDataSet);
  {---------------------------------------------------------------------------------------------------------}
  Function UserRight(UserID:String; RightCode:String):Boolean;
  Function UserGroupRight(UserID:String; RightGroupCode:String):Boolean;
  Function UserRight_NoMessage(UserID:String; RightCode:String):Boolean;
  Function UserRight_Insert(UserID:String; RightCode:String):Boolean;
  Function UserRight_Update(UserID:String; RightCode:String):Boolean;
  Function UserRight_Update_NoMessage(UserID:String; RightCode:String):Boolean;
  Function UserRight_Delete(UserID:String; RightCode:String):Boolean;
  {---------------------------------------------------------------------------------------------------------}
  Function TarihToISOString(Tarih : TDateTime):String;
  Function TarihToString(Tarih:TDateTime; Format:String):String;
  Function TimeToString(Tarih:TDateTime; Format:String):String;
  Function StringToTarih(Tarih:String; Format:String):TDateTime;
  Function TarihToISO(Tarih:String; Format:String):String;
  Function DoubleToString(Number:Double; Format:String):String;
  Function DoubleToISOString(Number:Double):String;
  Function DoubleToDouble_Two(Number:Double):Double;
  Function NewRowNo:String;
  Function NewRowNo_Floati:String;
  Function NewIDNo(_Field : String; SQLString : String) : Integer;
  Function IntegerGetFormatString(_Value : Integer; StartString : String; _Pos : Integer) : String;


  Function FieldToFormatString(Field : TField):String;

  Procedure OpenDataSet(SQLString:String);
  Procedure GonderSQL(SQLString:String);
  Procedure PostTable(Var DataSet : TClientDataSet);
  Procedure GetRecordIsExist(SQLString : String);
  Procedure GetRecordCount(SQLString : String);
  Procedure FreeDataBase;
  Procedure ShowProgressBar;

  Function ServerControl(AcilisModu:String;Parametre1:String;Parametre2:String;Parametre3:String;HataMesaji:String):Boolean;

  Function TarihToStr(Tarih:TField):String;
  Function SaatToStr(Saat:TField):String;
  Function VeriOku(Field : TField):String;
  Function VeriyiOku(Field : TField):String;
  Function VeriArindir(Veri : String):String;

implementation

Uses Lib_Macro, Lib_MacroDB_Const,
Lib_MacroDB_Save,

  Lib_MacroDB_Connection_Control,
  _Lib_Const;

Function DataBaseCreate(Server:String; Schema:String; UserName:String; Password:String):Boolean;
Begin
  ActiveSchema    := Schema;
  ActiveServer    := Server;
  ActiveUser      := UserName;
  ActivePassword  := Password;
  Result:=True;

  If not Assigned(DataSetFind) Then DataSetFind:=TClientDataSet.Create(nil);
  If not Assigned(DataSetDelta) Then DataSetDelta:=TClientDataSet.Create(nil);
  If not Assigned(Connection) Then Connection:=TSQLConnection.Create(nil);
  If not Assigned(SQLCommand) Then SQLCommand:=TSQLDataSet.Create(nil);
  If not Assigned(DataSetBuffer) Then DataSetBuffer:=TSimpleDataSet.Create(nil);
  If not Assigned(DataSetBufferTimer) Then DataSetBufferTimer:=TSimpleDataSet.Create(nil);

  Connection.LoginPrompt:=False;
  SQLCommand.SQLConnection:=Connection;
  DataSetBuffer.Connection:=Connection;
  DataSetBufferTimer.Connection:=Connection;
End;

Function DataBaseFree : Boolean;
Begin
  Result:=False;

  FreeDataBase;

  ActiveSchema      := '';
  ActiveServer      := '';
  ActiveUser        := '';
  ActivePassword    := '';

  Result:=True;
end;

Function DataBaseConnect:Boolean;
Begin
   Result:=False;
   Try
     Connection.Close;
     Connection.Params.Clear;
     Connection.ConnectionName:='MySQLConnection';
     Connection.DriverName:='MySQL';
     Connection.GetDriverFunc:='getSQLDriverMYSQL';
     Connection.LibraryName:='dbexpmysql.dll';
     Connection.VendorLib:='libmysql.dll';
     Connection.Params.Add('HostName='+ActiveServer);
     Connection.Params.Add('Database=macrodental');
     Connection.Params.Add('User_Name='+ActiveUser);
     Connection.Params.Add('Password='+ActivePassword);
     Connection.Open;
     Result:=True;
   Except
     Result:=False;
   end;
End;

Function SendSQL_NoError(SQLString : String):Boolean;
Begin
  Try
   GonderSQL(SqlString);
   Result:=True;
  Except
   Result:=False;
  end;
End;

Function SendSQL_NoError_NoLog(SQLString : String):Boolean;
Begin
  Try
    SQLCommand.CommandText:=SQLString;
    SQLCommand.ExecSQL(True);
    Result:=True;
  Except
    Result:=False;
  End;
end;


Function ExistRecord(SQLText : String):Boolean;
Begin
  Result:=False;

  Try
    GetRecordIsExist(SQLText);
  Except
    on E : Exception do
    Begin
      ServerControl('GetRecordIsExist', SQLText, '', '', E.Message);
    end;
  end;

  if DataSetBuffer.RecordCount>0 then Result:=True;
End;

Function RecordCount(SQLText : String):Integer;
Begin
  Result:=0;

  Try
    GetRecordCount(SQLText);
  Except
    on E : Exception do
    Begin
      ServerControl('GetRecordCount', SQLText, '', '', E.Message);
    end;
  end;

  Result:=DataSetBuffer.RecordCount;
end;

Procedure DataSetOpen(Var DataSet : TClientDataSet; SQLString : String);
 Var
  _Sayac : Integer;
Begin
  Try
    OpenDataSet(SQLString);
  Except
    on E : Exception do
    Begin
      ServerControl('DataSetOpen',SqlString,'','',E.Message);
    end;
  end;

  If DataSetBuffer.Active Then
  Begin
    DataSet.Close;
    DataSet.Data:=DataSetBuffer.Data;
    DataSet.CommandText:=SQLString;
    DataSet.Filtered:=False;
    DataSet.Filter:='';
    DataSet.Open;
    DataSetBuffer.Close;
  end;
End;

Function GetFieldText(Var DataSet : TClientDataSet; SQLString : String; Field : String):String;
 Var
  St : String;
  _Fields : Array [1..2] of String;
  _Position : Integer;
Begin
  St:='';

  _Fields[1]:=Field;
  _Fields[2]:='';

  _Position:=Pos(',',Field);
  if _Position>0 then _Fields[1]:=Copy(Field,1,_Position-1);
  if _Position>0 then _Fields[2]:=Copy(Field,_Position+1,Length(Field)-_Position);

  DataSetOpen(DataSet,SQLString);
  if DataSet.RecordCount>0 then
  Begin
    DataSet.First;
    Repeat
      if _Fields[2]<>'' then
      Begin
        St:=St+Chr(13)+Trim(DataSet.FieldByName(_Fields[1]).AsString)+'. '+Trim(DataSet.FieldByName(_Fields[2]).AsString);
      end;
      if _Fields[2]='' then
      Begin
        St:=St+Chr(13)+Trim(DataSet.FieldByName(_Fields[1]).AsString);
      end;
      DataSet.Next;
    until DataSet.Eof;
  end;
  Result:=St;
end;

Procedure DataSetTimerOpen(Var DataSet : TClientDataSet; SQLString : String);
Begin
  Try
    DataSetBufferTimer.Close;
    DataSetBufferTimer.DataSet.CommandText:=SQLString;
    DataSetBufferTimer.Open;
  Except
  end;

  Try
    DataSet.Close;
    DataSet.Data:=DataSetBufferTimer.Data;
    DataSet.CommandText:=SQLString;
    DataSet.Open;
    DataSetBufferTimer.Close;
  Except
  end;
end;

Procedure SendSQL(SQLString : String);
Begin
  ShowProgressBar;

  Try
   GonderSQL(SqlString);
  Except
   on E : Exception do
   Begin
     ServerControl('SQLGonder',SqlString,'','',E.Message);
   end;
  end;
End;

Procedure SendSQL_NoCursor(SQLString : String);
Begin
  Try
   GonderSQL(SqlString);
  Except
   on E : Exception do
   Begin
     ServerControl('SQLGonder',SqlString,'','',E.Message);
   end;
  end;
End;

Procedure SaveTable(Var Dataset : TClientDataSet);
Begin

  ShowProgressBar;

  PostTable(DataSet);
End;

Procedure SaveTable_NoCursor(Var Dataset : TClientDataSet);
Begin
  PostTable(DataSet);
End;

Procedure DeleteTable(Var Dataset : TClientDataSet);
Begin
  If DataSet.Active=False Then Exit;
  If DataSet.RecordCount=0 Then
  Begin
    MacroMessage(Message_Attention,'Silinecek veri bulunamad� !');
    Exit;
  End;
  If not MacroMessage(Message_Question,'Bu kayd� silmek istedi�inizden emin misiniz?') Then Exit;
  DataSet.Delete;
  ShowProgressBar;
  PostTable(DataSet);
End;

Function UserRight(UserID:String; RightCode:String):Boolean;
 Var
  Yetkili : Boolean;
Begin
  Result:=False;
  Yetkili:=False;

  if UserID='0' Then Yetkili:=True else
  Begin
    DataSetOpen(DataSetFind,'Select * from KULLANICIYETKILERI Where KULLANICIID = '+Chr(39)+UserID+Chr(39));
    If DataSetFind.Locate('YETKIKODU',RightCode,[loCaseInsensitive]) Then Yetkili:=True;
  end;

  if Not Yetkili then
  Begin
    MacroMessage(Message_Attention,'Bu men�ye giri� yetkiniz bulunmuyor !');
  end;
  
  Result:=Yetkili;
end;

Function UserGroupRight(UserID:String; RightGroupCode:String):Boolean;
 Var
  Yetkili : Boolean;
Begin
  Result:=False;
  Yetkili:=False;

  if UserID='0' Then Yetkili:=True else
  Begin
    DataSetOpen(DataSetFind,'Select * from KULLANICIYETKILERI Where KULLANICIID = '+Chr(39)+UserID+Chr(39));
    If DataSetFind.Locate('YETKIGRUPKODU',RightGroupCode,[loCaseInsensitive]) Then Yetkili:=True;
  end;

  if Not Yetkili then
  Begin
    MacroMessage(Message_Attention,'Bu men�ye giri� yetkiniz bulunmuyor !');
  end;

  Result:=Yetkili;
end;

Function UserRight_NoMessage(UserID:String; RightCode:String):Boolean;
 Var
  Yetkili : Boolean;
Begin
  Result:=False;
  Yetkili:=False;

  if UserID='0' Then Yetkili:=True else
  Begin
    DataSetOpen(DataSetFind,'Select * from KULLANICIYETKILERI Where KULLANICIID = '+Chr(39)+UserID+Chr(39));
    If DataSetFind.Locate('YETKIKODU',RightCode,[loCaseInsensitive]) Then Yetkili:=True;
  end;

  Result:=Yetkili;
end;

Function UserRight_Insert(UserID:String; RightCode:String):Boolean;
 Var
  Yetkili : Boolean;
Begin
  Result:=False;
  Yetkili:=False;
  if UserID='0' Then Yetkili:=True else
  Begin
    DataSetOpen(DataSetFind,'Select * from KULLANICIYETKILERI Where KULLANICIID = '+Chr(39)+UserID+Chr(39));
    If DataSetFind.Locate('YETKIKODU',RightCode,[loCaseInsensitive]) Then
    If DataSetFind.FieldByName('EKLEME').AsString='True' Then Yetkili:=True;
  end;

  if Not Yetkili then
  Begin
    MacroMessage(Message_Attention,'Bu men� i�in, veri ekleme yetkiniz yok !');
  end;
  Result:=Yetkili;
end;

Function UserRight_Update(UserID:String; RightCode:String):Boolean;
 Var
  Yetkili : Boolean;
Begin
  Result:=False;
  Yetkili:=False;
  if UserID='0' Then Yetkili:=True else
  Begin
    DataSetOpen(DataSetFind,'Select * from KULLANICIYETKILERI Where KULLANICIID = '+Chr(39)+UserID+Chr(39));
    If DataSetFind.Locate('YETKIKODU',RightCode,[loCaseInsensitive]) Then
    If DataSetFind.FieldByName('DUZELTME').AsString='True' Then Yetkili:=True;
  end;

  if Not Yetkili then
  Begin
    MacroMessage(Message_Attention,'Bu men� i�in, kaydetme yetkiniz yok !');
  end;
  Result:=Yetkili;
end;

Function UserRight_Update_NoMessage(UserID:String; RightCode:String):Boolean;
 Var
  Yetkili : Boolean;
Begin
  Result:=False;
  Yetkili:=False;
  if UserID='0' Then Yetkili:=True else
  Begin
    DataSetOpen(DataSetFind,'Select * from KULLANICIYETKILERI Where KULLANICIID = '+Chr(39)+UserID+Chr(39));
    If DataSetFind.Locate('YETKIKODU',RightCode,[loCaseInsensitive]) Then
    If DataSetFind.FieldByName('DUZELTME').AsString='True' Then Yetkili:=True;
  end;

  if Not Yetkili then
  Begin
    //MacroMessage(Message_Attention,'Bu men� i�in, kaydetme yetkiniz yok !');
  end;
  Result:=Yetkili;
end;

Function UserRight_Delete(UserID:String; RightCode:String):Boolean;
 Var
  Yetkili : Boolean;
Begin
  Result:=False;
  Yetkili:=False;
  if UserID='0' Then Yetkili:=True else
  Begin
    DataSetOpen(DataSetFind,'Select * from KULLANICIYETKILERI Where KULLANICIID = '+Chr(39)+UserID+Chr(39));
    If DataSetFind.Locate('YETKIKODU',RightCode,[loCaseInsensitive]) Then
    If DataSetFind.FieldByName('SILME').AsString='True' Then Yetkili:=True;
  end;

  if Not Yetkili then
  Begin
    MacroMessage(Message_Attention,'Bu men� i�in, silme yetkiniz yok !');
  end;
  Result:=Yetkili;

end;


Function TarihToISOString(Tarih : TDateTime):String;
 Var
   Y,m,d : Word;
   yy,mm,dd : String;
Begin
   Result:='';
   Try
     DecodeDate(Tarih,y,m,d);
     if y<1900 then Result:=''
     else
     Begin
       yy:=IntToStr(y);
       mm:=IntToStr(m);
       if Length(mm)=1 then mm:='0'+mm;
       dd:=IntToStr(d);
       if Length(dd)=1 then dd:='0'+dd;
       Result:=yy+'-'+mm+'-'+dd;
     end;
   except
   end;
end;

Function TarihToString(Tarih:TDateTime; Format:String):String;
 Var
   Y,m,d : Word;
   yy,mm,dd : String;
   T : TDateTime;
Begin
  Result:='';
  if Format='Tr' then
  Begin
   Try
     DecodeDate(Tarih,y,m,d);
     yy:=IntToStr(y);
     mm:=IntToStr(m);
     if Length(mm)=1 then mm:='0'+mm;
     dd:=IntToStr(d);
     if Length(dd)=1 then dd:='0'+dd;
     Result:=dd+'.'+mm+'.'+yy;
     T:=EncodeDate(y,m,d);
   except
     Result:='';
   end;
  end;
end;

Function TimeToString(Tarih:TDateTime; Format:String):String;
 Var
   Sa,Da,Sn,Sl : Word;
   _Sa,_Da,_Sn : String;
   T : TDateTime;
Begin
  Result:='';
  if Format='Tr' then
  Begin
   Try
     DecodeTime(Tarih,Sa,Da,Sn,Sl);
     _Sa:=IntToStr(Sa);
     _Da:=IntToStr(Da);
     _Sn:=IntToStr(Sn);
     if Length(_Sa)=1 then _Sa:='0'+_Sa;
     if Length(_Da)=1 then _Da:='0'+_Da;
     if Length(_Sn)=1 then _Sn:='0'+_Sn;
     Result:=_Sa+':'+_Da+':'+_Sn;
     T:=Date;
     T:=EncodeTime(Sa,Da,Sn,0);
   except
     Result:='';
   end;
  end;
end;

Function StringToTarih(Tarih:String; Format:String):TDateTime;
 Var
  Y,m,d : Word;
Begin
  if Format='Tr' then
  Begin
   Try
     y:=StrToInt(Copy(Tarih,7,4));
     m:=StrToInt(Copy(Tarih,4,2));
     d:=StrToInt(Copy(Tarih,1,2));
     Result := EncodeDate(y,m,d);
   except
     Lib_Macro.MacroMessage(Message_Attention,'Yanl�� bir tarih girdiniz !');
     abort;
   end;
  end;
end;

Function TarihToISO(Tarih:String; Format:String):String;
 Var
  T : TDateTime;
  Y,M,D : Integer;
Begin
  Result:='';
  if Format='Tr' then
  Begin
   Try
     Y:=StrToInt(Copy(Tarih,7,4));
     M:=StrToInt(Copy(Tarih,4,2));
     D:=StrToInt(Copy(Tarih,1,2));
     Result:=Copy(Tarih,7,4)+'-'+Copy(Tarih,4,2)+'-'+Copy(Tarih,1,2);
     T:=EncodeDate(y,m,d);
   except
     Result:='';
     Lib_Macro.MacroMessage(Message_Attention,'Yanl�� bir tarih girdiniz !');
     abort;
   end;
  end;
end;

Function DoubleToString(Number:Double; Format:String):String;
 Var
  _Format:TFormatSettings;
  _FloatFormat: TFloatFormat;
Begin
  Result:='';
  If Format='Tr' Then
  Begin
    _Format.DecimalSeparator:=',';
    _Format.ThousandSeparator:='.';
    _FloatFormat:=ffNumber;
    Result:=FloatToStr(Round(Number*100)/100,_Format);
   end;
end;

Function DoubleToISOString(Number:Double):String;
 Var
  _Format:TFormatSettings;
  _FloatFormat: TFloatFormat;
Begin
  Result:='';
  _Format.DecimalSeparator:='.';
  _Format.ThousandSeparator:=',';
  _FloatFormat:=ffGeneral;
  Result:=FloatToStr(Round(Number*100)/100,_Format);
  //Result:=SysUtils.FloatToStrF(Number,_FloatFormat,20,2,_Format);
end;

Function DoubleToDouble_Two(Number:Double):Double;
Begin
  Result:=Round(Number*100)/100;
end;

Function NewRowNo:String;
 Var
  Str : String;
  Function _Get_RowNo : String;
   Var
    a,b,c,d,e,f,g : Word;
    Yil,Ay,Gun,Saat,Dakka,Saniye,Salise : String;
  Begin
    Result:='';
    DecodeDateTime(now,a,b,c,d,e,f,g);
    Yil:=IntToStr(a);
    Ay:=IntToStr(b);
    if Length(IntToStr(b))=1 then Ay:='0'+IntToStr(b);
    Gun:=IntToStr(c);
    if Length(IntToStr(c))=1 then Gun:='0'+IntToStr(c);
    Saat:=IntToStr(d);
    if Length(IntToStr(d))=1 then Saat:='0'+IntToStr(d);
    Dakka:=IntToStr(e);
    if Length(IntToStr(e))=1 then Dakka:='0'+IntToStr(e);
    Saniye:=IntToStr(f);
    if Length(IntToStr(f))=1 then Saniye:='0'+IntToStr(f);
    Salise:=IntToStr(g);
    if Length(IntToStr(g))=1 then Salise:='000'+IntToStr(g);
    if Length(IntToStr(g))=2 then Salise:='00'+IntToStr(g);
    if Length(IntToStr(g))=3 then Salise:='0'+IntToStr(g);
    Salise:=Copy(Salise,1,4);
    Result:=Yil+'-'+Ay+'-'+Gun+'-'+Saat+'-'+Dakka+'-'+Saniye+'-'+Salise;
  End;
begin
  Str:=_Get_RowNo;
  Repeat
  until Str<>_Get_RowNo;
  Result:=_Get_RowNo;
end;

Function NewRowNo_Floati:String;
 Var
  Str : String;
  Function _Get_RowNo : String;
   Var
    a,b,c,d,e,f,g : Word;
    Yil,Ay,Gun,Saat,Dakka,Saniye,Salise : String;
  Begin
    Result:='';
    DecodeDateTime(now,a,b,c,d,e,f,g);
    Yil:=IntToStr(a);
    Ay:=IntToStr(b);
    if Length(IntToStr(b))=1 then Ay:='0'+IntToStr(b);
    Gun:=IntToStr(c);
    if Length(IntToStr(c))=1 then Gun:='0'+IntToStr(c);
    Saat:=IntToStr(d);
    if Length(IntToStr(d))=1 then Saat:='0'+IntToStr(d);
    Dakka:=IntToStr(e);
    if Length(IntToStr(e))=1 then Dakka:='0'+IntToStr(e);
    Saniye:=IntToStr(f);
    if Length(IntToStr(f))=1 then Saniye:='0'+IntToStr(f);
    Salise:=IntToStr(g);
    if Length(IntToStr(g))=1 then Salise:='000'+IntToStr(g);
    if Length(IntToStr(g))=2 then Salise:='00'+IntToStr(g);
    if Length(IntToStr(g))=3 then Salise:='0'+IntToStr(g);
    Salise:=Copy(Salise,1,4);
    Result:=Yil+Ay+Gun+Saat+Dakka+Saniye+Salise;
  End;
begin
  Str:=_Get_RowNo;
  Repeat
  until Str<>_Get_RowNo;
  Result:=_Get_RowNo;
end;


Function NewIDNo(_Field : String; SQLString : String) : Integer;
 Var
  _Okunan : Integer;
  _Sayac : Integer;
  _Tamam:Boolean;
Begin
  DataSetOpen(DataSetFind,SQLString);

  _Sayac:=0;
  if DataSetFind.RecordCount>0 then
  Begin
     DataSetFind.Last;
    _Sayac:=DataSetFind.FieldByName(_Field).AsInteger;
  end;

  if _Sayac<0 then _Sayac:=0;
  
  Result:=_Sayac+1;
End;

Function IntegerGetFormatString(_Value : Integer; StartString : String; _Pos : Integer) : String;
 Var
  Kodu : String;
  _Kodu : String;
  _KodLength : Integer;
  Sayac : Integer;
Begin
   _Kodu:='none';

   if _Value>0 then
   Begin
     Kodu:=IntToStr(_Value);
     _KodLength:=Length(Kodu);
     for Sayac := 1 to 6-_KodLength do
     Begin
       Kodu:='0'+Kodu;
     end;

     _Kodu:='';
     For Sayac := 1 To Length(Kodu) do
     Begin
       _Kodu:=_Kodu+Kodu[Sayac];
       if Sayac<Length(Kodu) then
       if Sayac-(_Pos*Trunc(Sayac/_Pos))=0 then _Kodu:=_Kodu+'.';
     end;
   end;

   Result:=StartString+'.'+_Kodu;
End;


Function FieldToFormatString(Field : TField):String;
Begin
  Result:=VeriOku(Field);
end;


Procedure OpenDataSet(SQLString:String);
Begin
  DataSetBuffer.Close;
  DataSetBuffer.DataSet.CommandText:=SQLString;
  DataSetBuffer.Open;
end;

Procedure GonderSQL(SQLString:String);
Begin
  SQLCommand.CommandText:='Insert Into SQL_LOG (ROWNO,SQL_STRING,EXECUTE) Values('
      +'"'+NewRowNo_Floati+'",'
      +'"'+SQLString+'",'
      +'"'+'True'+'")';
  SQLCommand.ExecSQL(True);

  SQLCommand.CommandText:=SQLString;
  SQLCommand.ExecSQL(True);
end;

Procedure PostTable(Var DataSet : TClientDataSet);
 Var
  ErrorCode : Integer;
  Tablo : String;
  UpdateStatutusu : String;
  SQLSt1 : String;    SQLSt2 : String;
  SQLSt:String;
  i : Integer;
  OkunanVeri : String;
  AktifKayit : String;
  KomutIsledi : Boolean;

  Function TabloBul(SQLSt:String):String;
   Var
    Table : String;
    Pozisyon : Integer;
  Begin
    Pozisyon:=Pos('FROM',UpperCase(SQLSt));
    If Pozisyon=0 Then Result:='none';
    Table:='';
    Pozisyon:=Pozisyon+4;
    If Length(SQLSt)>Pozisyon Then
    Repeat
      Inc(Pozisyon);
      Table:=Table+SQLSt[Pozisyon];
    Until (Pozisyon>=Length(SQLSt)) or (SQLSt[Pozisyon]=' ');
    Result:=Table;
  End;

Begin
  if DataSet.Active then AktifKayit:=DataSet.Fields[0].AsString;

  Try DataSetDelta.Data:=DataSet.Delta; Except Exit; End;

  Try If DataSetDelta.IsEmpty Then exit; Except Exit; End;

  Try
    Tablo:=TabloBul(DataSet.CommandText);
    If Tablo='none' Then Exit;
    If not DataSetDelta.IsEmpty Then
    Begin
      DataSetDelta.First;
      Repeat
         UpdateStatutusu := GetEnumName(TypeInfo(TUpdateStatus),Integer(DataSetDelta.UpdateStatus));

         If UpdateStatutusu='usUnmodified' Then
         Begin
           SQLSt1:='Update '+Tablo+' Set ';
           SQLSt2:=' Where ';
           SQLSt2:=SQLSt2+DataSetDelta.FieldDefs[0].Name+' = '+Chr(39)+DataSetDelta.Fields[0].AsString+Chr(39);
           DataSetDelta.Next;
           For i:=0 To DataSetDelta.FieldCount-1 Do
           Begin
             OkunanVeri:=VeriyiOku(DataSetDelta.Fields[i]);
             If OkunanVeri<>'none' Then
             Begin
               SQLSt1:=SQLSt1+DataSetDelta.FieldDefs[i].Name+' = '+OkunanVeri+', ';
             End;
           End;
           SQLSt1:=Copy(SQLSt1,1,Length(SQLSt1)-2);
           SQLSt:=SQLSt1+SQLSt2;
           SendSQL_NoCursor(SQLSt);
         End;

         If UpdateStatutusu='usInserted' Then
         Begin
           SQLSt:='INSERT INTO '+Tablo+' (';
           For i:=0 To DataSetDelta.FieldCount-1 Do
           Begin
              OkunanVeri:=VeriyiOku(DataSetDelta.Fields[i]);
              If (OkunanVeri<>'none') Then
              Begin
                 SQLSt:=SQLSt+DataSetDelta.Fields[i].FieldName+',';
              End;
           End;
           SQLSt:=Copy(SQLSt,1,Length(SQLSt)-1)+')';
           SQLSt:=SQLSt+' Values (';
           For i:=0 To DataSetDelta.FieldCount-1 Do
           Begin
              OkunanVeri:=VeriyiOku(DataSetDelta.Fields[i]);
              If OkunanVeri<>'none' Then
              Begin
                SQLSt:=SQLSt+OkunanVeri+',';
              End;
           End;
           SQLSt:=Copy(SQLSt,1,Length(SQLSt)-1)+')';
           SendSQL_NoCursor(SQLSt);
           AktifKayit:=DataSetDelta.Fields[0].AsString;
         End;

         If UpdateStatutusu='usDeleted' Then
         Begin
           SQLSt:='DELETE FROM '+Tablo+' WHERE ';
           SQLSt:=SQLSt+DataSetDelta.FieldDefs[0].Name+' = '
                   +Chr(39)+DataSetDelta.Fields[0].AsString+Chr(39);
           SendSQL_NoCursor(SQLSt);
         End;
         DataSetDelta.Next;
      Until DataSetDelta.Eof;
    End;
    DataSetOpen(DataSet,DataSet.CommandText);
    DataSet.Locate(DataSet.Fields[0].FieldName,AktifKayit,[]);
  Except
    ShowMessage('Bilinmeyen Bir Hata Olu�tu');
    Halt;
  End;
end;

Procedure GetRecordIsExist(SQLString : String);
Begin
  DataSetBuffer.Close;
  DataSetBuffer.DataSet.CommandText:=SQLString;
  DataSetBuffer.Open;
end;

Procedure GetRecordCount(SQLString : String);
Begin
  DataSetBuffer.Close;
  DataSetBuffer.DataSet.CommandText:=SQLString;
  DataSetBuffer.Open;
end;

Procedure FreeDataBase;
Begin
  Repeat
    Try FreeAndNil(SQLCommand); Except End;
  Until not Assigned(SQLCommand);

  Repeat
    Try FreeAndNil(DataSetBuffer); Except End;
  Until not Assigned(DataSetBuffer);

  Repeat
    Try FreeAndNil(DataSetBufferTimer); Except End;
  Until not Assigned(DataSetBufferTimer);

  Repeat
    Try FreeAndNil(Connection); Except End;
  Until not Assigned(Connection);

  Repeat
    Try FreeAndNil(DataSetDelta); Except End;
  Until not Assigned(DataSetDelta);

  Repeat
    Try FreeAndNil(DataSetFind); Except End;
  Until not Assigned(DataSetFind);
end;

Procedure ShowProgressBar;
Begin
  Application.CreateForm(TFormDatabaseCursor, FormDatabaseCursor);
  Try
    FormDatabaseCursor.ShowModal;
  finally
    FormDatabaseCursor.Free;
  end;
end;

Function ServerControl(AcilisModu:String;Parametre1:String;Parametre2:String;Parametre3:String;HataMesaji:String):Boolean;
 Var
  ProgramHalted : Boolean;
Begin
  Result:=False;

  ProgramHalted:=False;

  Application.CreateForm(TFormConnectionControl, FormConnectionControl);
  Try
    FormConnectionControl.Mesaj:=HataMesaji;
    FormConnectionControl.AcilisModu:=AcilisModu;
    FormConnectionControl.Parametter1:=PArametre1;
    FormConnectionControl.Parametter2:=Parametre2;
    FormConnectionControl.Parametter3:=Parametre3;
    FormConnectionControl.ShowModal; {Hata cozunlenmeden cikis yok}
    Result:=True;
    If FormConnectionControl.KapanisModu='Halt' Then ProgramHalted:=True;{Hata cozumlenmesse kullanici programi sonlandirabilir ama devam edemez}
  finally
    FormConnectionControl.Free;
    FormConnectionControl:=nil;
  end;

  if ProgramHalted then halt;
End;

Function TarihToStr(Tarih:TField):String;
 Var
  St :String;
  Tr : TDateTime;
  Y,m,d : Word;
  yy,mm,dd : String;
Begin
  Result:='Null';

  if Trim(Tarih.AsString)='' then Exit;

  Try
    St:='';
    Tr:=Tarih.AsDateTime;
    DecodeDate(Tr,y,m,d);
    yy:=IntToStr(y);
    mm:=IntToStr(m);
    if Length(mm)=1 then mm:='0'+mm;
    dd:=IntToStr(d);
    if Length(dd)=1 then dd:='0'+dd;
    Result:=yy+'-'+mm+'-'+dd;
  except
  end;
End;

Function SaatToStr(Saat:TField):String;
 Var
  St :String;
  Sa, Da ,Sn, Sl : Word;
  _Sa,_Da,_Sn : String;
Begin
  Result:='Null';

  if Trim(Saat.AsString)='' then Exit;

  Try
    St:='';
    DecodeTime(Saat.AsDateTime,Sa,Da,Sn,Sl);
    _Sa:=IntToStr(Sa);
    _Da:=IntToStr(Da);
    _Sn:=IntToStr(Sn);
    if Length(_Sa)=1 then _Sa:='0'+_Sa;
    if Length(_Da)=1 then _Da:='0'+_Da;
    if Length(_Sn)=1 then _Sn:='0'+_Sn;
    Result:=_Sa+':'+_Da+':'+_Sn;
  except
  end;
End;

Function VeriOku(Field : TField):String;
 Var
  Format : TFormatSettings;
  Tarihi : String;
  Saat : String;
Begin
  If (Field.DataType=ftFloat)
    or (Field.DataType=ftBCD)
    or (Field.DataType=ftFMTBcd) Then
  Begin
    Format.DecimalSeparator:='.';
    Result:=FloatToStrF(Field.AsFloat,ffFixed, 20,2,Format);
    If Field.AsString='' Then Result:='0';
    Exit;
  End;

  If (Field.DataType=ftInteger)
    or (Field.DataType=ftWord)
    or (Field.DataType=ftBytes)
    or (Field.DataType=ftVarBytes)
    or (Field.DataType=ftSmallint) Then
  Begin
    Result:=IntToStr(Field.AsInteger);
    If Field.AsString='' Then Result:='0';
    Exit;
  end;

  If (Field.DataType=ftDate)
     or (Field.DataType=ftDateTime)
     or (Field.DataType=ftTimeStamp) Then
  Begin
    Tarihi:=TarihToStr(Field);
    if Tarihi<>'Null' then Tarihi:=Chr(39)+Tarihi+Chr(39);;
    Result:=Tarihi;
    Exit;
  End;

  If (Field.DataType=ftTime) Then
  Begin
    Saat:=SaatToStr(Field);
    if Saat<>'Null' then Saat:=Chr(39)+Saat+Chr(39);;
    Result:=Saat;
    Exit;
  End;

  Result:=Chr(39)+VeriArindir(Field.AsString)+Chr(39);
End;

Function VeriyiOku(Field : TField):String;
Begin
  Result:='none';

  If Field.NewValue=Field.OldValue Then
  Begin
    Result:=VeriOku(Field);
  end;
end;

Function VeriArindir(Veri : String):String;
 Var
  Sayac : Integer;
  St : String;
Begin
  St:='';
  for Sayac := 1 to Length(Veri) do
  Begin
    if Copy(Veri,Sayac,1)=Chr(39) then St:=St+' ' else
    if Copy(Veri,Sayac,1)='"' then St:=St+' ' else
    St:=St+Copy(Veri,Sayac,1);
  end;

  Result:=Trim(St);
end;



end.
