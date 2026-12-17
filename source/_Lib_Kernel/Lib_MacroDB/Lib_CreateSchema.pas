unit Lib_CreateSchema;

interface

  Function CreateSchema(ActiveDataBase : String) : Boolean; Exports CreateSchema;

implementation

 Uses
   SysUtils,
   DB,
   DBClient,
   _Lib_Const,
   Lib_MacroDB,
   Lib_Macro;

Function CreateSchema(ActiveDataBase : String) : Boolean;
Var
  _DataSet : TClientDataSet;
Begin

  _DataSet := TClientDataSet.Create(nil);

  Try
    Result:=True;
    _DataSet.FileName:=ActivePath+'\Schema.Xml';
    _DataSet.Open;
    _DataSet.First;

    Repeat
      Try
        If not SendSQL_NoError_NoLog(_DataSet.FieldByName('_SQL').AsString) Then Result:=False;
      Except
        on E : Exception do
        Begin
          Result:=False;
          //Lib_Macro.MacroMessage(Message_Attention,'Tablolar oluþturulurken eksik oluþturuldu !#'+E.Message);
        end;
      End;
      _DataSet.Next;
    until _DataSet.Eof;

  finally
    _DataSet.Free;
    _DataSet:=nil;
  end;
end;


end.
