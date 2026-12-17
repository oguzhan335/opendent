unit Main;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, Grids, DBGrids, DBClient, StdCtrls, DBCtrls, MemDS, VirtualTable;

type
  TForm1 = class(TForm)
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    Button1: TButton;
    DBMemo2: TDBMemo;
    D: TClientDataSet;
    C: TClientDataSet;
    C_NAME: TStringField;
    C_SQL: TStringField;
    C_TYPE: TStringField;
    C_EXP: TStringField;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.Button1Click(Sender: TObject);
 Var
  Sayac : Integer;
begin
  C.Open;
  C.EmptyDataSet;

  D.First;
  Repeat
    C.Append;
    C.FieldByName('_TYPE').AsString:=D.FieldByName('_TYPE').AsString;
    C.FieldByName('_NAME').AsString:=D.FieldByName('_NAME').AsString;
    C.FieldByName('_SQL').AsString:=D.FieldByName('_SQL').AsString;
    C.FieldByName('_EXP').AsString:=D.FieldByName('_EXP').AsString;
    C.Post;
    D.Next;
  until D.Eof;


  C.SaveToFile('Schema.xml');

  FormShow(sender);
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  C.CreateDataSet;
end;

procedure TForm1.FormShow(Sender: TObject);
begin
  D.Close;
  D.FileName:='Schema.xml';
  D.Open;
  D.IndexFieldNames:='_NAME';
  ShowMessage(IntToStr(D.RecordCount));
end;

end.
