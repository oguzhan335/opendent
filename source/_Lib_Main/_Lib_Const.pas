unit _Lib_Const;

interface
  Uses
   Graphics,
   Controls;

  Var
    AppHandle             : LongWord;
    Macro_Xml             : String = '3X'; {[3 : Packet X : Lis = T]}
    {------------------------------------------------------------}
    ServerIP              : String;
    ImagePath             : String;
    ReportPath            : String;
    ActivePath            : String;
    ActiveMoney           : String;
    BusinessID            : String;
    UserID                : String;
    UserName              : String;
    UserType              : String;
    UserPersonnelName     : String;
    UserPersonnelID       : String;

    SubelerVar            : Boolean;
    AktifSube_ID          : String;
    AktifSube_Adi         : String;

    AktifHastaID          : String = 'none';
    RandevuAktifHastaID   : String = 'none';
    AktifHastaAdi         : String;
    AktifHastaSoyadi      : String;
    SecilenHastaID        : String;
    SecilenHastaAdi       : String;
    ActiveLanguage        : String = 'Tr';
    UserMod               : String;
    DemoBitisTarihi      : TDate;
    Musteri_Kodu          : String;
    {------------------------------------------------------------}
    UserTable_UserID_Field : String = 'ROWNO';
    UserTable_UserName_Field : String = 'KULLANICIADI';
    UserTable_UserType_Field : String = 'HESAPTURU';
    UserTable_UserLock_Field : String = 'KILITLIMI';
    UserTabl_Password_Field : String = 'SIFRE';
    UserTable_UserTimeOutCheck_Field : String = 'KULLANIMSURESIDOLSUN';
    UserTable_UserTiemOutDate_Field : String = 'KULLANIMSURESI';
    UserTable_Name : String = 'KULLANICI';
    UserAccountTable_Name : String = 'KULLANICIYETKILERI';
    UserAccountTable_UserID_Field : String = 'KULLANICIID';
    UserAccountTable_Code_Field : String = 'YETKIKODU';
    BusinessTable_Name : String = 'KARTKLINIK';
    BusinessTable_BusinessID : String = 'ROWNO';
    {------------------------------------------------------------}
    KayitModu   : String;
    FormKapanisModu : String;

    ProductCode : String = 'MD8X';
    PacketName : String;
    UserInput : Boolean=False;

    {--------------------------------------------------------}
    Renkler : Array[0..14] of TColor = (ClWhite,$00C75B58,$00EEC199,$005EA736,$00FF4AAE,$000984FF,$0048FF48,$005956D6,
                  $00FF6AFF,$00787878,$00CDCDCD,$0031807D,$00488DFF,$001AFFFF,$001A1AFF);
    {--------------------------------------------------------}


  Const
    ProductName : String = 'MacroDental';
    ProductTitle : String = 'MacroDental 3D';
    ProductType : String = 'Dental Software';
    ProductLongVersion : String = 'PLUS+ [8.2.1.82]';
    ProductShortVersion : String = 'PLUS+ ';
    UreticiAdi : String = 'MD Yazýlým Hizmetleri Arge Merkezi';
    UreticiWeb : String = 'www.MacroDental.com.tr';

implementation

end.
