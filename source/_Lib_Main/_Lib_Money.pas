unit _Lib_Money;

interface

 Uses
  SysUtils,
  Forms,
  Dialogs,
  DBClient;

FuncTion ParaCevir(DataSetKur : TClientDataSet; Birim : String ;Para : Double):Double;
Function SayiYaziKurus(Rakam: Extended; ParaBirimi: String; KurusBirimi: String;Ondalik:Integer): string;

implementation

FuncTion ParaCevir(DataSetKur : TClientDataSet; Birim : String ;Para : Double):Double;
Begin
 Try
  Result:=DataSetKur.FieldByName(BIRIM).AsFloat*Para;
   if DataSetKur.FieldByName('AKTIFPARABIRIMI').AsString=Birim then Result:=Para;
 Except
  Result:=0;
 end;
end;

Function SayiYaziKurus(Rakam: Extended; ParaBirimi: String; KurusBirimi: String;Ondalik:Integer): string;
var 
        Asil, Kurus: Extended; 
        Say, Onda: Integer; 
Function SayiYazi(Sayi: Extended): String; 
Const 
Yuzler: Array[1..3,0..9] of String=( 
        ('','Yüz','ÝkiYüz','ÜçYüz','DörtYüz','BeþYüz','AltýYüz','YediYüz','SekizYüz','DokuzYüz'), 
        ('','On','Yirmi','Otuz','Kýrk','Elli','Altmýþ','Yetmiþ','Seksen','Doksan'), 
        ('','Bir','Ýki','Üç','Dört','Beþ','Altý','Yedi','Sekiz','Dokuz')); 
Binler: Array[1..8] of String= 
        ('KatTrilyar','Trilyar','KatTrilyon','Trilyon','Milyar','Milyon','Bin',''); 
Var 
        FloR: TFloatRec; 
        FloV: TFloatValue; 
        i, y, z: Integer; 
        Parca : String; 
        ASt: String[24]; 
        EkSt: String[26]; 
        AraSonuc, Sonuc: String; 
        n, hane: Integer; 
Begin 
        Sonuc:=''; 
        FloV:= fvExtended; 
        FloatToDecimal(FloR,Sayi,FloV,18,0); 
        ASt:=FloR.Digits; 
        n:=length(ASt); 
        if FloR.Exponent<>Length(ASt) then 
        begin 
        EkSt:=''; 
        FillChar(EkSt,FloR.Exponent-n+1,'0'); 
        EkSt[0]:=Chr(FloR.Exponent-n); 
        ASt:=ASt+EkSt; 
        end; 
        n:=Length(ASt); 
        if n<24 then 
        begin 
        EkSt:=''; 
        FillChar(EkSt,24-n+1,'0'); 
        EkSt[0]:=Chr(24-n); 
        ASt:=EkSt+ASt; 
        end; 
        n:=Length(ASt); 
        i:=1; 
        hane:=1; 
        while i<n do 
        begin 
        Parca:=Copy(ASt,i,3); 
        AraSonuc:=''; 
        for y:=1 to 3 do 
        begin 
        z:=StrToInt(Copy(Parca,y,1)); 
        AraSonuc:=AraSonuc+Yuzler[y,z]; 
        end; 
        if AraSonuc<>'' then AraSonuc:=AraSonuc+Binler[hane]; 
        if AraSonuc='BirBin' then AraSonuc:='Bin'; 
        i:=i+3; 
        Inc(hane); 
        Sonuc:=Sonuc+AraSonuc; 
        end; 
        SayiYazi:=Sonuc; 
end; 
begin 
        if Ondalik > 0 then
        begin 
        Onda := 1; 
        for say := 1 to Ondalik do 
        begin 
        Onda := 10*Onda; 
        end; 
        end; 
        Asil:= int(Rakam); 
        Kurus:= frac(Rakam)*onda; 
        if Asil > 0 then 
        begin 
        if Kurus = 0 then 
        begin 
        Result := SayiYazi(asil)+' '+Parabirimi; 
        end else 
        begin 
        Result := SayiYazi(asil)+' '+Parabirimi+' '+SayiYazi(Kurus)+' '+KurusBirimi;
        end; 
        end else 
        begin 
        if Asil = 0 then 
        begin
        Result := 'Sýfýr '+ParaBirimi;
        end;
        if kurus > 0 then
        begin
        Result := SayiYazi(Kurus)+' '+Kurusbirimi;
        end else
        begin
        if Kurus < 0 then
        begin
        Result := 'Eksi '+SayiYazi(Kurus)+ ' '+Kurusbirimi;
        end;
        end;
        if Asil < 0 then
        begin
        if Kurus = 0 then
        begin
        Result := 'Eksi '+SayiYazi(asil)+' '+Parabirimi;
        end else
        begin
        Result := 'Eksi '+SayiYazi(asil)+' '+Parabirimi+' '+SayiYazi(Kurus)+' '+KurusBirimi;
        end;
        end;
        end; 
end;


end.
