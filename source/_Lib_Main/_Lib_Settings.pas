unit _Lib_Settings;

interface

Uses
  SYSUtils,
  IniFiles,
  Dialogs,
  _Lib_Const;

  Procedure GetActiveHasta(ActivePath : String);

implementation

Procedure GetActiveHasta(ActivePath : String);
 Var
  IniFile:TInifile;
Begin
  IniFile:=TIniFile.Create(ActivePath+'\Hasta.ini');
  Try
    AktifHastaID :=IniFile.ReadString('AKTIF_HASTA','Hasta','none');
  finally
    IniFile.Free;
  end;
End;


end.
