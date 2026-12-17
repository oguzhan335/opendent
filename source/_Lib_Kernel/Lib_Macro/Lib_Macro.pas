unit Lib_Macro;

interface

uses
  Windows,
  SysUtils,
  Classes,
  Forms,
  Dialogs,
  IniFiles;

{-------------------------------------------------------------------------------------------------------------------}
Procedure GetMacroID(Var MacroID:String; ProductCode:String);
{-------------------------------------------------------------------------------------------------------------------}
Function MacroMessage(MessageType:Integer; MessageText:String):Boolean;
Function MacroShowHelp(FileName:String): Boolean;
Function MacroSoundPlay(FileName:String):Boolean;
{-------------------------------------------------------------------------------------------------------------------}
function GetModifiedDate(FileName: string): TDateTime;
{-------------------------------------------------------------------------------------------------------------------}

  Var
   Message_Account : Integer = 4;
   Message_Attention : Integer = 3;
   Message_Question : Integer = 2;
   Message_Okey : Integer = 1;

implementation

 Uses Lib_Macro_Const, Lib_Macro_Message, Lib_Macro_Help_Consol, _Lib_Const;

function GetModifiedDate(FileName: string): TDateTime;
var
  SearchRec: TSearchRec;
  ModifiedTime: TFileTime;
  SystemTime: TSystemTime;
begin
  Result := 0;
  If FindFirst(FileName, faAnyFile, SearchRec) = 0 then
  begin
    ModifiedTime := SearchRec.FindData.ftLastWriteTime;
    FileTimeToLocalFileTime(ModifiedTime, ModifiedTime);
    FileTimeToSystemTime(ModifiedTime, SystemTime);
    Result := SystemTimeToDateTime(SystemTime);
  end;
  FindClose(SearchRec);
end;


Function StringAyikla(St:String):String;
Begin
  if (St='q') or
     (St='w') or
     (St='e') or
     (St='r') or
     (St='t') or
     (St='y') or
     (St='u') or
     (St='i') or
     (St='o') or
     (St='p') or
     (St='a') or
     (St='s') or
     (St='d') or
     (St='f') or
     (St='g') or
     (St='h') or
     (St='j') or
     (St='k') or
     (St='l') or
     (St='z') or
     (St='x') or
     (St='c') or
     (St='v') or
     (St='b') or
     (St='n') or
     (St='m') or

     (St='Q') or
     (St='W') or
     (St='E') or
     (St='R') or
     (St='T') or
     (St='Y') or
     (St='U') or
     (St='I') or
     (St='O') or
     (St='P') or
     (St='A') or
     (St='S') or
     (St='D') or
     (St='F') or
     (St='G') or
     (St='H') or
     (St='J') or
     (St='K') or
     (St='L') or
     (St='Z') or
     (St='X') or
     (St='C') or
     (St='V') or
     (St='B') or
     (St='N') or
     (St='M') or

     (St='0') or
     (St='1') or
     (St='2') or
     (St='3') or
     (St='4') or
     (St='5') or
     (St='6') or
     (St='7') or
     (St='8') or
     (St='9') Then
     Begin
       Result:=St;
     end Else Result:='3';

End;

Procedure GetMacroID(Var MacroID:String; ProductCode:String);
 Var
  Sayac : Integer;
  Uzunluk : Integer;
  Kalan : Integer;
  St,Stt : String;
  GetSt : String;
  Cari_ID : String;
  Hasta_ID : String;
  a,b,c,d : Longword;

Begin

  SendStringBuffer:='none';


  MacroID:=Trim(SendStringBuffer);

end;

Function MacroMessage(MessageType:Integer; MessageText:String):Boolean;
  Var
   TranslateLabel : String;
   Sayac : Integer;
Begin

  FormLibMacroMessage:=TFormLibMacroMessage.Create(Application);
  Try
    FormLibMacroMessage.MesajTuru:=MessageType;

    FormLibMacroMessage.Mesaj.Caption:='';

    if Length(MessageText)>0 then
    Begin
      for Sayac:=1 to Length(MessageText) do
        Begin
          if MessageText[Sayac]='#' then FormLibMacroMessage.Mesaj.Caption:=FormLibMacroMessage.Mesaj.Caption+Chr(13)
          else FormLibMacroMessage.Mesaj.Caption:=FormLibMacroMessage.Mesaj.Caption+MessageText[Sayac];
        end;
    end;

    FormLibMacroMessage.ShowModal;
    Result:=FormLibMacroMessage.MesajCevabi;
  finally
    FreeAndNil(FormLibMacroMessage);
  end;

End;

Function MacroShowHelp(FileName : String): Boolean;
 Var
  TranslateLabel : String;
Begin

  FormLibMacroHelpConsol:=TFormLibMacroHelpConsol.Create(Application);
  Try
    Try
      FormLibMacroHelpConsol.TextBox.Items.LoadFromFile(FileName);
      FormLibMacroHelpConsol.ShowModal;
    Except
      MacroMessage(3,'Yard�m Dosyas� Bulunamad�');
    end;
    Result:=True;
  finally
    FreeAndNil(FormLibMacroHelpConsol);
  end;

End;

Function MacroSoundPlay(FileName :String):Boolean;
Begin
  Result:=True;
End;

end.
