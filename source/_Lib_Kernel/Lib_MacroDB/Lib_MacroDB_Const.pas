unit Lib_MacroDB_Const;

interface


Uses
  SimpleDS,
  SqlExpr,
  DBClient;

Var
  {------------------------------------------------------------}
  ActiveSchema       : String = '';
  ActiveServer       : String = '';
  ActiveUser         : String = '';
  ActivePassword     : String = '';
  {------------------------------------------------------------}
  Connection         : TSQLConnection;
  SQLCommand         : TSQLDataSet;
  DataSetBuffer      : TSimpleDataSet;
  DataSetBufferTimer : TSimpleDataSet;
  {------------------------------------------------------------}
  DataSetDelta       : TClientDataSet;
  DataSetFind        : TClientDataSet;
  {------------------------------------------------------------}


implementation

end.
