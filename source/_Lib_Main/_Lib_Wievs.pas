unit _Lib_Wievs;

interface

Uses
  SysUtils,
  Classes,
  SimpleDS,
  DB,
  DBClient,
  SqlExpr,
  DateUtils,
  Dialogs;


  Function _Wiev_Tedavi_Hesaplari(Var _DataSet : TClientDataSet; _Hasta_ID : String; _UnitlCariHsreketID : String):Boolean;


implementation

Uses Lib_MacroDB;


Function _Wiev_Tedavi_Hesaplari(Var _DataSet : TClientDataSet; _Hasta_ID : String; _UnitlCariHsreketID : String):Boolean;
 Var
  _ListeToplami : Double;
  _Temp_ListeToplami : Double;
  _KalanBakiye : Double;
  _OdemeToplami : Double;
  _Sayac : Integer;
  _DataSet_Calc : TClientDataSet;
  _DataSet_Calc_Islemler : TClientDataSet;
  DataSetTahsilat : TClientDataSet;
  _SQLFilter : String;
Begin
 Result:=False;
 Try
  Try _DataSet_Calc := TClientDataSet.Create(nil);Except End;
  Try _DataSet_Calc_Islemler := TClientDataSet.Create(nil); Except End;
  Try DataSetTahsilat := TClientDataSet.Create(nil); Except End;


  DataSetOpen(DataSetTahsilat,'Select * From CARIHAREKET Where'
                    +' KAYNAK_CARI_ID = '+Chr(39)+_Hasta_ID+Chr(39)+' AND'
                    +' KAYNAK_CARIGRUP = '+Chr(39)+'1'+Chr(39)
                    +' Order By VADETARIHI, ROWNO');


  _SQLFilter:='';
  if _Hasta_ID<>'' then
  Begin
    _SQLFilter:=_SQLFilter+' AND CARIHAREKET.KAYNAK_CARI_ID = '+Chr(39)+_Hasta_ID+Chr(39)
  end;

  DataSetOpen(_DataSet_Calc,'Select '
                           +'CARIHAREKET_TEDAVI_REFERANS.ILGILI_TEDAVI_ID as TEDAVI_ID,'
                           +'ILGILI_CARIHAREKET_ID as CARIHAREKET_ID,'
                           +'TEDAVI.TUTAR as TEDAVI_TUTARI,'
                           +'CARIHAREKET.ALACAK as TOPLAM_ODENEN,'
                           +'CARIHAREKET.ALACAK*0 as TOPLAM_LISTE'
                           +' From CARIHAREKET_TEDAVI_REFERANS, CARIHAREKET, TEDAVI'
                           +' Where CARIHAREKET.ROWNO = CARIHAREKET_TEDAVI_REFERANS.ILGILI_CARIHAREKET_ID'
                           +' And CARIHAREKET_TEDAVI_REFERANS.ILGILI_TEDAVI_ID = TEDAVI.ROWNO'
                           +' AND CARIHAREKET.KAYNAK_CARI_ID = '+Chr(39)+_Hasta_ID+Chr(39)
                           +' AND CARIHAREKET.KAYNAK_CARIGRUP = '+Chr(39)+'1'+Chr(39)
                           +' AND CARIHAREKET.DURUM = '+Chr(39)+'True'+Chr(39)
                           +' ORDER BY CARIHAREKET.VADETARIHI, CARIHAREKET.ROWNO, TEDAVI.TARIH, TEDAVI.ROWNO');

  DataSetOpen(_DataSet_Calc_Islemler,'SELECT TARIH, ROWNO as TEDAVI_ID, TUTAR as BIR_ONCEKI_KALAN_TUTAR, TUTAR as KALAN_TUTAR From TEDAVI'
                          +' Where HASTA_ID = '+Chr(39)+_Hasta_ID+Chr(39)
                          +' AND DPT = '+Chr(39)+'DT'+Chr(39)
                          +' Order By TARIH, ROWNO');


  If _DataSet_Calc_Islemler.RecordCount>0 Then
  Begin
    _DataSet_Calc_Islemler.First;
    Repeat
      _KalanBakiye:=_KalanBakiye+_DataSet_Calc_Islemler.FieldByName('KALAN_TUTAR').AsFloat;
      _DataSet_Calc_Islemler.Next;
    until _DataSet_Calc_Islemler.Eof;
  end;

  If DataSetTahsilat.RecordCount>0 Then
  Begin
    DataSetTahsilat.First;
    Repeat
        _ListeToplami:=0;
        _DataSet_Calc.Filter:='CARIHAREKET_ID ='+Chr(39)+DataSetTahsilat.FieldByName('ROWNO').AsString+Chr(39);
        _DataSet_Calc.Filtered:=True;

        If _DataSet_Calc.RecordCount>0 Then
        Begin
          _DataSet_Calc.First;
          Repeat
            _DataSet_Calc_Islemler.Filter:='TEDAVI_ID ='+Chr(39)+_DataSet_Calc.FieldByName('TEDAVI_ID').AsString+Chr(39);
            _DataSet_Calc_Islemler.Filtered:=True;
            if _DataSet_Calc_Islemler.RecordCount>0 then
            Begin
              _ListeToplami:=_ListeToplami+_DataSet_Calc_Islemler.FieldByName('KALAN_TUTAR').AsFloat;
            end;
            _DataSet_Calc.Next;
          until _DataSet_Calc.Eof;

          _OdemeToplami:=_DataSet_Calc.FieldByName('TOPLAM_ODENEN').AsFloat;
          _KalanBakiye:=_KalanBakiye-_OdemeToplami;
          _Temp_ListeToplami:=0;

          _DataSet_Calc.First;
          Repeat
            _DataSet_Calc.Edit;
            _DataSet_Calc.FieldByName('TOPLAM_LISTE').AsFloat:=_ListeToplami;
            _DataSet_Calc.Post;

            _DataSet_Calc_Islemler.Filter:='TEDAVI_ID ='+Chr(39)+_DataSet_Calc.FieldByName('TEDAVI_ID').AsString+Chr(39);
            _DataSet_Calc_Islemler.Filtered:=True;
            if _DataSet_Calc_Islemler.RecordCount>0 then
            Begin
              _DataSet_Calc_Islemler.Edit;
              Try
                _DataSet_Calc_Islemler.FieldByName('BIR_ONCEKI_KALAN_TUTAR').AsFloat:=_DataSet_Calc_Islemler.FieldByName('KALAN_TUTAR').AsFloat;
                _DataSet_Calc_Islemler.FieldByName('KALAN_TUTAR').AsFloat:=
                    _DataSet_Calc_Islemler.FieldByName('KALAN_TUTAR').AsFloat-
                    _DataSet_Calc_Islemler.FieldByName('KALAN_TUTAR').AsFloat*(_OdemeToplami/_ListeToplami);

                _Temp_ListeToplami:=_Temp_ListeToplami+_DataSet_Calc_Islemler.FieldByName('KALAN_TUTAR').AsFloat;
              Except
              end;
              _DataSet_Calc_Islemler.Post;
            end;
            _DataSet_Calc.Next;
          until _DataSet_Calc.Eof;
         end;

         If Trim(_UnitlCariHsreketID) <> '' Then
         Begin
           If (DataSetTahsilat.FieldByName('ROWNO').AsString = _UnitlCariHsreketID) Then DataSetTahsilat.Last;
         end;
      DataSetTahsilat.Next;
    until DataSetTahsilat.Eof;
  end;

  _DataSet_Calc.Filtered:=False;
  _DataSet_Calc_Islemler.Filtered:=False;

  _DataSet.Data:=_DataSet_Calc_Islemler.Data;
  Result:=True;
 Except
   Try _DataSet_Calc.Free; Except End;
   Try _DataSet_Calc_Islemler.Free; Except End;
   Try DataSetTahsilat := TClientDataSet.Create(nil); Except End;
 end;
end;


end.
