// ************************************************************************ //
// The types declared in this file were generated from data read from the
// WSDL File described below:
// WSDL     : http://www.macrodental.com/macro/macrodental.asmx?wsdl
//  >Import : http://www.macrodental.com/macro/macrodental.asmx?wsdl:0
// Encoding : utf-8
// Version  : 1.0
// (10.02.2013 15:10:43 - - $Rev: 10138 $)
// ************************************************************************ //

unit macroxml;

interface

uses InvokeRegistry, SOAPHTTPClient, Types, XSBuiltIns;

const
  IS_OPTN = $0001;
  IS_REF  = $0080;


type

  // ************************************************************************ //
  // The following types, referred to in the WSDL document are not being represented
  // in this file. They are either aliases[@] of other types represented or were referred
  // to but never[!] declared in the document. The types from the latter category
  // typically map to predefined/known XML or Borland types; however, they could also 
  // indicate incorrect WSDL documents that failed to declare or import a schema type.
  // ************************************************************************ //
  // !:string          - "http://www.w3.org/2001/XMLSchema"[Gbl]

  Cevap                = class;                 { "http://tempuri.org/"[GblCplx] }



  // ************************************************************************ //
  // XML       : Cevap, global, <complexType>
  // Namespace : http://tempuri.org/
  // ************************************************************************ //
  Cevap = class(TRemotable)
  private
    Fa: WideString;
    Fa_Specified: boolean;
    Fb: WideString;
    Fb_Specified: boolean;
    Fc: WideString;
    Fc_Specified: boolean;
    Fd: WideString;
    Fd_Specified: boolean;
    procedure Seta(Index: Integer; const AWideString: WideString);
    function  a_Specified(Index: Integer): boolean;
    procedure Setb(Index: Integer; const AWideString: WideString);
    function  b_Specified(Index: Integer): boolean;
    procedure Setc(Index: Integer; const AWideString: WideString);
    function  c_Specified(Index: Integer): boolean;
    procedure Setd(Index: Integer; const AWideString: WideString);
    function  d_Specified(Index: Integer): boolean;
  published
    property a: WideString  Index (IS_OPTN) read Fa write Seta stored a_Specified;
    property b: WideString  Index (IS_OPTN) read Fb write Setb stored b_Specified;
    property c: WideString  Index (IS_OPTN) read Fc write Setc stored c_Specified;
    property d: WideString  Index (IS_OPTN) read Fd write Setd stored d_Specified;
  end;


  // ************************************************************************ //
  // Namespace : http://tempuri.org/
  // soapAction: http://tempuri.org/GetSha5
  // transport : http://schemas.xmlsoap.org/soap/http
  // style     : document
  // binding   : MacrodentalSoap
  // service   : Macrodental
  // port      : MacrodentalSoap
  // URL       : http://www.macrodental.com/macro/macrodental.asmx
  // ************************************************************************ //
  MacrodentalSoap = interface(IInvokable)
  ['{734BD548-9830-0F61-4F08-8094B57225A1}']
    function  GetSha5(const kullanici: WideString; const sifre: WideString): Cevap; stdcall;
  end;

function GetMacrodentalSoap(UseWSDL: Boolean=System.False; Addr: string=''; HTTPRIO: THTTPRIO = nil): MacrodentalSoap;


implementation
  uses SysUtils;

function GetMacrodentalSoap(UseWSDL: Boolean; Addr: string; HTTPRIO: THTTPRIO): MacrodentalSoap;
const
  defWSDL = 'http://www.macrodental.com/macro/macrodental.asmx?wsdl';
  defURL  = 'http://www.macrodental.com/macro/macrodental.asmx';
  defSvc  = 'Macrodental';
  defPrt  = 'MacrodentalSoap';
var
  RIO: THTTPRIO;
begin
  Result := nil;
  if (Addr = '') then
  begin
    if UseWSDL then
      Addr := defWSDL
    else
      Addr := defURL;
  end;
  if HTTPRIO = nil then
    RIO := THTTPRIO.Create(nil)
  else
    RIO := HTTPRIO;
  try
    Result := (RIO as MacrodentalSoap);
    if UseWSDL then
    begin
      RIO.WSDLLocation := Addr;
      RIO.Service := defSvc;
      RIO.Port := defPrt;
    end else
      RIO.URL := Addr;
  finally
    if (Result = nil) and (HTTPRIO = nil) then
      RIO.Free;
  end;
end;


procedure Cevap.Seta(Index: Integer; const AWideString: WideString);
begin
  Fa := AWideString;
  Fa_Specified := True;
end;

function Cevap.a_Specified(Index: Integer): boolean;
begin
  Result := Fa_Specified;
end;

procedure Cevap.Setb(Index: Integer; const AWideString: WideString);
begin
  Fb := AWideString;
  Fb_Specified := True;
end;

function Cevap.b_Specified(Index: Integer): boolean;
begin
  Result := Fb_Specified;
end;

procedure Cevap.Setc(Index: Integer; const AWideString: WideString);
begin
  Fc := AWideString;
  Fc_Specified := True;
end;

function Cevap.c_Specified(Index: Integer): boolean;
begin
  Result := Fc_Specified;
end;

procedure Cevap.Setd(Index: Integer; const AWideString: WideString);
begin
  Fd := AWideString;
  Fd_Specified := True;
end;

function Cevap.d_Specified(Index: Integer): boolean;
begin
  Result := Fd_Specified;
end;

initialization
  InvRegistry.RegisterInterface(TypeInfo(MacrodentalSoap), 'http://tempuri.org/', 'utf-8');
  InvRegistry.RegisterDefaultSOAPAction(TypeInfo(MacrodentalSoap), 'http://tempuri.org/GetSha5');
  InvRegistry.RegisterInvokeOptions(TypeInfo(MacrodentalSoap), ioDocument);
  RemClassRegistry.RegisterXSClass(Cevap, 'http://tempuri.org/', 'Cevap');

end.