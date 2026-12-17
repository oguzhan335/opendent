unit _Lib_Modules;

interface

  Uses
    Forms,
    O_ComponentConst,
    OForms,
    SysUtils,
    Windows,
    IniFiles,
    DateUtils,
    OBitBtn,
    Dialogs;

  {-----------------------------------------------------------------------}
  Procedure ShowHastaTakip;
  Function ShowHastaKayit(Var Hasta_ID : String)  : Boolean;
  Function HastaDetay(Hasta_ID : String; Adi : String; Soyadi : String; Kimlik : String) : Boolean;

  Procedure CreateTedavi;
  Procedure ShowTedavi(_Mod : String);
  Procedure ShowLaboratuvar(AcilisModu : String);
  Procedure ShowPlanner(Defter:String; AcilisModu : String; Tarih : TDateTime; HastaID : String);
  Procedure ShowTelefonTakip;
  Procedure ShowMesaj;
  Procedure ShowSaglikNet;
  Procedure ShowSorgulama;
  Procedure ShowFormHakkinda;
  {-----------------------------------------------------------------------}
  Procedure ShowCariKartlar;
  Procedure ShowCariHareket;
  Procedure ShowKasa;
  Procedure ShowPortfoyBakiyeleri;
  Procedure ShowDemirbas;
  Procedure ShowStok;
  Procedure ShowDoktor_Prim_IslemOdemeBazli;
  Procedure ShowDoktor_Prim_DoktoraOdemeBazli;
  Procedure ShowDoktor_Prim_IslemBazli;
  Procedure Show_Tedavi_Sorgulamasi;
  Procedure Show_Plan_Sorgulamasi;
  Procedure ShowKurlar;
  Procedure ShowAnemnez;
  Procedure ShowGoruntuler;
  Procedure ShowHastaHesabi(Hasta_ID : String; _Adi : String; _Soyadi : String);
  {-----------------------------------------------------------------------}
  Procedure ShowAyarlar;
  Procedure ShowKullanici;
  Procedure ShowBackup(AcilisModu:String; AktifVeriTabani:String; _Mode : String);
  {-----------------------------------------------------------------------}

implementation

Uses
  _Lib_RightCode, _Lib_Const, Lib_Macro, Lib_MacroDB,
  Main,
  _Komut3D,
  Lib_HastaTakip_HastaTakibi,
  Lib_HastaTakip_HastaKarti,
  Lib_Labaratuvar_Laboratuvar,
  Lib_Tedavi_Main,
  Lib_Planner_RandevuDefteri,
  Lib_TelefonTakip_Arayanlar,
  Lib_Message_Mesaj,
  Lib_Sorgulama_Sorgulamalar,
  Lib_Cari_CariKartlar,
  MacroDentalHakkinda,
  Lib_Ayarlar_Ayarlar,
  Lib_Kullanici_Kullanici,
  Lib_Backup_Ydekleme,
  Lib_Sorgulama_Doktor_Pirim_Tedavi_Odemeleri,
  Lib_Sorgulama_Doktor_Pirim_Doktor_Odemeleri,
  Lib_Sorgulama_Doktor_Pirim_Tedavi,
  Lib_Sorgulama_Tedavi,
  Lib_Sorgulama_Plan,
  Lib_Muhasebe_Cari_Odemeler,
  Lib_Muhasebe_GelirGider,
  Lib_Muhasebe_PorfoyBakiyeleri,
  Lib_Muhasebe_Demirbaskartlari,
  Lib_Muhasebe_StokKartlari,
  Kurlar,
  Lib_SaglikNet_Main,
  Lib_HastaTakip_Anemnez,
  Lib_HastaTakip_HastaHesabi;


Procedure ShowHastaTakip;
Begin
  Lib_HastaTakip_FormHastaTakibi:=TLib_HastaTakip_FormHastaTakibi.Create(Application);
  Try
    Lib_HastaTakip_FormHastaTakibi.EditReferansii.Caption:='';
    Lib_HastaTakip_FormHastaTakibi.EditDoktoru.Caption:='';
    Lib_HastaTakip_FormHastaTakibi.EditDosyaNo.Caption:='';

    If Macro_Xml[2]='T' Then
    Begin
      if Macro_XML[1]='1' then
      Begin
        Lib_HastaTakip_FormHastaTakibi.ButtonEtiket.Enabled:=False;
      end;
    end;

    DataSetOpen(Lib_HastaTakip_FormHastaTakibi.DataSetKur,'Select * From KUR WHERE ROWNO = '+Chr(39)+'0'+Chr(39));
    DataSetOpen(Lib_HastaTakip_FormHastaTakibi.DataSetKlinik,'Select * From KARTKLINIK WHERE ROWNO = '+Chr(39)+'0'+Chr(39));

    DataSetOpen(Lib_HastaTakip_FormHastaTakibi.DataSetDosyaNoFormat,'Select * From HASTA_DOSYA_NO_FORMAT Where ROWNO = '+Chr(39)+'0'+Chr(39));
    Lib_HastaTakip_FormHastaTakibi._DosyaNoFormat:=Lib_HastaTakip_FormHastaTakibi.DataSetDosyaNoFormat.FieldByName('_FORMAT').AsString;


    Try Lib_HastaTakip_FormHastaTakibi.ImageLogo.Picture.LoadFromFile(ImagePath+'\Logo.Bmp');Except End;

    Lib_HastaTakip_FormHastaTakibi.Left:=FFormX;
    Lib_HastaTakip_FormHastaTakibi.Top:=FFormY;
    Lib_HastaTakip_FormHastaTakibi.Width:=FFormWidth;
    Lib_HastaTakip_FormHastaTakibi.Height:=FFormHeight;

    Lib_HastaTakip_FormHastaTakibi.ShowModal;
  finally
    Lib_HastaTakip_FormHastaTakibi.Free;
    Lib_HastaTakip_FormHastaTakibi:=nil;
  end;
end;

Function ShowHastaKayit(Var Hasta_ID : String) : Boolean;
Begin
   Result:=False;

   if not UserRight_Insert(UserID, YetkiKodHastaKartlari) then Exit;

   Try
     FreeAndNil(Lib_HastaTakip_FormHastaKarti);
     Lib_HastaTakip_FormHastaKarti:=TLib_HastaTakip_FormHastaKarti.Create(Application);

     KayitModu:='Yeni';
     Lib_HastaTakip_FormHastaKarti.LabelReferansi.Text:='';
     Lib_HastaTakip_FormHastaKarti.LabelDoktor.Text:='';

     Lib_HastaTakip_FormHastaKarti.ShowModal;
     If FormKapanisModu='Tamam' Then
     Begin
       Result:=True;
       Hasta_ID:=Lib_HastaTakip_FormHastaKarti.HastaID;
     end;
   finally
     FreeAndNil(Lib_HastaTakip_FormHastaKarti);
   end;
end;

Function HastaDetay(Hasta_ID : String; Adi : String; Soyadi : String; Kimlik : String) : Boolean;
Begin
   Try
     FreeAndNil(Lib_HastaTakip_FormHastaKarti);
     Application.CreateForm(TLib_HastaTakip_FormHastaKarti, Lib_HastaTakip_FormHastaKarti);

     Lib_HastaTakip_FormHastaKarti.HastaID:=Hasta_ID;
     Lib_HastaTakip_FormHastaKarti.GeciciAdi:=Adi;
     Lib_HastaTakip_FormHastaKarti.GeciciTc:=Kimlik;
     Lib_HastaTakip_FormHastaKarti.GeciciSoyAd:=Soyadi;
     KayitModu:='Duzelt';

     Lib_HastaTakip_FormHastaKarti.ShowModal;
     AktifHastaID := Lib_HastaTakip_FormHastaKarti.HastaID;
   finally
     FreeAndNil(Lib_HastaTakip_FormHastaKarti);
   end;
end;

Procedure CreateTedavi;
Begin
  Lib_Tedavi_Form_Main:=TLib_Tedavi_Form_Main.Create(Application);
  _Komut3D.ModelleriBellegeAl;
  _Komut3D.DisleriOlustur;
end;

Procedure ShowTedavi(_Mod : String);
Begin
  Lib_Tedavi_Form_Main.Left:=FFormX;
  Lib_Tedavi_Form_Main.Top:=FFormY;
  Lib_Tedavi_Form_Main.Width:=FFormWidth;
  Lib_Tedavi_Form_Main.Height:=FFormHeight;
  Lib_Tedavi_Form_Main._Mod:=_Mod;
  Lib_Tedavi_Form_Main.ShowModal;
end;


Procedure ShowLaboratuvar(AcilisModu : String);
Begin
  Lib_Labaratuvar_FormLaboratuvar:=TLib_Labaratuvar_FormLaboratuvar.Create(Application);
  Try
   if AcilisModu='1' then
   Begin
     Lib_Labaratuvar_FormLaboratuvar.AcilisModu:='1';
     Lib_Labaratuvar_FormLaboratuvar.ButtonAra.Visible:=False;
     Lib_Labaratuvar_FormLaboratuvar.ButtonTumListele.Visible:=False;
     Lib_Labaratuvar_FormLaboratuvar.ButtonAra.Visible:=False;
     Lib_Labaratuvar_FormLaboratuvar.ButtonTumListele.Visible:=False;
   end;
   
   if AcilisModu='2' then
   Begin
     Lib_Labaratuvar_FormLaboratuvar.AcilisModu:='2';
     Lib_Labaratuvar_FormLAboratuvar.ButtonYeni.Visible:=False;
     Lib_Labaratuvar_FormLAboratuvar.BoslukYeni.Visible:=False;
   end;

   Lib_Labaratuvar_FormLAboratuvar.Left:=FFormX;
   Lib_Labaratuvar_FormLAboratuvar.Top:=FFormY;
   Lib_Labaratuvar_FormLAboratuvar.Width:=FFormWidth;
   Lib_Labaratuvar_FormLAboratuvar.Height:=FFormHeight;

   Lib_Labaratuvar_FormLAboratuvar.ShowModal;
  Finally
   Lib_Labaratuvar_FormLaboratuvar.Free;
   Lib_Labaratuvar_FormLaboratuvar:=nil;
  end;

end;


Procedure ShowPlanner(Defter:String; AcilisModu : String; Tarih : TDateTime; HastaID : String);
Begin
  Lib_Planner_FormRandevuDefteri:=TLib_Planner_FormRandevuDefteri.Create(Application);
  Try
    If UpperCase(Defter)='RANDEVU' Then
    Begin
      YetkiKoduPlanner := '2000';
      Lib_Planner_FormRandevuDefteri.AktifMod:='RANDEVU';
    end;
    If UpperCase(Defter)='AJANDA' Then
    Begin
      YetkiKoduPlanner := '2100';
      Lib_Planner_FormRandevuDefteri.AktifMod:='AJANDA';
    end;

    If UpperCase(AcilisModu)='PERSONEL' Then UserMod:='PERSONEL';
    If UpperCase(AcilisModu)='FULL' Then UserMod:='FULL';


    Lib_Planner_FormRandevuDefteri.Left:=0;
    Lib_Planner_FormRandevuDefteri.Top:=0;
    Lib_Planner_FormRandevuDefteri.Width:=0;
    Lib_Planner_FormRandevuDefteri.Height:=0;
    Lib_Planner_FormRandevuDefteri.Calendar.Date:=Tarih;
    Lib_Planner_FormRandevuDefteri.Sube_ID:=AktifSube_ID;
    Lib_Planner_FormRandevuDefteri.EditSube.Text:=AktifSube_Adi;

    if not Lib_MacroDB.UserRight_NoMessage(UserID,YetkiKodPlannerTumGunler) then Lib_Planner_FormRandevuDefteri.Calendar.Visible:=False;

    RandevuAktifHastaID:=HastaID;
    Lib_Planner_FormRandevuDefteri.ShowModal;
  Finally
    Lib_Planner_FormRandevuDefteri.Free;
    Lib_Planner_FormRandevuDefteri:=nil;
  end;
end;


Procedure ShowTelefonTakip;
Begin
  Lib_TelefonTakip_FormTelArayanlar:=TLib_TelefonTakip_FormTelArayanlar.Create(Application);
  Try
    Lib_TelefonTakip_FormTelArayanlar.Left:=FFormX;
    Lib_TelefonTakip_FormTelArayanlar.Top:=FFormY;
    Lib_TelefonTakip_FormTelArayanlar.Width:=FFormWidth;
    Lib_TelefonTakip_FormTelArayanlar.Height:=FFormHeight;
    Lib_TelefonTakip_FormTelArayanlar.ShowModal;
  Finally
    Lib_TelefonTakip_FormTelArayanlar.Free;
    Lib_TelefonTakip_FormTelArayanlar:=nil;
  end;
End;


Procedure ShowMesaj;
Begin
  Lib_Message_FormMesaj:=TLib_Message_FormMesaj.Create(Application);
  Try
    DataSetOpen(Lib_Message_FormMesaj.DataSetKlinik,'Select * From KARTKLINIK WHERE ROWNO = '+Chr(39)+'0'+Chr(39));
    DataSetOpen(Lib_Message_FormMesaj.DataSetEmailService,'Select * From EMAILSERVIS WHERE ROWNO = '+Chr(39)+'1'+Chr(39));
    DataSetOpen(Lib_Message_FormMesaj.DataSetSMSService,'Select * From SMSEXPLORER WHERE ROWNO = '+Chr(39)+'1'+Chr(39));
    Try Lib_Message_FormMesaj.ImageLogo.Picture.LoadFromFile(ImagePath+'\Logo.Bmp');Except End;

    Lib_Message_FormMesaj.Left:=FFormX;
    Lib_Message_FormMesaj.Top:=FFormY;
    Lib_Message_FormMesaj.Width:=FFormWidth;
    Lib_Message_FormMesaj.Height:=FFormHeight;

    Lib_Message_FormMesaj.ShowModal;
  finally
    Lib_Message_FormMesaj.Free;
    Lib_Message_FormMesaj:=nil;
  end;

End;

Procedure ShowSaglikNet;
Begin
  Lib_SaglikNet_Form_Main:=TLib_SaglikNet_Form_Main.Create(Application);
  Try
    Lib_SaglikNet_Form_Main.Left:=FFormX;
    Lib_SaglikNet_Form_Main.Top:=FFormY;
    Lib_SaglikNet_Form_Main.Width:=FFormWidth;
    Lib_SaglikNet_Form_Main.Height:=FFormHeight;
    Lib_SaglikNet_Form_Main.ShowModal;
  finally
    Lib_SaglikNet_Form_Main.Free;
    Lib_SaglikNet_Form_Main:=nil;
  end;

End;

Procedure ShowSorgulama;
Begin
  Lib_Sorgulama_FormSorgulamalar:=TLib_Sorgulama_FormSorgulamalar.Create(Application);
  Try
   Lib_Sorgulama_FormSorgulamalar.Left:=FFormX;
   Lib_Sorgulama_FormSorgulamalar.Top:=FFormY;
   Lib_Sorgulama_FormSorgulamalar.Width:=FFormWidth;
   Lib_Sorgulama_FormSorgulamalar.Height:=FFormHeight;
   Lib_Sorgulama_FormSorgulamalar.ShowModal;
  Finally
   Lib_Sorgulama_FormSorgulamalar.free;
   Lib_Sorgulama_FormSorgulamalar:=nil;
  end;
End;

Procedure ShowFormHakkinda;
 Var
  IniFile : TIniFile;
  Urun : String;
  Versionu : String;
  Packet : String;
  UreticiWeb : String;
Begin
  IniFile:=TIniFile.Create(ActivePath +'\Settings.ini');
  Try
    Application.Handle:=IniFile.ReadInteger('MACRO_CONST','Handle',0);
    Urun:=IniFile.ReadString('MACRO_CONST','Product','none');
    Versionu:=IniFile.ReadString('MACRO_CONST','Version','none');
    Packet:=IniFile.ReadString('MACRO_CONST','Packet','none');
    UreticiWeb:=IniFile.ReadString('MACRO_CONST','Web','none');
  finally
    IniFile.Free;
  end;

  FormMacroDentalHakkinda:=TFormMacroDentalHakkinda.Create(Application);
  Try
    FormMacroDentalHakkinda.MainVersion:=Versionu;
    FormMacroDentalHakkinda.Surum:=Versionu;
    FormMacroDentalHakkinda.Paket:=Packet;
    FormMacroDentalHakkinda.ActiveDirectory:=ActivePath;
    FormMacroDentalHakkinda.ShowModal;
  Finally
    FormMacroDentalHakkinda.Free;
    FormMacroDentalHakkinda:=nil;
  End;

end;



Procedure ShowCariKartlar;
Begin
   Lib_Cari_FormCariKartlar:=TLib_Cari_FormCariKartlar.Create(Application);
   Try
     Lib_Cari_FormCariKartlar.FormHandle:=AppHandle;
     Lib_Cari_FormCariKartlar.ResimYolu:=ImagePath;
     Lib_Cari_FormCariKartlar.RaporYolu:=ReportPath;
     Lib_Cari_FormCariKartlar.AktifDirectory:=ActivePAth;
     Lib_Cari_FormCariKartlar.KullaniciHesapTuru:=UserType;
     Lib_Cari_FormCariKartlar.AktifKullanici_ID:=UserID;
     Lib_Cari_FormCariKartlar.KullaniciHesapCari_ID:=UserPersonnelID;
     Lib_Cari_FormCariKartlar.AktifKullanici:=UserName;
     Lib_Cari_FormCariKartlar.IsYeri_ID:='0';

     DataSetOpen(Lib_Cari_FormCariKartlar.DataSetKur,'Select * From KUR WHERE ROWNO = '+Chr(39)+'0'+Chr(39));

     Lib_Cari_FormCariKartlar.YetkiKodu:='3000';
     Lib_Cari_FormCariKartlar.YetkiDoktorKod := '3001';
     Lib_Cari_FormCariKartlar.YetkiPersonelKodu := '3002';
     Lib_Cari_FormCariKartlar.YetkiMedikalKod := '3003';
     Lib_Cari_FormCariKartlar.YetkiLaboratuvarKod := '3004';
     Lib_Cari_FormCariKartlar.YetkiGenelKod := '3005';
     Lib_Cari_FormCariKartlar.YetkiOzelKurumKodu := '3006';

     Lib_Cari_FormCariKartlar.YetkiKasaKodu := '3007';
     Lib_Cari_FormCariKartlar.YetkiBankaKod := '3008';
     Lib_Cari_FormCariKartlar.YetkiPOSKod := '3009';
     Lib_Cari_FormCariKartlar.YetkiCekPortfoyKod := '3010';
     Lib_Cari_FormCariKartlar.YetkiSenetPortfoyKod := '3011';

     Lib_Cari_FormCariKartlar.YetkiDepoKod := '3012';

     If Lib_MacroDB.UserRight_NoMessage(UserID, Lib_Cari_FormCariKartlar.YetkiDoktorKod) Then Lib_Cari_FormCariKartlar.PanelDoktor.Visible:=True;
     If Lib_MacroDB.UserRight_NoMessage(UserID, Lib_Cari_FormCariKartlar.YetkiPersonelKodu ) Then Lib_Cari_FormCariKartlar.PanelPersonel.Visible:=True;
     If Lib_MacroDB.UserRight_NoMessage(UserID, Lib_Cari_FormCariKartlar.YetkiMedikalKod) Then Lib_Cari_FormCariKartlar.PanelMedikal.Visible:=True;
     If Lib_MacroDB.UserRight_NoMessage(UserID, Lib_Cari_FormCariKartlar.YetkiLaboratuvarKod) Then Lib_Cari_FormCariKartlar.PAnelLaboratuvar.Visible:=True;
     If Lib_MacroDB.UserRight_NoMessage(UserID, Lib_Cari_FormCariKartlar.YetkiGenelKod) Then Lib_Cari_FormCariKartlar.PAnelGenelCarii.Visible:=True;
     If Lib_MacroDB.UserRight_NoMessage(UserID, Lib_Cari_FormCariKartlar.YetkiOzelKurumKodu) Then Lib_Cari_FormCariKartlar.PanelAnlasmaliKurum.Visible:=True;

     Lib_Cari_FormCariKartlar.PageMenu.ActivePage:=Lib_Cari_FormCariKartlar.TabDoktor;

     DataSetOpen(Lib_Cari_FormCariKartlar.DatasetKlinik,'Select * From KARTKLINIK WHERE ROWNO = '+Chr(39)+'0'+Chr(39));
     Try Lib_Cari_FormCariKartlar.ImageLogo.Picture.LoadFromFile(ImagePath+'\Logo.Bmp');Except End;

     Lib_Cari_FormCariKartlar.Left:=FFormX;
     Lib_Cari_FormCariKartlar.Top:=FFormY;
     Lib_Cari_FormCariKartlar.Width:=FFormWidth;
     Lib_Cari_FormCariKartlar.Height:=FFormHeight;

     If (Copy(Macro_Xml,1,9)='SaglikNet') Then
     Begin
       Lib_Cari_FormCariKartlar.PanelMenu.Visible:=False;
       Lib_Cari_FormCariKartlar.PanelBar.Visible:=False;
       Lib_Cari_FormCariKartlar.Bu1Click(nil);
     end;

     Lib_Cari_FormCariKartlar.ShowModal;
   Finally
     Lib_Cari_FormCariKartlar.Free;
     Lib_Cari_FormCariKartlar:=nil;
   end;


End;


Procedure ShowCariHareket;
Begin
  Try
   FreeAndNil(Lib_Muhasebe_FormCariOdemeler);
   Lib_Muhasebe_FormCariOdemeler:=TLib_Muhasebe_FormCariOdemeler.Create(Application);

   DataSetOpen(Lib_Muhasebe_FormCariOdemeler.DataSetKur,'Select * From KUR WHERE ROWNO = '+Chr(39)+'0'+Chr(39));
   DataSetOpen(Lib_Muhasebe_FormCariOdemeler.DatasetKlinik,'Select * From KARTKLINIK WHERE ROWNO = '+Chr(39)+'0'+Chr(39));
   Try Lib_Muhasebe_FormCariOdemeler.ImageLogo.Picture.LoadFromFile(ImagePath+'\Logo.Bmp');Except End;

   Lib_Muhasebe_FormCariOdemeler.Left:=FFormX;
   Lib_Muhasebe_FormCariOdemeler.Top:=FFormY;
   Lib_Muhasebe_FormCariOdemeler.Width:=FFormWidth;
   Lib_Muhasebe_FormCariOdemeler.Height:=FFormHeight;

   Lib_Muhasebe_FormCariOdemeler.IslemTablariniKapat;
   Lib_Muhasebe_FormCariOdemeler.ButunGruplariKapat;
   Lib_Muhasebe_FormCariOdemeler.ActiveControl:=Lib_Muhasebe_FormCariOdemeler.GridCari;

   Lib_Muhasebe_FormCariOdemeler.ShowModal;
  Finally
   Lib_Muhasebe_FormCariOdemeler.Free;
   Lib_Muhasebe_FormCariOdemeler:=nil;
  end;

End;


Procedure ShowKasa;
Begin
  Lib_Muhasebe_FormGelirGider:=TLib_Muhasebe_FormGelirGider.Create(Application);
  Try
    Lib_Muhasebe_FormGelirGider.Left:=FFormX;
    Lib_Muhasebe_FormGelirGider.Top:=FFormY;
    Lib_Muhasebe_FormGelirGider.Width:=FFormWidth;
    Lib_Muhasebe_FormGelirGider.Height:=FFormHeight;
    Lib_Muhasebe_FormGelirGider.Sube_ID:=AktifSube_ID;
    Lib_Muhasebe_FormGelirGider.EditSube.Text:=AktifSube_Adi;
    Lib_Muhasebe_FormGelirGider.ShowModal;
  finally
    Lib_Muhasebe_FormGelirGider.Free;
    Lib_Muhasebe_FormGelirGider:=nil;
  end;
end;

Procedure ShowPortfoyBakiyeleri;
Begin
  Lib_Muhasebe_FormPorfoyBakiyeleri:=TLib_Muhasebe_FormPorfoyBakiyeleri.Create(Application);
  Try
    Lib_Muhasebe_FormPorfoyBakiyeleri.ShowModal;
  finally
    Lib_Muhasebe_FormPorfoyBakiyeleri.Free;
    Lib_Muhasebe_FormPorfoyBakiyeleri:=nil;
  end;
end;

Procedure ShowDemirbas;
Begin
  Lib_Muhasebe_FormDemirBasKartlari:=TLib_Muhasebe_FormDemirBasKartlari.Create(Application);
  Try
    Lib_Muhasebe_FormDemirBasKartlari.Left:=FFormX;
    Lib_Muhasebe_FormDemirBasKartlari.Top:=FFormY;
    Lib_Muhasebe_FormDemirBasKartlari.Width:=FFormWidth;
    Lib_Muhasebe_FormDemirBasKartlari.Height:=FFormHeight;
    Lib_Muhasebe_FormDemirBasKartlari.ShowModal;
  Finally
    Lib_Muhasebe_FormDemirBasKartlari.Free;
    Lib_Muhasebe_FormDemirBasKartlari:=nil;
  end;
end;

Procedure ShowStok;
Begin
  Lib_Muhasebe_FormStokKartlari:=TLib_Muhasebe_FormStokKartlari.Create(Application);
  Try
    Lib_Muhasebe_FormStokKartlari.Left:=FFormX;
    Lib_Muhasebe_FormStokKartlari.Top:=FFormY;
    Lib_Muhasebe_FormStokKartlari.Width:=FFormWidth;
    Lib_Muhasebe_FormStokKartlari.Height:=FFormHeight;
    Lib_Muhasebe_FormStokKartlari.ShowModal;
  Finally
    Lib_Muhasebe_FormStokKartlari.Free;
    Lib_Muhasebe_FormStokKartlari:=nil;
  end;
end;

Procedure ShowDoktor_Prim_IslemOdemeBazli;
 Var
  Year, Month, Day : Word;
  Sayac,BulunanIndex : Integer;
  Yetki : Boolean;
Begin
   Lib_Sorgulama_FormDoktor_Pirim_Tedavi_Odemeleri:=TLib_Sorgulama_FormDoktor_Pirim_Tedavi_Odemeleri.Create(Application);
   Try
     BulunanIndex:=-1;

     Lib_Sorgulama_FormDoktor_Pirim_Tedavi_Odemeleri.Left:=FFormX;
     Lib_Sorgulama_FormDoktor_Pirim_Tedavi_Odemeleri.Top:=FFormY;
     Lib_Sorgulama_FormDoktor_Pirim_Tedavi_Odemeleri.Width:=FFormWidth;
     Lib_Sorgulama_FormDoktor_Pirim_Tedavi_Odemeleri.Height:=FFormHeight;


     Lib_Sorgulama_FormDoktor_Pirim_Tedavi_Odemeleri.DoktorID:='';
     Lib_Sorgulama_FormDoktor_Pirim_Tedavi_Odemeleri.IslemID:='';
     Lib_Sorgulama_FormDoktor_Pirim_Tedavi_Odemeleri.EditDoktor.Text:='';

     if Trim(Uppercase(UserType))='DOKTOR' then
     Begin
       DataSetOpen(Lib_Sorgulama_FormDoktor_Pirim_Tedavi_Odemeleri.DataSetDoktorSec,'Select * From KARTDOKTOR Where CARI_ID = '+Chr(39)+UserPersonnelID+Chr(39));
       Lib_Sorgulama_FormDoktor_Pirim_Tedavi_Odemeleri.DoktorID:=Lib_Sorgulama_FormDoktor_Pirim_Tedavi_Odemeleri.DataSetDoktorSec.FieldByName('CARI_ID').AsString;
       Lib_Sorgulama_FormDoktor_Pirim_Tedavi_Odemeleri.EditDoktor.Text:=Lib_Sorgulama_FormDoktor_Pirim_Tedavi_Odemeleri.DataSetDoktorSec.FieldByName('UNVANI').AsString;
       Lib_Sorgulama_FormDoktor_Pirim_Tedavi_Odemeleri.CDoktor.Checked:=True;
     end;
     Lib_Sorgulama_FormDoktor_Pirim_Tedavi_Odemeleri.ShowModal;
   Finally
     Lib_Sorgulama_FormDoktor_Pirim_Tedavi_Odemeleri.Free;
     Lib_Sorgulama_FormDoktor_Pirim_Tedavi_Odemeleri:=nil;
   end;
End;

Procedure ShowDoktor_Prim_DoktoraOdemeBazli;
 Var
  Year, Month, Day : Word;
  Sayac,BulunanIndex : Integer;
  Yetki : Boolean;
Begin
   Lib_Sorgulama_FormDoktor_Pirim_Doktor_Odemeleri:=TLib_Sorgulama_FormDoktor_Pirim_Doktor_Odemeleri.Create(Application);
   Try
     BulunanIndex:=-1;

     Lib_Sorgulama_FormDoktor_Pirim_Doktor_Odemeleri.Left:=FFormX;
     Lib_Sorgulama_FormDoktor_Pirim_Doktor_Odemeleri.Top:=FFormY;
     Lib_Sorgulama_FormDoktor_Pirim_Doktor_Odemeleri.Width:=FFormWidth;
     Lib_Sorgulama_FormDoktor_Pirim_Doktor_Odemeleri.Height:=FFormHeight;


     Lib_Sorgulama_FormDoktor_Pirim_Doktor_Odemeleri.DoktorID:='';
     Lib_Sorgulama_FormDoktor_Pirim_Doktor_Odemeleri.IslemID:='';
     Lib_Sorgulama_FormDoktor_Pirim_Doktor_Odemeleri.EditDoktor.Text:='';

     if Trim(Uppercase(UserType))='DOKTOR' then
     Begin
       DataSetOpen(Lib_Sorgulama_FormDoktor_Pirim_Doktor_Odemeleri.DataSetDoktorSec,'Select * From KARTDOKTOR Where CARI_ID = '+Chr(39)+UserPersonnelID+Chr(39));
       Lib_Sorgulama_FormDoktor_Pirim_Doktor_Odemeleri.DoktorID:=Lib_Sorgulama_FormDoktor_Pirim_Doktor_Odemeleri.DataSetDoktorSec.FieldByName('CARI_ID').AsString;
       Lib_Sorgulama_FormDoktor_Pirim_Doktor_Odemeleri.EditDoktor.Text:=Lib_Sorgulama_FormDoktor_Pirim_Doktor_Odemeleri.DataSetDoktorSec.FieldByName('UNVANI').AsString;
       Lib_Sorgulama_FormDoktor_Pirim_Doktor_Odemeleri.CDoktor.Checked:=True;
     end;
     Lib_Sorgulama_FormDoktor_Pirim_Doktor_Odemeleri.ShowModal;
   Finally
     Lib_Sorgulama_FormDoktor_Pirim_Doktor_Odemeleri.Free;
     Lib_Sorgulama_FormDoktor_Pirim_Doktor_Odemeleri:=nil;
   end;
End;


Procedure ShowDoktor_Prim_IslemBazli;
 Var
  Year, Month, Day : Word;
  Sayac,BulunanIndex : Integer;
  Yetki : Boolean;
Begin
   Lib_Sorgulama_FormDoktor_Pirim_Tedavi:=TLib_Sorgulama_FormDoktor_Pirim_Tedavi.Create(Application);
   Try
     BulunanIndex:=-1;

     Lib_Sorgulama_FormDoktor_Pirim_Tedavi.Left:=FFormX;
     Lib_Sorgulama_FormDoktor_Pirim_Tedavi.Top:=FFormY;
     Lib_Sorgulama_FormDoktor_Pirim_Tedavi.Width:=FFormWidth;
     Lib_Sorgulama_FormDoktor_Pirim_Tedavi.Height:=FFormHeight;


     Lib_Sorgulama_FormDoktor_Pirim_Tedavi.DoktorID:='';
     Lib_Sorgulama_FormDoktor_Pirim_Tedavi.IslemID:='';
     Lib_Sorgulama_FormDoktor_Pirim_Tedavi.EditDoktor.Text:='';

     if Trim(Uppercase(UserType))='DOKTOR' then
     Begin
       DataSetOpen(Lib_Sorgulama_FormDoktor_Pirim_Tedavi.DataSetDoktorSec,'Select * From KARTDOKTOR Where CARI_ID = '+Chr(39)+UserPersonnelID+Chr(39));
       Lib_Sorgulama_FormDoktor_Pirim_Tedavi.DoktorID:=Lib_Sorgulama_FormDoktor_Pirim_Tedavi.DataSetDoktorSec.FieldByName('CARI_ID').AsString;
       Lib_Sorgulama_FormDoktor_Pirim_Tedavi.EditDoktor.Text:=Lib_Sorgulama_FormDoktor_Pirim_Tedavi.DataSetDoktorSec.FieldByName('UNVANI').AsString;
       Lib_Sorgulama_FormDoktor_Pirim_Tedavi.CDoktor.Checked:=True;
     end;
     Lib_Sorgulama_FormDoktor_Pirim_Tedavi.ShowModal;
   Finally
     Lib_Sorgulama_FormDoktor_Pirim_Tedavi.Free;
     Lib_Sorgulama_FormDoktor_Pirim_Tedavi:=nil;
   end;
End;

Procedure Show_Tedavi_Sorgulamasi;
 Var
  Year, Month, Day : Word;
  Sayac,BulunanIndex : Integer;
  Yetki : Boolean;
Begin
   Lib_Sorgulama_Form_Tedavi:=TLib_Sorgulama_Form_Tedavi.Create(Application);
   Try
     BulunanIndex:=-1;

     Lib_Sorgulama_Form_Tedavi.Left:=FFormX;
     Lib_Sorgulama_Form_Tedavi.Top:=FFormY;
     Lib_Sorgulama_Form_Tedavi.Width:=FFormWidth;
     Lib_Sorgulama_Form_Tedavi.Height:=FFormHeight;

     Lib_Sorgulama_Form_Tedavi.DoktorID:='';
     Lib_Sorgulama_Form_Tedavi.IslemID:='';
     Lib_Sorgulama_Form_Tedavi.EditDoktor.Text:='';

     if Trim(Uppercase(UserType))='DOKTOR' then
     Begin
       DataSetOpen(Lib_Sorgulama_Form_Tedavi.DataSetDoktorSec,'Select * From KARTDOKTOR Where CARI_ID = '+Chr(39)+UserPersonnelID+Chr(39));
       Lib_Sorgulama_Form_Tedavi.DoktorID:=Lib_Sorgulama_Form_Tedavi.DataSetDoktorSec.FieldByName('CARI_ID').AsString;
       Lib_Sorgulama_Form_Tedavi.EditDoktor.Text:=Lib_Sorgulama_Form_Tedavi.DataSetDoktorSec.FieldByName('UNVANI').AsString;
       Lib_Sorgulama_Form_Tedavi.CDoktor.Checked:=True;
     end;
     Lib_Sorgulama_Form_Tedavi.ShowModal;
   Finally
     Lib_Sorgulama_Form_Tedavi.Free;
     Lib_Sorgulama_Form_Tedavi:=nil;
   end;
End;

Procedure Show_Plan_Sorgulamasi;
 Var
  Year, Month, Day : Word;
  Sayac,BulunanIndex : Integer;
  Yetki : Boolean;
Begin
   Lib_Sorgulama_Form_Plan:=TLib_Sorgulama_Form_Plan.Create(Application);
   Try
     BulunanIndex:=-1;

     Lib_Sorgulama_Form_Plan.Left:=FFormX;
     Lib_Sorgulama_Form_Plan.Top:=FFormY;
     Lib_Sorgulama_Form_Plan.Width:=FFormWidth;
     Lib_Sorgulama_Form_Plan.Height:=FFormHeight;

     Lib_Sorgulama_Form_Plan.DoktorID:='';
     Lib_Sorgulama_Form_Plan.IslemID:='';
     Lib_Sorgulama_Form_Plan.EditDoktor.Text:='';

     if Trim(Uppercase(UserType))='DOKTOR' then
     Begin
       DataSetOpen(Lib_Sorgulama_Form_Plan.DataSetDoktorSec,'Select * From KARTDOKTOR Where CARI_ID = '+Chr(39)+UserPersonnelID+Chr(39));
       Lib_Sorgulama_Form_Plan.DoktorID:=Lib_Sorgulama_Form_Plan.DataSetDoktorSec.FieldByName('CARI_ID').AsString;
       Lib_Sorgulama_Form_Plan.EditDoktor.Text:=Lib_Sorgulama_Form_Plan.DataSetDoktorSec.FieldByName('UNVANI').AsString;
       Lib_Sorgulama_Form_Plan.CDoktor.Checked:=True;
     end;
     Lib_Sorgulama_Form_Plan.ShowModal;
   Finally
     Lib_Sorgulama_Form_Plan.Free;
     Lib_Sorgulama_Form_Plan:=nil;
   end;
End;


Procedure ShowKurlar;
Begin
   FormKur:=TFormKur.Create(Application);
   Try
     FormKur.ShowModal;
   finally
     FormKur.Free;
     FormKur:=nil;
   end;

end;

Procedure ShowAyarlar;
Begin
  Lib_Ayarlar_FormAyarlar:=TLib_Ayarlar_FormAyarlar.Create(Application);
  Try
    Lib_Ayarlar_FormAyarlar.PageMenu.ActivePage:=Lib_Ayarlar_FormAyarlar.TabBos;
    Lib_Ayarlar_FormAyarlar.Left:=FFormX;
    Lib_Ayarlar_FormAyarlar.Top:=FFormY;
    Lib_Ayarlar_FormAyarlar.Width:=FFormWidth;
    Lib_Ayarlar_FormAyarlar.Height:=FFormHeight;
    Lib_Ayarlar_FormAyarlar.ShowModal;
  finally
    Lib_Ayarlar_FormAyarlar.Free;
    Lib_Ayarlar_FormAyarlar:=nil;
  end;
End;

Procedure ShowKullanici;
Begin
  Lib_Kullanici_FormKullanici:=TLib_Kullanici_FormKullanici.Create(Application);
  Try
    Lib_Kullanici_FormKullanici.Left:=FFormX;
    Lib_Kullanici_FormKullanici.Top:=FFormY;
    Lib_Kullanici_FormKullanici.Width:=FFormWidth;
    Lib_Kullanici_FormKullanici.Height:=FFormHeight;
    Lib_Kullanici_FormKullanici.PageAna.ActivePage:=Lib_Kullanici_FormKullanici.TabBos;
    Lib_Kullanici_FormKullanici.KullaniciListesiOlustur;
    Lib_Kullanici_FormKullanici.ShowModal;
  finally
    Lib_Kullanici_FormKullanici.Free;
    Lib_Kullanici_FormKullanici:=nil;
  end;
End;

Procedure ShowAnemnez;
Var
  Sayac : Integer;
  FieldAdi : String;
begin
  If Copy(Macro_Xml,1,9)='SaglikNet' Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'SA�LIK NET Paketinde bulunmamaktad�r');
    Exit;
  end;

  If not UserRight(UserID, YetkiKodAnemnez) Then Exit;

  Try
    FreeAndNil(Lib_HastaTakip_FormAnemnez);
    Lib_HastaTakip_FormAnemnez:=TLib_HastaTakip_FormAnemnez.Create(Application);

    DataSetOpen(Lib_HastaTakip_FormAnemnez.DataSetAnemnez,'SELECT * From KARTHASTAANEMNEZ Where HASTA_ID = '+Chr(39)+AktifHastaID+Chr(39));
    If Lib_HastaTakip_FormAnemnez.DataSetAnemnez.RecordCount=0 Then
    Begin
      Lib_HastaTakip_FormAnemnez.DataSetAnemnez.Insert;
      Lib_HastaTakip_FormAnemnez.DataSetAnemnez.FieldByName('HASTA_ID').AsString:=AktifHastaID;
    End Else
    Begin
      Lib_HastaTakip_FormAnemnez.DataSetAnemnez.Edit;
    End;
    Lib_HastaTakip_FormAnemnez.KaydetMesaji:=True;
    Lib_HastaTakip_FormAnemnez.HastaAdi.Caption:=AktifHastaAdi+' '+AktifHastaSoyadi;

    Lib_HastaTakip_FormAnemnez.ShowModal;
  finally
    FreeAndNil(Lib_HastaTakip_FormAnemnez);
  end;

end;

Procedure ShowHastaHesabi(Hasta_ID : String; _Adi : String; _Soyadi : String);
Begin
  If Copy(Macro_Xml,1,9)='SaglikNet' Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'SA�LIK NET Paketinde bulunmamaktad�r');
    Exit;
  end;

  If not UserRight(UserID, YetkiKodHastaHesabi) Then Exit;

  Lib_HastaTakip_FormHastaHesap:=TLib_HastaTakip_FormHastaHesap.Create(Application);
  Try
    Lib_HastaTakip_FormHastaHesap._AktifHastaID:=Hasta_ID;
    Lib_HastaTakip_FormHastaHesap.LabelHastaAdii.Caption:=_Adi+' '+_Soyadi;
    Lib_HastaTakip_FormHastaHesap.Left:= FFormX;
    Lib_HastaTakip_FormHastaHesap.Top:= FFormY;
    Lib_HastaTakip_FormHastaHesap.Width:= FFormWidth;
    Lib_HastaTakip_FormHastaHesap.Height:= FFormHeight;
    Lib_HastaTakip_FormHastaHesap.ShowModal;
  Finally
    FreeAndNil(Lib_HastaTakip_FormHastaHesap);
  end;
end;

Procedure ShowGoruntuler;
Begin
  If Copy(Macro_Xml,1,9)='SaglikNet' Then
  Begin
    Lib_Macro.MacroMessage(Message_Attention,'SA�LIK NET Paketinde bulunmamaktad�r');
    Exit;
  end;

  If not UserRight(UserID,YetkiGoruntuleme_Kodu) Then Exit;


end;




Procedure ShowBackup(AcilisModu:String; AktifVeriTabani:String; _Mode : String);
 Var
  str,a,b,c,d,e,f,g : Word;
  NumaraAl : String;
Begin
  Lib_Backup_FormYedekleme:=TLib_Backup_FormYedekleme.Create(Application);
  Try
    If AktifVeriTabani='MYSQL' Then Lib_Backup_FormYedekleme.AktifVeriTabani:='MYSQL';
    If AktifVeriTabani='ORACLE' Then Lib_Backup_FormYedekleme.AktifVeriTabani:='ORACLE';

    Lib_Backup_FormYedekleme.DirekYedekle:=False;
    DecodeDateTime(now,a,b,c,d,e,f,g);
    NumaraAl:='Yedek_'+IntTostr(a)+'_'
                +IntTostr(b)+'_'
                +IntTostr(c)+'_'
                +'Saat_'
                +IntTostr(d)+'_'
                +IntTostr(e);

    Lib_Backup_FormYedekleme.PageMenu.ActivePage:=Lib_Backup_FormYedekleme.TabBackup;
    Lib_Backup_FormYedekleme.EditYol.Text:='c:\';
    Lib_Backup_FormYedekleme.EditRestoreYol.Text:='';
    Lib_Backup_FormYedekleme.EditYedekAdi.Text:=NumaraAl;

    Lib_Backup_FormYedekleme._Mode:=_Mode;

    if AcilisModu='1' then
    Begin
      Lib_Backup_FormYedekleme.PanelGeriYukle.Visible:=False;
      Lib_Backup_FormYedekleme.PanelSifirla.Visible:=False;
    end;

    Lib_Backup_FormYedekleme.ShowModal;
  finally
    Lib_Backup_FormYedekleme.Free;
    Lib_Backup_FormYedekleme:=nil;
  end;
End;



end.
