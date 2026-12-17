unit DataSets;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBClient, StdCtrls, ExtCtrls, Oimage, xmldom, XMLIntf, msxmldom,
  XMLDoc, UniProvider, SQLServerUniProvider, DBAccess, Uni, MemDS;

type
  TFormData = class(TForm)
    DataSetKullanici: TClientDataSet;
    DatasetKullaniciYetkileri: TClientDataSet;
    Label1: TLabel;
    DataSetIsyeri: TClientDataSet;
    DataSetKur: TClientDataSet;
    DataSourceKur: TDataSource;
    ImageLogo: TOimage;
    _XML: TXMLDocument;
    _Q: TUniQuery;
    Connection: TUniConnection;
    SQLServerUniProvider1: TSQLServerUniProvider;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormData: TFormData;

implementation

{$R *.dfm}

end.
