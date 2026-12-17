unit _Komut3D;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBClient, OBitBtn, ExtCtrls, OPanel, StdCtrls, OCombo, Grids,
  DBGrids, ODBGrid, ActnList, XPStyleActnCtrls, ActnMan, OLabel, Buttons, Oimage,
  OEdit, DateUtils, AdvOfficeButtons, Mask, DBCtrls, ODBEdit, OCheckBox,
  _ObjLoader,_OpenGL;

  Function CreateModel(Panel : TPanel; ModelNo : Integer;Genislik:Integer;Boy:Integer) : LongWord;
  Procedure DamakAyarla;
  Procedure DamakSifirla;
  Procedure DisleriOlustur;
  Procedure ModelBelleginiSil;
  Procedure ModelleriBellegeAl;
  Procedure DiagnoCadOlustur;

  Procedure CeneGoster(Panel : TPanel;ModelNo:Integer; XEkseni : Real; YEkseni:Real;
              XRef:Real;YRef:Real;ZRef:Real;AltAci:Real;UstAci : Real);
  Procedure PanoGoster(Panel : TPanel;ModelNo:Integer; XEkseni : Real; YEkseni:Real;
              XRef:Real;YRef:Real;ZRef:Real;AltAci:Real;UstAci : Real);
  Procedure DisGoster(Panel : TPanel;ModelNo : Integer; Guruplar : TGurup; GurupRenkleri : TGurupRengi; GurupAlphaBlendi : TGurupAlphaBlend; XEkseni : Real; YEkseni:Real;
              Boy:Integer;Genislik:Integer;XRef:Real;YRef:Real;ZRef:Real);
  Procedure DisleriGoster(ModelNo : Integer);
  Procedure Model2Olustur(DisNo : Byte);

  Procedure TumModelleriBas;
  Procedure SecilenDisiGoster;
  Procedure DonusumleriSifirla;
  Procedure IdealAgziOlustur;
  Procedure DefaultYap(DisNo:Byte);
  Procedure ModeliZekaliYerlestir(ModelAdi : String;Sayac : Byte);
  Procedure F2ModellleriYerlestir(DisNo:Byte);
  Procedure YapilanIslemModelleriniOlustur;
  Procedure F2ModelleriniGoster;

  Var CeneRC,PanoRC,TekdisRC : LongWord;

  LightPos : Array[0..3] of glFloat = ( 0, 0, 0, 1);	// Light Position
  LightAmb : Array[0..3] of glFloat = ( 0.1, 0.1, 0.1, 1);	// Ambient Light Values
  LightDif : Array[0..3] of glFloat = ( 0.14, 0.14, 0.14, 1);	// Diffuse Light Values
  LightSpc : Array[0..3] of glFloat = ( 0.04, 0.04, 0.04, 1);	// Specular Light Values

  LightPos2 : Array[0..3] of glFloat = ( 0, 0,0, 0);	// Light Position
  LightAmb2 : Array[0..3] of glFloat = ( 0, 0, 0, 0);	// Ambient Light Values
  LightDif2 : Array[0..3] of glFloat = ( 0, 0, 0, 0);	// Diffuse Light Values
  LightSpc2 : Array[0..3] of glFloat = ( 0, 0, 0, 0);	// Specular Light Values

  xSpeed, ySpeed : glFloat;
  xAngle, yAngle : glFloat;
  myQuadratic : gluQuadricObj;
  Scale : glfLoat;

  ModelPalette : Array [1..100] Of HPALETTE;

  Model : Array [1..100] of TModel;
  Model2 : Array [1..100] of TModel;
  ModelDC : Array [1..100] Of HDC;
  ModelRC : Array [1..100] Of HGLRC;

  ModelUstDamak : TModel;
  ModelUstDamakDC : HDC;
  ModelUstDamakRC : HGLRC;

  AX : Array [1..100] of Single;
  Ay : Array [1..100] of Single;

  zoom : Array[1..100] of Real;
  AltAci : Real;
  UstAci : Real;

  Aci : Integer=90;

  KisiDisKonumX : Array[1..100] of Real;
  KisiDisKonumY : Array[1..100] of Real;
  KisiDisKonumZ : Array[1..100] of Real;

  KisiDisDonX : Array[1..100] of Real;
  KisiDisDonY : Array[1..100] of Real;
  KisiDisDonZ : Array[1..100] of Real;

  KisiDisBoyutX : Array[1..100] of Real;
  KisiDisBoyutY : Array[1..100] of Real;
  KisiDisBoyutZ : Array[1..100] of Real;

  SecilenDis : Byte;

  Donuyor : Boolean = False;

  F2Height : Byte = 103;
  F2Weight : Byte=43;
  AltT : Byte=161;
  UstT : Byte=4;
  F2Formw:Integer=702;


implementation

Uses
  _Lib_Const, Lib_Tedavi_Main;


Function CreateModel(Panel : TPanel; ModelNo : Integer;Genislik:Integer;Boy:Integer) : LongWord;
Begin
  Result:=Lib_Tedavi_Form_Main.InitGL(Panel.Handle);

  glTranslated(0,0,0);
  glViewport(0, 0, 0, 0);    // Set the viewport for the OpenGL window
  glMatrixMode(GL_PROJECTION);        // Change Matrix Mode to Projection
  glLoadIdentity();                   // Reset View
  gluPerspective(70, 1, 1, 1000);  // Do the perspective calculations. Last value = max clipping depth
  glMatrixMode(GL_MODELVIEW) ;         // Return to the modelview matrix
  glLoadIdentity();

  glClearColor(1,1, 1, 0); 	    // Black Background

  glShadeModel(GL_SMOOTH);                 // Enables Smooth Color Shading
  glClearDepth(1);                       // Depth Buffer Setup
  glEnable(GL_DEPTH_TEST);
  glHint(GL_PERSPECTIVE_CORRECTION_HINT, GL_NICEST);   //Realy Nice perspective calculations

  glLightfv(GL_LIGHT1, GL_POSITION, @LightPos);		// Set Light1 Position
  glLightfv(GL_LIGHT1, GL_AMBIENT, @LightAmb);		// Set Light1 Ambience
  glLightfv(GL_LIGHT1, GL_DIFFUSE, @LightDif);		// Set Light1 Diffuse
  glLightfv(GL_LIGHT1, GL_SPECULAR, @LightSpc);

  glLightfv(GL_LIGHT2, GL_POSITION, @LightPos2);		// Set Light1 Position
  glLightfv(GL_LIGHT2, GL_AMBIENT, @LightAmb2);		// Set Light1 Ambience
  glLightfv(GL_LIGHT2, GL_DIFFUSE, @LightDif2);		// Set Light1 Diffuse
  glLightfv(GL_LIGHT2, GL_SPECULAR, @LightSpc2);

  glEnable(GL_LIGHT1);					// Enable Light1
  glDisable(GL_LIGHT2);					// Enable Light1
  glEnable(GL_LIGHTING);				// Enable Lighting

  MyQuadratic := gluNewQuadric();		      	// Initialize Quadratic
  gluQuadricNormals(MyQuadratic, GL_SMOOTH);          	// Enable Smooth Normal Generation
  gluQuadricTexture(MyQuadratic, GL_FALSE);   		// Disable Auto Texture Coords

  ModelDc[ModelNo]:=Lib_Tedavi_Form_Main.DC;
  ModelRC[ModelNo]:=Lib_Tedavi_Form_Main.RC;
  ModelPalette[ModelNo]:=Lib_Tedavi_Form_Main.Palette;
End;


Procedure ModelBelleginiSil;
Begin
  wglDeleteContext(TekdisRC);
  wglDeleteContext(PanoRC);
  wglDeleteContext(CeneRC);

  //wglMakeCurrent(0, 0);
//  wglMakeCurrent(0, 0);
//  wglMakeCurrent(0, 0);

 //eleaseDC(FormTedavi.Handle, FormTedavi.DC);
End;

Procedure ModelleriBellegeAl;
Var I : Integer;
Dosya : String;
Begin


Dosya:=ActivePath+'\Model\Ses'+'.Obj';

For I:=11 To 18 Do
Begin
  Dosya:=ActivePath+'\Model\Dis'+IntToStr(I)+'.Obj';
  Model[I]:=LoadModel(Dosya,False);
  Dosya:=ActivePath+'\Model\Obje'+IntToStr(I)+'.Obj';
  Model2[I]:=LoadModel(Dosya,False);
End;

For I:=21 To 28 Do
Begin
  Dosya:=ActivePath+'\Model\Dis'+IntToStr(I-10)+'.Obj';
  Model[I]:=LoadModel(Dosya,True);
  Dosya:=ActivePath+'\Model\Obje'+IntToStr(I-10)+'.Obj';
  Model2[I]:=LoadModel(Dosya,True);
End;

For I:=31 To 38 Do
Begin
  Dosya:=ActivePath+'\Model\Dis'+IntToStr(I+10)+'.Obj';
  Model[I]:=LoadModel(Dosya,True);
  Dosya:=ActivePath+'\Model\Obje'+IntToStr(I+10)+'.Obj';
  Model2[I]:=LoadModel(Dosya,True);
End;


For I:=41 To 48 Do
Begin
  Dosya:=ActivePath+'\Model\Dis'+IntToStr(I)+'.Obj';
  Model[I]:=LoadModel(Dosya,False);
  Dosya:=ActivePath+'\Model\Obje'+IntToStr(I)+'.Obj';
  Model2[I]:=LoadModel(Dosya,False);
End;


For I:=51 To 55 Do
Begin
  Dosya:=ActivePath+'\Model\Dis'+IntToStr(I)+'.Obj';
  Model[I]:=LoadModel(Dosya,False);
End;

For I:=61 To 65 Do
Begin
  Dosya:=ActivePath+'\Model\Dis'+IntToStr(I-10)+'.Obj';
  Model[I]:=LoadModel(Dosya,True);
End;

For I:=81 To 85 Do
Begin
  Dosya:=ActivePath+'\Model\Dis'+IntToStr(I)+'.Obj';
  Model[I]:=LoadModel(Dosya,False);
End;

For I:=71 To 75 Do
Begin
  Dosya:=ActivePath+'\Model\Dis'+IntToStr(I+10)+'.Obj';
  Model[I]:=LoadModel(Dosya,True);
End;

  Dosya:=ActivePath+'\Model\UstDamak'+'.Obj';
  Model[90]:=LoadModel(Dosya,True);
  Dosya:=ActivePath+'\Model\UstDamak'+'.Obj';
  Model[91]:=LoadModel(Dosya,False);

  Dosya:=ActivePath+'\Model\AltDamak'+'.Obj';
  Model[92]:=LoadModel(Dosya,True);
  Dosya:=ActivePath+'\Model\AltDamak'+'.Obj';
  Model[93]:=LoadModel(Dosya,False);


  Dosya:=ActivePath+'\Model\PanoUstProtez'+'.Obj';
  Model[5]:=LoadModel(Dosya,False);
  Model[6]:=LoadModel(Dosya,True);
  Dosya:=ActivePath+'\Model\PanoAltProtez'+'.Obj';
  Model[7]:=LoadModel(Dosya,False);
  Model[8]:=LoadModel(Dosya,True);


  Dosya:=ActivePath+'\Model\Protez'+'.Obj';
  Model[95]:=LoadModel(Dosya,False);
  Model[96]:=LoadModel(Dosya,True);
  Dosya:=ActivePath+'\Model\AltProtez'+'.Obj';
  Model[97]:=LoadModel(Dosya,False);
  Model[98]:=LoadModel(Dosya,True);

End;

Procedure DamakAyarla;
Begin
  If Lib_Tedavi_Form_Main.ComboTransp.Checked Then
  Begin
   GurupAlphaBlend[90,16]:=True;
   GurupAlphaBlend[91,16]:=True;
   GurupAlphaBlend[92,17]:=True;
   GurupAlphaBlend[93,17]:=True;
  End Else
  Begin
   GurupAlphaBlend[90,16]:=False;
   GurupAlphaBlend[91,16]:=False;
   GurupAlphaBlend[92,17]:=False;
   GurupAlphaBlend[93,17]:=False;
  End;

  If Lib_Tedavi_Form_Main.ComboAlt.Checked Then
  Begin
   Gurup[93,17]:='ALTDAMAK';
   Gurup[92,17]:='ALTDAMAK';
  End Else
  Begin
   Gurup[93,17]:='DamakYok';
   Gurup[92,17]:='DamakYok';
  end;

  If Lib_Tedavi_Form_Main.ComboUst.Checked Then
  Begin
   Gurup[90,16]:='USTDAMAK';
   Gurup[91,16]:='USTDAMAK';
  End Else
  Begin
   Gurup[90,16]:='DamakYok';
   Gurup[91,16]:='DamakYok';
  End;
  CeneGoster(Lib_Tedavi_Form_Main.PanelCene,1,Ax[1],Ay[1],0,0,zoom[1],AltAci,UstAci);
end;

Procedure DamakSifirla;
Begin
   Lib_Tedavi_Form_Main.ComboAlt.Checked:=True;
   Lib_Tedavi_Form_Main.ComboUst.Checked:=True;
   Lib_Tedavi_Form_Main.ComboTransp.Checked:=True;
End;


Procedure DisleriOlustur;
Begin
 Aci:=0;
 CeneRC:=CreateModel(Lib_Tedavi_Form_Main.PanelCene,1,Lib_Tedavi_Form_Main.PanelCene.Width,Lib_Tedavi_Form_Main.PanelCene.Height);
 //CeneRC:=CreateModel(PanelCene,1,10,10);
 PanoRC:=CreateModel(Lib_Tedavi_Form_Main.PanelPano,10,Lib_Tedavi_Form_Main.PanelPano.Height,Lib_Tedavi_Form_Main.PanelPano.Height);
 TekDisRC:=CreateModel(Lib_Tedavi_Form_Main.PanelTekDisAyar,2,Lib_Tedavi_Form_Main.PanelTekDisAyar.Width,Lib_Tedavi_Form_Main.PanelTekDisAyar.Height);
End;


Procedure DiagnoCadOlustur;
Begin

Lib_Tedavi_Form_Main.DataSetDiagnoCad.Filtered:=False;
If Lib_Tedavi_Form_Main.DataSetDiagnoCad.RecordCount=0 Then Exit;

Lib_Tedavi_Form_Main.DataSetDiagnoCad.First;
Repeat
   KisiDisKonumX[StrToInt(Lib_Tedavi_Form_Main.DataSetDiagnoCad.FieldByName('DISNO').AsString)]:=Lib_Tedavi_Form_Main.DataSetDiagnoCad.FieldByName('KONUMX').AsFloat;
   KisiDisKonumY[StrToInt(Lib_Tedavi_Form_Main.DataSetDiagnoCad.FieldByName('DISNO').AsString)]:=Lib_Tedavi_Form_Main.DataSetDiagnoCad.FieldByName('KONUMY').AsFloat;
   KisiDisKonumZ[StrToInt(Lib_Tedavi_Form_Main.DataSetDiagnoCad.FieldByName('DISNO').AsString)]:=Lib_Tedavi_Form_Main.DataSetDiagnoCad.FieldByName('KONUMZ').AsFloat;

   KisiDisBoyutX[StrToInt(Lib_Tedavi_Form_Main.DataSetDiagnoCad.FieldByName('DISNO').AsString)]:=Lib_Tedavi_Form_Main.DataSetDiagnoCad.FieldByName('BUYUKX').AsFloat+1;
   KisiDisBoyutY[StrToInt(Lib_Tedavi_Form_Main.DataSetDiagnoCad.FieldByName('DISNO').AsString)]:=Lib_Tedavi_Form_Main.DataSetDiagnoCad.FieldByName('BUYUKY').AsFloat+1;
   KisiDisBoyutZ[StrToInt(Lib_Tedavi_Form_Main.DataSetDiagnoCad.FieldByName('DISNO').AsString)]:=Lib_Tedavi_Form_Main.DataSetDiagnoCad.FieldByName('BUYUKZ').AsFloat+1;

   KisiDisDonX[StrToInt(Lib_Tedavi_Form_Main.DataSetDiagnoCad.FieldByName('DISNO').AsString)]:=Lib_Tedavi_Form_Main.DataSetDiagnoCad.FieldByName('ACIX').AsFloat;
   KisiDisDonY[StrToInt(Lib_Tedavi_Form_Main.DataSetDiagnoCad.FieldByName('DISNO').AsString)]:=Lib_Tedavi_Form_Main.DataSetDiagnoCad.FieldByName('ACIY').AsFloat;
   KisiDisDonZ[StrToInt(Lib_Tedavi_Form_Main.DataSetDiagnoCad.FieldByName('DISNO').AsString)]:=Lib_Tedavi_Form_Main.DataSetDiagnoCad.FieldByName('ACIZ').AsFloat;
   Lib_Tedavi_Form_Main.DataSetDiagnoCad.Next;
Until Lib_Tedavi_Form_Main.DataSetDiagnoCad.Eof;

Lib_Tedavi_Form_Main.DataSetDiagnoCad.Filter:='DISNO = '+Chr(39)+IntTostr(SecilenDis)+Chr(39);
Lib_Tedavi_Form_Main.DataSetDiagnoCad.Filtered:=True;

End;


Procedure CeneGoster(Panel : TPanel;ModelNo:Integer; XEkseni : Real; YEkseni:Real;
              XRef:Real;YRef:Real;ZRef:Real;AltAci:Real;UstAci : Real);
Var Carpan : Integer;
Aci : Real;
EkranOrani : Real;
EkranFarki : Real;

Procedure KisininDisSekli(DisNo : Integer);
Begin
  If Gurup[DisNo,18]='PROTEZ' Then Exit;
  glTranslated(KisiDisKonumX[DisNo],KisiDisKonumY[DisNo],KisiDisKonumZ[DisNo]);
  glRotate(KisiDisDonX[DisNo],1,0,0);
  glRotate(KisiDisDonY[DisNo],0,1,0);
  glRotate(KisiDisDonZ[DisNo],0,0,1);
  glScale(KisiDisBoyutX[DisNo],KisiDisBoyutY[DisNo],KisiDisBoyutZ[DisNo]);
End;

Procedure AltCeneAc;
Begin
  Aci:=AltAci;
  If Lib_Tedavi_Form_Main.Disler='S' Then Aci:=Aci-2;
  glTranslated(0,0,-44.5);
  glTranslated(0,-Aci/2,3);
  glRotate(Aci,10,0,0);
  glTranslated(0,0,44.5);
  glRotate(0,0,0,0);
End;

Procedure UstCeneAc;
Begin
  Aci:=UstAci;
  If Lib_Tedavi_Form_Main.Disler='S' Then Aci:=Aci-2;
  glTranslated(0,0,-44.5);
  glTranslated(0,Aci/2,0);
  glRotate(-Aci,10,0,0);
  glTranslated(0,0,44.5);
  glRotate(0,0,0,0);
End;

Procedure Dondur;
Begin
  glTranslated(0,0,-22.2);
  glRotate(YEkseni,0,1,0);
  glRotate(XEkseni,1,0,0);
  glTranslated(0,0,22.2);
  glRotate(0,0,0,0);
End;


Procedure Konumlandir;
Begin
  glLoadIdentity();
  glTranslated(0,1.5,Zoom[ModelNo]);
  glScale(0.2, 0.2, 0.2);
  Dondur;
  glTranslated(0,5,0);
  UstCeneAc;
End;
Procedure KonumlandirA;
Begin
  glLoadIdentity();
  glTranslated(0,1.5,Zoom[ModelNo]);
  glScale(0.2, 0.2, 0.2);
  Dondur;
  glTranslated(0,-10,0);
  glRotate(3,1,0,0);
  AltCeneAc;
End;

Procedure Daimi;
Begin
  Konumlandir;
  DrawModel(Model[95],95);
  glScale(0.9, 1, 1);
  glTranslated(-4.3,1,0);//***
  glRotate(-6,0,1,0);//**
  KisininDisSekli(11);
  DrawModel(Model2[11],11);
  DrawModel(Model[11],11);
  Konumlandir;
  DrawModel(Model[96],96);
  glScale(0.9, 1, 1);
  glTranslated(4.3,1,0);//***
  glRotate(6,0,1,0);//**
  KisininDisSekli(21);
  DrawModel(Model2[21],21);
  DrawModel(Model[21],21);


  Konumlandir;
  glTranslated(-10.5,0,-2.1); //**
  glRotate(-30,0,1,0);   //**
  KisininDisSekli(12);
  DrawModel(Model2[12],12);
  DrawModel(Model[12],12);
  Konumlandir;
  glTranslated(10.5,0,-2.1); //**
  glRotate(30,0,1,0);   //**
  KisininDisSekli(22);
  DrawModel(Model2[22],22);
  DrawModel(Model[22],22);

  Konumlandir;
  glTranslated(-16.2,1,-6.4); //**
  glRotate(-40,0,1,0);//**
  KisininDisSekli(13);
  DrawModel(Model2[13],13);
  DrawModel(Model[13],13);
  Konumlandir;
  glTranslated(16.2,1,-6.4); //**
  glRotate(40,0,1,0);//**
  KisininDisSekli(23);
  DrawModel(Model2[23],23);
  DrawModel(Model[23],23);

  Konumlandir;
  glTranslated(-20,0.5,-12.2); //**
  glRotate(-60,0,1,0);//**
  KisininDisSekli(14);
  DrawModel(Model2[14],14);
  DrawModel(Model[14],14);
  Konumlandir;
  glTranslated(20,0.5,-12.2); //**
  glRotate(60,0,1,0);//**
  KisininDisSekli(24);
  DrawModel(Model2[24],24);
  DrawModel(Model[24],24);

  Konumlandir;
  glTranslated(-22.6,0.5,-18.5); //**
  glRotate(-70,0,1,0);//**
  KisininDisSekli(15);
  DrawModel(Model2[15],15);
  DrawModel(Model[15],15);
  Konumlandir;
  glTranslated(22.6,0.5,-18.5); //**
  glRotate(70,0,1,0);//**
  KisininDisSekli(25);
  DrawModel(Model2[25],25);
  DrawModel(Model[25],25);

  Konumlandir;
  glTranslated(-25,1,-26.5); //**
  glRotate(-72,0,1,0);//**
  KisininDisSekli(16);
  DrawModel(Model2[16],16);
  DrawModel(Model[16],16);
  Konumlandir;
  glTranslated(25,1,-26.5); //**
  glRotate(72,0,1,0);//**
  KisininDisSekli(26);
  DrawModel(Model2[26],26);
  DrawModel(Model[26],26);

  Konumlandir;
  glTranslated(-27.5,0.8,-35.8); //**
  glRotate(-82,0,1,0);//**
  KisininDisSekli(17);
  DrawModel(Model2[17],17);
  DrawModel(Model[17],17);
  Konumlandir;
  glTranslated(27.5,0.8,-35.8); //**
  glRotate(82,0,1,0);//**
  KisininDisSekli(27);
  DrawModel(Model2[27],27);
  DrawModel(Model[27],27);


  Konumlandir;
  glTranslated(-28.8,0.6,-44.5); //**
  glRotate(-82,0,1,0);//**
  KisininDisSekli(18);
  DrawModel(Model2[18],18);
  DrawModel(Model[18],18);
  Konumlandir;
  glTranslated(28.8,0.6,-44.5); //**
  glRotate(82,0,1,0);//**
  KisininDisSekli(28);
  DrawModel(Model2[28],28);
  DrawModel(Model[28],28);


//ALT Disler
  KonumlandirA;
  DrawModel(Model[97],97);
  glScale(1.1, 1, 1);
  glTranslated(-2.6,-1,-3);//***
  glRotate(-6,0,1,0);//**
  KisininDisSekli(41);
  DrawModel(Model2[41],41);
  DrawModel(Model[41],41);
  KonumlandirA;
  DrawModel(Model[98],98);
  glScale(1.1, 1, 1);
  glTranslated(2.6,-1,-3);//***
  glRotate(6,0,1,0);//**
  KisininDisSekli(31);
  DrawModel(Model2[31],31);
  DrawModel(Model[31],31);



  KonumlandirA;
  glTranslated(-8.1,-1,-5); //**
  glRotate(-30,0,1,0);   //**
  KisininDisSekli(42);
  DrawModel(Model2[42],42);
  DrawModel(Model[42],42);
  KonumlandirA;
  glTranslated(8.1,-1,-5); //**
  glRotate(30,0,1,0);   //**
  KisininDisSekli(32);
  DrawModel(Model2[32],32);
  DrawModel(Model[32],32);

  KonumlandirA;
  glTranslated(-12.6,-1,-8.8); //**
  glRotate(-40,0,1,0);//**
  KisininDisSekli(43);
  DrawModel(Model2[43],43);
  DrawModel(Model[43],43);
  KonumlandirA;
  glTranslated(12.6,-1,-8.8); //**
  glRotate(40,0,1,0);//**
  KisininDisSekli(33);
  DrawModel(Model2[33],33);
  DrawModel(Model[33],33);

  KonumlandirA;
  glTranslated(-18.2,0,-12.6); //**
  glRotate(-60,0,1,0);//**
  KisininDisSekli(44);
  DrawModel(Model2[44],44);
  DrawModel(Model[44],44);
  KonumlandirA;
  glTranslated(18.2,0,-12.6); //**
  glRotate(60,0,1,0);//**
  KisininDisSekli(34);
  DrawModel(Model2[34],34);
  DrawModel(Model[34],34);

  KonumlandirA;
  glTranslated(-22.4,0,-18.1); //**
  glRotate(-70,0,1,0);//**
  KisininDisSekli(45);
  DrawModel(Model2[45],45);
  DrawModel(Model[45],45);
  KonumlandirA;
  glTranslated(22.4,0,-18.1); //**
  glRotate(70,0,1,0);//**
  KisininDisSekli(35);
  DrawModel(Model2[35],35);
  DrawModel(Model[35],35);

  KonumlandirA;
  glTranslated(-24.6,0,-26.6); //**
  glRotate(-72,0,1,0);//**
  KisininDisSekli(46);
  DrawModel(Model2[46],46);
  DrawModel(Model[46],46);
  KonumlandirA;
  glTranslated(24.6,0,-26.6); //**
  glRotate(72,0,1,0);//**
  KisininDisSekli(36);
  DrawModel(Model2[36],36);
  DrawModel(Model[36],36);

  KonumlandirA;
  glTranslated(-27,0,-37); //**
  glRotate(-82,0,1,0);//**
  KisininDisSekli(47);
  DrawModel(Model2[47],47);
  DrawModel(Model[47],47);
  KonumlandirA;
  glTranslated(27,0,-37); //**
  glRotate(82,0,1,0);//**
  KisininDisSekli(37);
  DrawModel(Model2[37],37);
  DrawModel(Model[37],37);


  KonumlandirA;
  glTranslated(-28.4,0,-46.8); //**
  glRotate(-82,0,1,0);//**
  KisininDisSekli(48);
  DrawModel(Model2[48],48);
  DrawModel(Model[48],48);
  KonumlandirA;
  glTranslated(28.4,0,-46.8); //**
  glRotate(82,0,1,0);//**
  KisininDisSekli(38);
  DrawModel(Model2[38],38);
  DrawModel(Model[38],38);



  Konumlandir;
  glRotate(180,1,0,0);
  glTranslated(0,12,4); //**
  DrawModel(Model[90],90);
  Konumlandir;
  glRotate(180,1,0,0);
  glTranslated(0,12,4); //**
  DrawModel(Model[91],91);


  KonumlandirA;
  glRotate(-90,1,0,0);
//  glRotate(180,0,1,0);
  glTranslated(0,12,0); //**
  DrawModel(Model[92],92);
  KonumlandirA;
  glRotate(-90,1,0,0);
//  glRotate(,0,1,0);
  glTranslated(0,12,0); //**
  DrawModel(Model[93],93);

  Lib_Tedavi_Form_Main.PageFlip;



End;


Procedure Sut;
Begin
  Konumlandir;
  glTranslated(-3.8,0,0);//***
  glScale(1.15,1.25, 1);
  glRotate(-6,0,1,0);//**
  KisininDisSekli(51);
  DrawModel(Model2[51],51);
  DrawModel(Model[51],51);
  Konumlandir;
  glTranslated(3.8,0,0);//***
  glScale(1.15,1.25, 1);
  glRotate(6,0,1,0);//**
  KisininDisSekli(61);
  DrawModel(Model2[61],61);
  DrawModel(Model[61],61);


  Konumlandir;
  glTranslated(-10.6,-1.2,-2.2); //**
  glScale(1.4, 1, 1);
  glRotate(-38,0,1,0);   //**
  KisininDisSekli(52);
  DrawModel(Model2[52],52);
  DrawModel(Model[52],52);
  Konumlandir;
  glTranslated(10.6,-1.2,-2.2); //**
  glScale(1.4, 1, 1);
  glRotate(38,0,1,0);   //**
  KisininDisSekli(62);
  DrawModel(Model2[62],62);
  DrawModel(Model[62],62);

  Konumlandir;
  glScale(1.2, 1, 1);
  glTranslated(-13.4,0,-7.8); //**
  glRotate(-50,0,1,0);//**
  KisininDisSekli(53);
  DrawModel(Model2[53],53);
  DrawModel(Model[53],53);
  Konumlandir;
  glScale(1.2, 1, 1);
  glTranslated(13.4,0,-7.8); //**
  glRotate(50,0,1,0);//**
  KisininDisSekli(63);
  DrawModel(Model2[63],63);
  DrawModel(Model[63],63);

  Konumlandir;
  glScale(0.9, 1.1, 1.2);
  glTranslated(-23,0,-13); //**
  glRotate(-60,0,1,0);//**
  KisininDisSekli(54);
  DrawModel(Model2[54],54);
  DrawModel(Model[54],54);
  Konumlandir;
  glScale(0.9, 1.1, 1.2);
  glTranslated(23,0,-13); //**
  glRotate(60,0,1,0);//**
  KisininDisSekli(64);
  DrawModel(Model2[64],64);
  DrawModel(Model[64],64);

  Konumlandir;
  glTranslated(-25,0,-24); //**
  glScale(0.8, 1, 1);
  glRotate(-70,0,1,0);//**
  KisininDisSekli(55);
  DrawModel(Model2[55],55);
  DrawModel(Model[55],55);
  Konumlandir;
  glTranslated(25,0,-24); //**
  glScale(0.8, 1, 1);
  glRotate(70,0,1,0);//**
  KisininDisSekli(65);
  DrawModel(Model2[65],65);
  DrawModel(Model[65],65);


//ALT Disler
  KonumlandirA;
  glScale(1.2, 1, 1);
  glTranslated(-2.2,1,-3);//***
  glRotate(-6,0,1,0);//**
  KisininDisSekli(81);
  DrawModel(Model2[81],81);
  DrawModel(Model[81],81);
  KonumlandirA;
  glScale(1.2, 1, 1);
  glTranslated(2.2,1,-3);//***
  glRotate(6,0,1,0);//**
  KisininDisSekli(71);
  DrawModel(Model2[71],71);
  DrawModel(Model[71],71);



  KonumlandirA;
  glScale(1.1, 1, 1);
  glTranslated(-7.2,1,-5); //**
  glRotate(-30,0,1,0);   //**
  KisininDisSekli(82);
  DrawModel(Model2[82],82);
  DrawModel(Model[82],82);
  KonumlandirA;
  glScale(1.1, 1, 1);
  glTranslated(7.2,1,-5); //**
  glRotate(30,0,1,0);   //**
  KisininDisSekli(72);
  DrawModel(Model2[72],72);
  DrawModel(Model[72],72);

  KonumlandirA;
  glTranslated(-12.1,0,-8.8); //**
  glRotate(-40,0,1,0);//**
  KisininDisSekli(83);
  DrawModel(Model2[83],83);
  DrawModel(Model[83],83);
  KonumlandirA;
  glTranslated(12.1,0,-8.8); //**
  glRotate(40,0,1,0);//**
  KisininDisSekli(73);
  DrawModel(Model2[73],73);
  DrawModel(Model[73],73);

  KonumlandirA;
  glTranslated(-17.7,0,-13.4); //**
  glRotate(-60,0,1,0);//**
  KisininDisSekli(84);
  DrawModel(Model2[84],84);
  DrawModel(Model[84],84);
  KonumlandirA;
  glTranslated(17.7,0,-13.4); //**
  glRotate(60,0,1,0);//**
  KisininDisSekli(74);
  DrawModel(Model2[74],74);
  DrawModel(Model[74],74);

  KonumlandirA;
  glTranslated(-21.9,0,-22); //**
  glRotate(-70,0,1,0);//**
  KisininDisSekli(85);
  DrawModel(Model2[85],85);
  DrawModel(Model[85],85);
  KonumlandirA;
  glTranslated(21.9,0,-22); //**
  glRotate(70,0,1,0);//**
  KisininDisSekli(75);
  DrawModel(Model2[75],75);
  DrawModel(Model[75],75);

  Konumlandir;
  glScale(0.9, 1, 0.7);
  glRotate(180,1,0,0);
  glTranslated(0,12,4); //**
  DrawModel(Model[90],90);
  Konumlandir;
  glScale(0.9, 1, 0.7);
  glRotate(180,1,0,0);
  glTranslated(0,12,4); //**
  DrawModel(Model[91],91);

  KonumlandirA;
  glScale(0.85, 0.9, 0.7);
  glRotate(-90,1,0,0);
//  glRotate(180,0,1,0);
  glTranslated(0,12,0); //**
  DrawModel(Model[92],92);
  KonumlandirA;
  glScale(0.85, 0.9, 0.7);
  glRotate(-90,1,0,0);
//  glRotate(,0,1,0);
  glTranslated(0,12,0); //**
  DrawModel(Model[93],92);



  Lib_Tedavi_Form_Main.PageFlip;

End;

Begin

  Lib_Tedavi_Form_Main.DC:=ModelDC[ModelNo];
  Lib_Tedavi_Form_Main.RC:=ModelRC[ModelNo];
  Lib_Tedavi_Form_Main.Palette:=ModelPalette[ModelNo];
  Lib_Tedavi_Form_Main.MakeCurrent;

  glMatrixMode(GL_PROJECTION);        // Change Matrix Mode to Projection
  glLoadIdentity();
  EkranOrani:=Lib_Tedavi_Form_Main.PanelCeneYuvasi.Width/Lib_Tedavi_Form_Main.PanelCeneYuvasi.Height;
  if EkranOrani<1 then gluPerspective(35+(1/EkranOrani)*20, EkranOrani, 1, 1000);
  if EkranOrani>=1 then gluPerspective(55, EkranOrani, 1, 1000);

  // Do the perspective calculations. Last value = max clipping depth
  glMatrixMode(GL_MODELVIEW) ;         // Return to the modelview matrix
  glLoadIdentity();


  Konumlandir;
  glClearColor(0,0, 0, 1);
  glViewport(0, 0, Panel.Width, Panel.Height);
  glClear(GL_COLOR_BUFFER_BIT or GL_DEPTH_BUFFER_BIT);    // Clear The Screen And The Depth Buffer

  If Lib_Tedavi_Form_Main.Disler='S' Then Sut Else Daimi;


End;

Procedure PanoGoster(Panel : TPanel;ModelNo:Integer; XEkseni : Real; YEkseni:Real;
              XRef:Real;YRef:Real;ZRef:Real;AltAci:Real;UstAci : Real);
 Var
  Carpan : Integer;
  Aci : Real;


Procedure AltCeneAc;
Begin
  Aci:=8;
  If Lib_Tedavi_Form_Main.Disler='S' Then Aci:=Aci-6;
 // glTranslated(0,0,-44.5);
 // glTranslated(0,-Aci/1.8,0);
  glRotate(Aci,10,0,0);
 // glTranslated(0,0,44.5);
End;

Procedure UstCeneAc;
Begin
  Aci:=8;
  If Lib_Tedavi_Form_Main.Disler='S' Then Aci:=Aci-6;
//  glTranslated(0,0,-44.5);
 // glTranslated(0,Aci/2,0);
  glRotate(-Aci,10,0,0);
//  glTranslated(0,0,44.5);
End;

Procedure Dondur;
Begin
  glTranslated(0,0,0);
  glRotate(YEkseni,0,1,0);
  glRotate(XEkseni,1,0,0);
  glTranslated(0,0,0);
  glRotate(0,0,0,0);
End;

Procedure Konumlandir;
Begin
  glLoadIdentity();
  glTranslated(0,0,Zoom[ModelNo]);
  glScale(0.2, 0.45, 0.2);
  Dondur;
  glTranslated(0,11,0);
End;

Procedure KonumlandirA;
Begin
  glLoadIdentity();
  glTranslated(0,0,Zoom[ModelNo]);
  glScale(0.2, 0.45, 0.2);
  Dondur;
  glTranslated(0,-11,0);
End;

Procedure Daimi;
Begin
  Konumlandir;
  DrawModel(Model[5],5);
  glScale(0.9, 1, 1);
  glTranslated(-4.3,0,0);//***
  glRotate(1,0,1,0);//**
  DrawModel(Model2[11],11);
  DrawModel(Model[11],11);
  Konumlandir;
  DrawModel(Model[6],6);
  glScale(0.9, 1, 1);
  glTranslated(4.3,0,0);//***
  glRotate(1,0,1,0);//**
  DrawModel(Model2[21],21);
  DrawModel(Model[21],21);


  Konumlandir;
  glTranslated(-11,0,0); //**
  glRotate(1,0,1,0);//**
  DrawModel(Model2[12],12);
  DrawModel(Model[12],12);
  Konumlandir;
  glTranslated(11,0,0); //**
  glRotate(1,0,1,0);//**
  DrawModel(Model2[22],22);
  DrawModel(Model[22],22);

  KonumlandirA;
  glTranslated(-9,0,0); //**
  glRotate(1,0,1,0);//**
  DrawModel(Model2[42],42);
  DrawModel(Model[42],42);
  KonumlandirA;
  glTranslated(9,0,0); //**
  glRotate(1,0,1,0);//**
  DrawModel(Model2[32],32);
  DrawModel(Model[32],32);


  Konumlandir;
  glTranslated(-18,0,0); //**
  glRotate(1,0,1,0);//**
  DrawModel(Model2[13],13);
  DrawModel(Model[13],13);
  Konumlandir;
  glTranslated(18,0,0); //**
  glRotate(1,0,1,0);//**
  DrawModel(Model2[23],23);
  DrawModel(Model[23],23);

  KonumlandirA;
  glTranslated(-15.5,0,0); //**
  glRotate(1,0,1,0);//**
  DrawModel(Model2[43],43);
  DrawModel(Model[43],43);
  KonumlandirA;
  glTranslated(15.5,0,0); //**
  glRotate(1,0,1,0);//**
  DrawModel(Model2[33],33);
  DrawModel(Model[33],33);


  Konumlandir;
  glTranslated(-25,0,0); //**
  glRotate(1,0,1,0);//**
  DrawModel(Model2[14],14);
  DrawModel(Model[14],14);
  Konumlandir;
  glTranslated(25,0,0); //**
  glRotate(1,0,1,0);//**
  DrawModel(Model2[24],24);
  DrawModel(Model[24],24);

  KonumlandirA;
  glTranslated(-22.5,0,0); //**
  glRotate(1,0,1,0);//**
  DrawModel(Model2[44],44);
  DrawModel(Model[44],44);
  KonumlandirA;
  glTranslated(22.5,0,0); //**
  glRotate(1,0,1,0);//**
  DrawModel(Model2[34],34);
  DrawModel(Model[34],34);


  Konumlandir;
  glTranslated(-32,0,0); //**
  glRotate(1,0,1,0);//**
  DrawModel(Model2[15],15);
  DrawModel(Model[15],15);
  Konumlandir;
  glTranslated(32,0,0); //**
  glRotate(1,0,1,0);//**
  DrawModel(Model2[25],25);
  DrawModel(Model[25],25);

  KonumlandirA;
  glTranslated(-29,0,0); //**
  glRotate(1,0,1,0);//**
  DrawModel(Model2[45],45);
  DrawModel(Model[45],45);
  KonumlandirA;
  glTranslated(29,0,0); //**
  glRotate(1,0,1,0);//**
  DrawModel(Model2[35],35);
  DrawModel(Model[35],35);


  Konumlandir;
  glTranslated(-41,0,0); //**
  glRotate(1,0,1,0);//**
  DrawModel(Model2[16],16);
  DrawModel(Model[16],16);
  Konumlandir;
  glTranslated(41,0,0); //**
  glRotate(1,0,1,0);//**
  DrawModel(Model2[26],26);
  DrawModel(Model[26],26);


  KonumlandirA;
  glTranslated(-38,0,0); //**
  glRotate(1,0,1,0);//**
  DrawModel(Model2[46],46);
  DrawModel(Model[46],46);
  KonumlandirA;
  glTranslated(38,0,0); //**
  glRotate(1,0,1,0);//**
  DrawModel(Model2[36],36);
  DrawModel(Model[36],36);


  Konumlandir;
  glTranslated(-51,0,0); //**
  glRotate(1,0,1,0);//**
  DrawModel(Model2[17],17);
  DrawModel(Model[17],17);
  Konumlandir;
  glTranslated(51,0,0); //**
  glRotate(1,0,1,0);//**
  DrawModel(Model2[27],27);
  DrawModel(Model[27],27);

  KonumlandirA;
  glTranslated(-49,0,0); //**
  glRotate(1,0,1,0);//**
  DrawModel(Model2[47],47);
  DrawModel(Model[47],47);
  KonumlandirA;
  glTranslated(49,0,0); //**
  glRotate(1,0,1,0);//**
  DrawModel(Model2[37],37);
  DrawModel(Model[37],37);

  Konumlandir;
  glTranslated(-60,0,0); //**
  glRotate(1,0,1,0);//**
  DrawModel(Model2[18],18);
  DrawModel(Model[18],18);
  Konumlandir;
  glTranslated(60,0,0); //**
  glRotate(1,0,1,0);//**
  DrawModel(Model2[28],28);
  DrawModel(Model[28],28);

  KonumlandirA;
  glTranslated(-59,0,0); //**
  glRotate(1,0,1,0);//**
  DrawModel(Model2[48],48);
  DrawModel(Model[48],48);
  KonumlandirA;
  glTranslated(59,0,0); //**
  glRotate(1,0,1,0);//**
  DrawModel(Model2[38],38);
  DrawModel(Model[38],38);

  KonumlandirA;
  glScale(1.1, 1, 1);
  glTranslated(-2.6,0,0);//***
  glRotate(1,0,1,0);//**
  DrawModel(Model[7],7);
  DrawModel(Model2[41],41);
  DrawModel(Model[41],41);
  KonumlandirA;
  glScale(1.1, 1, 1);
  glTranslated(2.6,0,0);//***
  glRotate(1,0,1,0);//**
  DrawModel(Model[8],8);
  DrawModel(Model2[31],31);
  DrawModel(Model[31],31);

  Lib_Tedavi_Form_Main.PageFlip;

End;

Procedure Sut;
Begin
  Konumlandir;
  glScale(1.1, 1.1, 1);
  glTranslated(-3.6,0,0);//***
  glRotate(1,0,1,0);//**
  DrawModel(Model2[51],51);
  DrawModel(Model[51],51);
  Konumlandir;
  glScale(1.1, 1.1, 1);
  glTranslated(3.6,0,0);//***
  glRotate(1,0,1,0);//**
  DrawModel(Model2[61],61);
  DrawModel(Model[61],61);

  KonumlandirA;
  glTranslated(-2.6,0,0);//***
  glScale(1.2, 1.2, 1.2);
  glRotate(1,0,1,0);//**
  DrawModel(Model2[81],81);
  DrawModel(Model[81],81);
  KonumlandirA;
  glTranslated(2.6,0,0);//***
  glScale(1.2, 1.2, 1.2);
  glRotate(1,0,1,0);//**
  DrawModel(Model2[71],71);
  DrawModel(Model[71],71);

  Konumlandir;
  glTranslated(-11,0,0); //**
  glScale(1.1, 1, 1);
  glRotate(1,0,1,0);//**
  DrawModel(Model2[52],52);
  DrawModel(Model[52],52);
  Konumlandir;
  glTranslated(11,0,0); //**
  glScale(1.1, 1, 1);
  glRotate(1,0,1,0);//**
  DrawModel(Model2[62],62);
  DrawModel(Model[62],62);

  KonumlandirA;
  glTranslated(-8,0,0); //**
  glScale(1.2, 1.2, 1.2);
  glRotate(1,0,1,0);//**
  DrawModel(Model2[82],82);
  DrawModel(Model[82],82);
  KonumlandirA;
  glTranslated(8,0,0); //**
  glScale(1.2, 1.2, 1.2);
  glRotate(1,0,1,0);//**
  DrawModel(Model2[72],72);
  DrawModel(Model[72],72);


  Konumlandir;
  glTranslated(-17.8,0,0); //**
  glScale(1.2, 1, 1);
  glRotate(1,0,1,0);//**
  DrawModel(Model2[53],53);
  DrawModel(Model[53],53);
  Konumlandir;
  glTranslated(17.8,0,0); //**
  glScale(1.2, 1, 1);
  glRotate(1,0,1,0);//**
  DrawModel(Model2[63],63);
  DrawModel(Model[63],63);

  KonumlandirA;
  glTranslated(-14.5,1,0); //**
  glScale(1.5, 1.2, 1.2);
  glRotate(1,0,1,0);//**
  DrawModel(Model2[83],83);
  DrawModel(Model[83],83);
  KonumlandirA;
  glTranslated(14.5,1,0); //**
  glScale(1.5, 1.2, 1.2);
  glRotate(1,0,1,0);//**
  DrawModel(Model2[73],73);
  DrawModel(Model[73],73);


  Konumlandir;
  glTranslated(-26,0,0); //**
  glScale(1.1, 1.1, 1.1);
  glRotate(1,0,1,0);//**
  DrawModel(Model2[54],54);
  DrawModel(Model[54],54);
  Konumlandir;
  glTranslated(26,0,0); //**
  glScale(1.1, 1.1, 1.1);
  glRotate(1,0,1,0);//**
  DrawModel(Model2[64],64);
  DrawModel(Model[64],64);

  KonumlandirA;
  glTranslated(-22.5,-0.6,0); //**
  glScale(1.1, 1.1, 1.1);
  glRotate(1,0,1,0);//**
  DrawModel(Model2[84],84);
  DrawModel(Model[84],84);
  KonumlandirA;
  glTranslated(22.5,-0.6,0); //**
  glScale(1.1, 1.1, 1.1);
  glRotate(1,0,1,0);//**
  DrawModel(Model2[74],74);
  DrawModel(Model[74],74);


  Konumlandir;
  glTranslated(-35,0,0); //**
  glScale(0.9, 0.9, 0.9);
  glRotate(1,0,1,0);//**
  DrawModel(Model2[55],55);
  DrawModel(Model[55],55);
  Konumlandir;
  glTranslated(35,0,0); //**
  glScale(0.9, 0.9, 0.9);
  glRotate(1,0,1,0);//**
  DrawModel(Model2[65],65);
  DrawModel(Model[65],65);

  KonumlandirA;
  glTranslated(-33.6,0,0); //**
  glRotate(1,0,1,0);//**
  DrawModel(Model2[85],85);
  DrawModel(Model[85],85);
  KonumlandirA;
  glTranslated(33.6,0,0); //**
  glRotate(1,0,1,0);//**
  DrawModel(Model2[75],75);
  DrawModel(Model[75],75);

  Lib_Tedavi_Form_Main.PageFlip;

End;

Begin


  Lib_Tedavi_Form_Main.DC:=ModelDC[ModelNo];
  Lib_Tedavi_Form_Main.RC:=ModelRC[ModelNo];
  Lib_Tedavi_Form_Main.Palette:=ModelPalette[ModelNo];
  Lib_Tedavi_Form_Main.MakeCurrent;


  glMatrixMode(GL_PROJECTION);        // Change Matrix Mode to Projection
  glLoadIdentity();                   // Reset View
  gluPerspective(70, 1, 1, 1000);  // Do the perspective calculations. Last value = max clipping depth
  glMatrixMode(GL_MODELVIEW) ;         // Return to the modelview matrix
  glLoadIdentity();


  Konumlandir;
  glClearColor(0,0, 0, 1);
  glViewport(0, 0, Panel.Width, Panel.Height);
  glClear(GL_COLOR_BUFFER_BIT or GL_DEPTH_BUFFER_BIT);    // Clear The Screen And The Depth Buffer

   If Lib_Tedavi_Form_Main.Disler='S' Then Sut Else Daimi;

End;

Procedure DisGoster(Panel : TPanel;ModelNo : Integer; Guruplar : TGurup; GurupRenkleri : TGurupRengi; GurupAlphaBlendi : TGurupAlphaBlend; XEkseni : Real; YEkseni:Real;
              Boy:Integer;Genislik:Integer;XRef:Real;YRef:Real;ZRef:Real);
Begin


  Lib_Tedavi_Form_Main.DC:=ModelDC[ModelNo];
  Lib_Tedavi_Form_Main.RC:=ModelRC[ModelNo];
  Lib_Tedavi_Form_Main.Palette:=ModelPalette[ModelNo];
  Lib_Tedavi_Form_Main.MakeCurrent;

  glMatrixMode(GL_PROJECTION);        // Change Matrix Mode to Projection
  glLoadIdentity();                   // Reset View
  gluPerspective(70, Lib_Tedavi_Form_Main.PanelTekDisAyar.Width/Lib_Tedavi_Form_Main.PanelTekDisAyar.Height, 1, 1000);  // Do the perspective calculations. Last value = max clipping depth
  glMatrixMode(GL_MODELVIEW) ;         // Return to the modelview matrix
  glLoadIdentity();


  If ModelNo=2 Then glViewport(0, 0, Panel.Width, Panel.Height);
  glClearColor(0,0, 0, 0);
  glClear(GL_COLOR_BUFFER_BIT or GL_DEPTH_BUFFER_BIT);    // Clear The Screen And The Depth Buffer
  glLoadIdentity();
  If not (ModelNo=2) Then If Lib_Tedavi_Form_Main.Disler='S' Then ZRef:=ZRef+40;
  If not (ModelNo=2) Then If Lib_Tedavi_Form_Main.Disler='S' Then ModelNo:=Modelno+40;
  glTranslatef(XRef,YRef,zoom[ModelNo]);
  glScale(0.2, 0.2, 0.2);
  glRotate(YEkseni,0,1,0);
  glRotate(XEkseni,1,0,0);
  DrawModel(Model2[ModelNo],ModelNo);
  DrawModel(Model[ModelNo],ModelNo);

  Lib_Tedavi_Form_Main.PageFlip;
End;

Procedure DisleriGoster(ModelNo : Integer);
Var
  X,Y : Real;
Begin
    X:=-0;
    Y:=-1.2;
  //  If ModelNo = 1 Then CeneGoster(PanelCene,1,Gurup,GurupRengi,GurupAlphaBlend,Ax[1],Ay[1],PanelCene.Height,PanelCene.Height,0,0,zoom[1],0,0);
    If ModelNo = 2 Then
    Begin
     DisGoster(Lib_Tedavi_Form_Main.PanelTekDisAyar,2,Gurup,GurupRengi,GurupAlphaBlend,Ax[2],Ay[2],Lib_Tedavi_Form_Main.PanelTekDisAyar.Height,Lib_Tedavi_Form_Main.PanelTekDisAyar.Height,0,0,zoom[2]);
    End;

  {  If ModelNo = 18 Then DisGoster(Dis18,18,Gurup,GurupRengi,GurupAlphaBlend,Ax[18],Ay[18],DisKutuHeight,DisKutuWidth,X,Y,zoom[18]);
    If ModelNo = 17 Then DisGoster(Dis17,17,Gurup,GurupRengi,GurupAlphaBlend,Ax[17],Ay[17],DisKutuHeight,DisKutuWidth,X,Y,zoom[17]);
    If ModelNo = 16 Then DisGoster(Dis16,16,Gurup,GurupRengi,GurupAlphaBlend,Ax[16],Ay[16],DisKutuHeight,DisKutuWidth,X,Y,zoom[16]);
    If ModelNo = 15 Then DisGoster(Dis15,15,Gurup,GurupRengi,GurupAlphaBlend,Ax[15],Ay[15],DisKutuHeight,DisKutuWidth,X,Y,zoom[15]);
    If ModelNo = 14 Then DisGoster(Dis14,14,Gurup,GurupRengi,GurupAlphaBlend,Ax[14],Ay[14],DisKutuHeight,DisKutuWidth,X,Y,zoom[14]);
    If ModelNo = 13 Then DisGoster(Dis13,13,Gurup,GurupRengi,GurupAlphaBlend,Ax[13],Ay[13],DisKutuHeight,DisKutuWidth,X,Y,zoom[13]);
    If ModelNo = 12 Then DisGoster(Dis12,12,Gurup,GurupRengi,GurupAlphaBlend,Ax[12],Ay[12],DisKutuHeight,DisKutuWidth,X,Y,zoom[12]);
    If ModelNo = 11 Then DisGoster(Dis11,11,Gurup,GurupRengi,GurupAlphaBlend,Ax[11],Ay[11],DisKutuHeight,DisKutuWidth,X,Y,zoom[11]);

    If ModelNo = 28 Then DisGoster(Dis28,28,Gurup,GurupRengi,GurupAlphaBlend,Ax[28],Ay[28],DisKutuHeight,DisKutuWidth,X,Y,zoom[28]);
    If ModelNo = 27 Then DisGoster(Dis27,27,Gurup,GurupRengi,GurupAlphaBlend,Ax[27],Ay[27],DisKutuHeight,DisKutuWidth,X,Y,zoom[27]);
    If ModelNo = 26 Then DisGoster(Dis26,26,Gurup,GurupRengi,GurupAlphaBlend,Ax[26],Ay[26],DisKutuHeight,DisKutuWidth,X,Y,zoom[26]);
    If ModelNo = 25 Then DisGoster(Dis25,25,Gurup,GurupRengi,GurupAlphaBlend,Ax[25],Ay[25],DisKutuHeight,DisKutuWidth,X,Y,zoom[25]);
    If ModelNo = 24 Then DisGoster(Dis24,24,Gurup,GurupRengi,GurupAlphaBlend,Ax[24],Ay[24],DisKutuHeight,DisKutuWidth,X,Y,zoom[24]);
    If ModelNo = 23 Then DisGoster(Dis23,23,Gurup,GurupRengi,GurupAlphaBlend,Ax[23],Ay[23],DisKutuHeight,DisKutuWidth,X,Y,zoom[23]);
    If ModelNo = 22 Then DisGoster(Dis22,22,Gurup,GurupRengi,GurupAlphaBlend,Ax[22],Ay[22],DisKutuHeight,DisKutuWidth,X,Y,zoom[22]);
    If ModelNo = 21 Then DisGoster(Dis21,21,Gurup,GurupRengi,GurupAlphaBlend,Ax[21],Ay[21],DisKutuHeight,DisKutuWidth,X,Y,zoom[21]);

    X:=-0;
    Y:=1.2;

    If ModelNo = 38 Then DisGoster(Dis38,38,Gurup,GurupRengi,GurupAlphaBlend,Ax[38],Ay[38],DisKutuHeight,DisKutuWidth,X,Y,zoom[38]);
    If ModelNo = 37 Then DisGoster(Dis37,37,Gurup,GurupRengi,GurupAlphaBlend,Ax[37],Ay[37],DisKutuHeight,DisKutuWidth,X,Y,zoom[37]);
    If ModelNo = 36 Then DisGoster(Dis36,36,Gurup,GurupRengi,GurupAlphaBlend,Ax[36],Ay[36],DisKutuHeight,DisKutuWidth,X,Y,zoom[36]);
    If ModelNo = 35 Then DisGoster(Dis35,35,Gurup,GurupRengi,GurupAlphaBlend,Ax[35],Ay[35],DisKutuHeight,DisKutuWidth,X,Y,zoom[35]);
    If ModelNo = 34 Then DisGoster(Dis34,34,Gurup,GurupRengi,GurupAlphaBlend,Ax[34],Ay[34],DisKutuHeight,DisKutuWidth,X,Y,zoom[34]);
    If ModelNo = 33 Then DisGoster(Dis33,33,Gurup,GurupRengi,GurupAlphaBlend,Ax[33],Ay[33],DisKutuHeight,DisKutuWidth,X,Y,zoom[33]);
    If ModelNo = 32 Then DisGoster(Dis32,32,Gurup,GurupRengi,GurupAlphaBlend,Ax[32],Ay[32],DisKutuHeight,DisKutuWidth,X,Y,zoom[32]);
    If ModelNo = 31 Then DisGoster(Dis31,31,Gurup,GurupRengi,GurupAlphaBlend,Ax[31],Ay[31],DisKutuHeight,DisKutuWidth,X,Y,zoom[31]);

    If ModelNo = 48 Then DisGoster(Dis38,48,Gurup,GurupRengi,GurupAlphaBlend,Ax[48],Ay[48],DisKutuHeight,DisKutuWidth,X,Y,zoom[48]);
    If ModelNo = 47 Then DisGoster(Dis37,47,Gurup,GurupRengi,GurupAlphaBlend,Ax[47],Ay[47],DisKutuHeight,DisKutuWidth,X,Y,zoom[47]);
    If ModelNo = 46 Then DisGoster(Dis36,46,Gurup,GurupRengi,GurupAlphaBlend,Ax[46],Ay[46],DisKutuHeight,DisKutuWidth,X,Y,zoom[46]);
    If ModelNo = 45 Then DisGoster(Dis35,45,Gurup,GurupRengi,GurupAlphaBlend,Ax[45],Ay[45],DisKutuHeight,DisKutuWidth,X,Y,zoom[45]);
    If ModelNo = 44 Then DisGoster(Dis34,44,Gurup,GurupRengi,GurupAlphaBlend,Ax[44],Ay[44],DisKutuHeight,DisKutuWidth,X,Y,zoom[44]);
    If ModelNo = 43 Then DisGoster(Dis33,43,Gurup,GurupRengi,GurupAlphaBlend,Ax[43],Ay[43],DisKutuHeight,DisKutuWidth,X,Y,zoom[43]);
    If ModelNo = 42 Then DisGoster(Dis32,42,Gurup,GurupRengi,GurupAlphaBlend,Ax[42],Ay[42],DisKutuHeight,DisKutuWidth,X,Y,zoom[42]);
    If ModelNo = 41 Then DisGoster(Dis31,41,Gurup,GurupRengi,GurupAlphaBlend,Ax[41],Ay[41],DisKutuHeight,DisKutuWidth,X,Y,zoom[41]);
   }
End;

Procedure Model2Olustur(DisNo : Byte);
Var Sayac:Byte;
Begin
    Lib_Tedavi_Form_Main.DataSetDiagnoCad.Filter:='DISNO = '+Chr(39)+IntTostr(DisNo)+Chr(39);
    Lib_Tedavi_Form_Main.DataSetDiagnoCad.Filtered:=True;
    SecilenDis:=DisNo;
    Lib_Tedavi_Form_Main.AktifDisNo.Caption:='Diþ : '+IntToStr(DisNo);

    Model[2]:= Model[DisNo];
    Model2[2]:=Model2[DisNo];
    For Sayac:=1 To 100 Do
    Begin
       Gurup[2,Sayac]:=Gurup[DisNo,Sayac];
       GurupRengi[2,Sayac] := GurupRengi[DisNo,Sayac];
       GurupAlphaBlend[2,Sayac] := GurupAlphaBlend[DisNo,Sayac];
    End;
    DisleriGoster(2);


End;


Procedure SecilenDisiGoster;
Var Artis:Byte;
Begin
  Artis:=0;
  If Lib_Tedavi_Form_Main.Disler='S' Then Artis:=40;
  If Lib_Tedavi_Form_Main.R11.Checked Then Model2Olustur(11+Artis);
  If Lib_Tedavi_Form_Main.R12.Checked Then Model2Olustur(12+Artis);
  If Lib_Tedavi_Form_Main.R13.Checked Then Model2Olustur(13+Artis);
  If Lib_Tedavi_Form_Main.R14.Checked Then Model2Olustur(14+Artis);
  If Lib_Tedavi_Form_Main.R15.Checked Then Model2Olustur(15+Artis);
  If Lib_Tedavi_Form_Main.R16.Checked Then Model2Olustur(16+Artis);
  If Lib_Tedavi_Form_Main.R17.Checked Then Model2Olustur(17+Artis);
  If Lib_Tedavi_Form_Main.R18.Checked Then Model2Olustur(18+Artis);

  If Lib_Tedavi_Form_Main.R21.Checked Then Model2Olustur(21+Artis);
  If Lib_Tedavi_Form_Main.R22.Checked Then Model2Olustur(22+Artis);
  If Lib_Tedavi_Form_Main.R23.Checked Then Model2Olustur(23+Artis);
  If Lib_Tedavi_Form_Main.R24.Checked Then Model2Olustur(24+Artis);
  If Lib_Tedavi_Form_Main.R25.Checked Then Model2Olustur(25+Artis);
  If Lib_Tedavi_Form_Main.R26.Checked Then Model2Olustur(26+Artis);
  If Lib_Tedavi_Form_Main.R27.Checked Then Model2Olustur(27+Artis);
  If Lib_Tedavi_Form_Main.R28.Checked Then Model2Olustur(28+Artis);

  If Lib_Tedavi_Form_Main.R31.Checked Then Model2Olustur(31+Artis);
  If Lib_Tedavi_Form_Main.R32.Checked Then Model2Olustur(32+Artis);
  If Lib_Tedavi_Form_Main.R33.Checked Then Model2Olustur(33+Artis);
  If Lib_Tedavi_Form_Main.R34.Checked Then Model2Olustur(34+Artis);
  If Lib_Tedavi_Form_Main.R35.Checked Then Model2Olustur(35+Artis);
  If Lib_Tedavi_Form_Main.R36.Checked Then Model2Olustur(36+Artis);
  If Lib_Tedavi_Form_Main.R37.Checked Then Model2Olustur(37+Artis);
  If Lib_Tedavi_Form_Main.R38.Checked Then Model2Olustur(38+Artis);

  If Lib_Tedavi_Form_Main.R41.Checked Then Model2Olustur(41+Artis);
  If Lib_Tedavi_Form_Main.R42.Checked Then Model2Olustur(42+Artis);
  If Lib_Tedavi_Form_Main.R43.Checked Then Model2Olustur(43+Artis);
  If Lib_Tedavi_Form_Main.R44.Checked Then Model2Olustur(44+Artis);
  If Lib_Tedavi_Form_Main.R45.Checked Then Model2Olustur(45+Artis);
  If Lib_Tedavi_Form_Main.R46.Checked Then Model2Olustur(46+Artis);
  If Lib_Tedavi_Form_Main.R47.Checked Then Model2Olustur(47+Artis);
  If Lib_Tedavi_Form_Main.R48.Checked Then Model2Olustur(48+Artis);
  DisleriGoster(2);

End;

Procedure TumModelleriBas;
   Var Sayac : Byte;
Begin
  CeneGoster(Lib_Tedavi_Form_Main.PanelCene,1,Ax[1],Ay[1],0,0,zoom[1],AltAci,UstAci);
  PanoGoster(Lib_Tedavi_Form_Main.PanelPano,10,Ax[10],Ay[10],0,0,zoom[10],AltAci,UstAci);
  SecilenDisiGoster;
End;


Procedure DonusumleriSifirla;
Var
 sayac:Byte;
Begin

Donuyor:=False;
For Sayac:=1 To 100 Do
Begin
 Ax[Sayac]:=-0;
 Ay[Sayac]:=0;
 Zoom[Sayac]:=-4.8;
End;

zoom[55]:=-5.8;
zoom[65]:=-5.8;
zoom[75]:=-5.8;
zoom[85]:=-5.8;

zoom[51]:=-3.2;
zoom[52]:=-3.2;
zoom[53]:=-4;


zoom[61]:=-3.2;
zoom[62]:=-3.2;
zoom[63]:=-4;


zoom[71]:=-3.2;
zoom[72]:=-3.2;
zoom[73]:=-4;


zoom[81]:=-3.8;
zoom[82]:=-3.8;
zoom[83]:=-4;


Ax[1]:=0;
Ay[1]:=0;
Zoom[1]:=-20;

Ax[10]:=0;
Ay[10]:=0;
Zoom[10]:=-20.5;

Ax[2]:=0;
Ay[2]:=0;
Zoom[2]:=-5;

Ax[3]:=0;
Ay[3]:=0;
Zoom[3]:=-5;

Ax[4]:=0;
Ay[4]:=0;
Zoom[4]:=-11;


AltAci:=10;
UstAci:=10;

For Sayac:=1 To 100 Do
Begin

   KisiDisKonumX[Sayac]:=0;
   KisiDisKonumY[Sayac]:=0;
   KisiDisKonumZ[Sayac]:=0;

   KisiDisBoyutX[Sayac]:=1;
   KisiDisBoyutY[Sayac]:=1;
   KisiDisBoyutZ[Sayac]:=1;

   KisiDisDonX[Sayac]:=0;
   KisiDisDonY[Sayac]:=0;
   KisiDisDonZ[Sayac]:=0;
End;

//AktifDis
Lib_Tedavi_Form_Main.ComboSifirla;
Lib_Tedavi_Form_Main.R15.Checked:=True;
SecilenDis:=15;


End;

Procedure IdealAgziOlustur;
Var Sayac:Byte;
Begin
//Dis Konumlarini Sifirla
For Sayac:=1 To 100 Do
Begin
  KisiDisKonumX[Sayac]:=0;
  KisiDisKonumY[Sayac]:=0;
  KisiDisKonumZ[Sayac]:=0;

  KisiDisDonX[Sayac]:=0;
  KisiDisDonY[Sayac]:=0;
  KisiDisDonZ[Sayac]:=0;

  KisiDisBoyutX[Sayac]:=1;
  KisiDisBoyutY[Sayac]:=1;
  KisiDisBoyutZ[Sayac]:=1;
End;
end;


Procedure F2ModelleriniGoster;
Var a,b,c,d : Byte;

Begin

Lib_Tedavi_Form_Main.F2K.Canvas.Pen.Color:=ClWhite;
Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Color:=ClWhite;
Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Style:=BsSolid;
Lib_Tedavi_Form_Main.F2K.Canvas.Rectangle(0,0,Lib_Tedavi_Form_Main.F2K.Width,Lib_Tedavi_Form_Main.F2K.Height);


For a:=1 To 3 Do
Begin
   Lib_Tedavi_Form_Main.F2K.Canvas.Draw((a-1)*F2Weight,ustt,Lib_Tedavi_Form_Main.F2_3.Picture.Graphic);
   Lib_Tedavi_Form_Main.F2K.Canvas.Draw(F2Formw-(a)*F2Weight,ustt,Lib_Tedavi_Form_Main.F2_3.Picture.Graphic);
   Lib_Tedavi_Form_Main.F2K.Canvas.Draw((a-1)*F2Weight,AltT,Lib_Tedavi_Form_Main.F2_3T.Picture.Graphic);
   Lib_Tedavi_Form_Main.F2K.Canvas.Draw(F2Formw-(a)*F2Weight,AltT,Lib_Tedavi_Form_Main.F2_3T.Picture.Graphic);
End;

For a:=4 To 4 Do
Begin
   Lib_Tedavi_Form_Main.F2K.Canvas.Draw((a-1)*F2Weight,ustt,Lib_Tedavi_Form_Main.F2_1B.Picture.Graphic);
   Lib_Tedavi_Form_Main.F2K.Canvas.Draw(F2Formw-(a)*F2Weight,ustt,Lib_Tedavi_Form_Main.F2_1B.Picture.Graphic);
   Lib_Tedavi_Form_Main.F2K.Canvas.Draw((a-1)*F2Weight,AltT,Lib_Tedavi_Form_Main.F2_1T.Picture.Graphic);
   Lib_Tedavi_Form_Main.F2K.Canvas.Draw(F2Formw-(a)*F2Weight,AltT,Lib_Tedavi_Form_Main.F2_1T.Picture.Graphic);
End;

For a:=5 To 5 Do
Begin
   Lib_Tedavi_Form_Main.F2K.Canvas.Draw((a-1)*F2Weight,ustt,Lib_Tedavi_Form_Main.F2_2.Picture.Graphic);
   Lib_Tedavi_Form_Main.F2K.Canvas.Draw(F2Formw-(a)*F2Weight,ustt,Lib_Tedavi_Form_Main.F2_2.Picture.Graphic);
   Lib_Tedavi_Form_Main.F2K.Canvas.Draw((a-1)*F2Weight,AltT,Lib_Tedavi_Form_Main.F2_1T.Picture.Graphic);
   Lib_Tedavi_Form_Main.F2K.Canvas.Draw(F2Formw-(a)*F2Weight,AltT,Lib_Tedavi_Form_Main.F2_1T.Picture.Graphic);
End;

For a:=6 To 8 Do
Begin
   Lib_Tedavi_Form_Main.F2K.Canvas.Draw((a-1)*F2Weight,ustt,Lib_Tedavi_Form_Main.F2_1.Picture.Graphic);
   Lib_Tedavi_Form_Main.F2K.Canvas.Draw(F2Formw-(a)*F2Weight,ustt,Lib_Tedavi_Form_Main.F2_1.Picture.Graphic);
   Lib_Tedavi_Form_Main.F2K.Canvas.Draw((a-1)*F2Weight,AltT,Lib_Tedavi_Form_Main.F2_1T.Picture.Graphic);
   Lib_Tedavi_Form_Main.F2K.Canvas.Draw(F2Formw-(a)*F2Weight,AltT,Lib_Tedavi_Form_Main.F2_1T.Picture.Graphic);
End;

//F2ModelleriYerlestir;
End;

Procedure DefaultYap(DisNo:Byte);
Begin
   Gurup[DisNo,1]:='KOK';
   GurupRengi[DisNo,1].R:=0.9;
   GurupRengi[DisNo,1].G:=0.86;
   GurupRengi[DisNo,1].B:=0.65;
   GurupAlphaBlend[DisNo,1]:=False;

   Gurup[DisNo,2]:='MINE';
   GurupRengi[DisNo,2].R:=1;
   GurupRengi[DisNo,2].G:=1;
   GurupRengi[DisNo,2].B:=1;
   GurupAlphaBlend[DisNo,2]:=False;

   Gurup[DisNo,3]:='M';
   GurupRengi[DisNo,3].R:=1;
   GurupRengi[DisNo,3].G:=1;
   GurupRengi[DisNo,3].B:=1;
   GurupAlphaBlend[DisNo,3]:=False;

   Gurup[DisNo,4]:='O';
   GurupRengi[DisNo,4].R:=1;
   GurupRengi[DisNo,4].G:=1;
   GurupRengi[DisNo,4].B:=1;
   GurupAlphaBlend[DisNo,4]:=False;

   Gurup[DisNo,5]:='D';
   GurupRengi[DisNo,5].R:=1;
   GurupRengi[DisNo,5].G:=1;
   GurupRengi[DisNo,5].B:=1;
   GurupAlphaBlend[DisNo,5]:=False;

   Gurup[DisNo,6]:='B';
   GurupRengi[DisNo,6].R:=1;
   GurupRengi[DisNo,6].G:=1;
   GurupRengi[DisNo,6].B:=1;
   GurupAlphaBlend[DisNo,6]:=False;

   Gurup[DisNo,7]:='L';
   GurupRengi[DisNo,7].R:=1;
   GurupRengi[DisNo,7].G:=1;
   GurupRengi[DisNo,7].B:=1;
   GurupAlphaBlend[DisNo,7]:=False;

   Gurup[DisNo,8]:='V';
   GurupRengi[DisNo,8].R:=1;
   GurupRengi[DisNo,8].G:=1;
   GurupRengi[DisNo,8].B:=1;
   GurupAlphaBlend[DisNo,8]:=False;

   Gurup[DisNo,9]:='I';
   GurupRengi[DisNo,9].R:=1;
   GurupRengi[DisNo,9].G:=1;
   GurupRengi[DisNo,9].B:=1;
   GurupAlphaBlend[DisNo,9]:=False;

   Gurup[DisNo,10]:='F';
   GurupRengi[DisNo,10].R:=1;
   GurupRengi[DisNo,10].G:=1;
   GurupRengi[DisNo,10].B:=1;
   GurupAlphaBlend[DisNo,10]:=False;

   Gurup[DisNo,11]:='XIMPLANT';
   GurupRengi[DisNo,11].R:=1;
   GurupRengi[DisNo,11].G:=1;
   GurupRengi[DisNo,11].B:=1;
   GurupAlphaBlend[DisNo,11]:=False;

   Gurup[DisNo,12]:='XKANAL';
   GurupRengi[DisNo,12].R:=1;
   GurupRengi[DisNo,12].G:=0.2;
   GurupRengi[DisNo,12].B:=0.1;
   GurupAlphaBlend[DisNo,12]:=False;

   Gurup[DisNo,13]:='XPIN';
   GurupRengi[DisNo,13].R:=1;
   GurupRengi[DisNo,13].G:=1;
   GurupRengi[DisNo,13].B:=0.8;
   GurupAlphaBlend[DisNo,13]:=False;

   Gurup[DisNo,14]:='XBRAKET';
   GurupRengi[DisNo,14].R:=0.8;
   GurupRengi[DisNo,14].G:=0.8;
   GurupRengi[DisNo,14].B:=0.8;
   GurupAlphaBlend[DisNo,14]:=False;

   Gurup[DisNo,15]:='XCAMIONOMER';
   GurupRengi[DisNo,15].R:=1;
   GurupRengi[DisNo,15].G:=1;
   GurupRengi[DisNo,15].B:=0.7;

   Gurup[DisNo,16]:='YOKKoyma';
   Gurup[DisNo,17]:='YOKKoyma';


//Damak--------------------------
   If Lib_Tedavi_Form_Main.ComboUst.Checked Then Gurup[90,16]:='USTDAMAK' Else Gurup[90,16]:='XUSTDAMAK';
   If Lib_Tedavi_Form_Main.ComboUst.Checked Then Gurup[91,16]:='USTDAMAK' Else Gurup[91,16]:='XUSTDAMAK';
   If Lib_Tedavi_Form_Main.ComboAlt.Checked Then Gurup[92,17]:='ALTDAMAK' Else Gurup[92,17]:='XALTDAMAK';
   If Lib_Tedavi_Form_Main.ComboAlt.Checked Then Gurup[93,17]:='ALTDAMAK' Else Gurup[93,17]:='XALTDAMAK';


  If Lib_Tedavi_Form_Main.ComboTransp.Checked Then
  Begin
   GurupAlphaBlend[90,16]:=True;
   GurupAlphaBlend[91,16]:=True;
   GurupAlphaBlend[92,17]:=True;
   GurupAlphaBlend[93,17]:=True;
  End Else
  Begin
   GurupAlphaBlend[90,16]:=False;
   GurupAlphaBlend[91,16]:=False;
   GurupAlphaBlend[92,17]:=False;
   GurupAlphaBlend[93,17]:=False;
  End;
  
   GurupRengi[90,16].R:=0.9;
   GurupRengi[90,16].G:=0.3;
   GurupRengi[90,16].B:=0.3;
   GurupRengi[90,17].R:=0.9;
   GurupRengi[90,17].G:=0.3;
   GurupRengi[90,17].B:=0.3;

   GurupRengi[91,16].R:=0.9;
   GurupRengi[91,16].G:=0.3;
   GurupRengi[91,16].B:=0.3;
   GurupRengi[91,17].R:=0.9;
   GurupRengi[91,17].G:=0.3;
   GurupRengi[91,17].B:=0.3;

   GurupRengi[92,16].R:=0.9;
   GurupRengi[92,16].G:=0.3;
   GurupRengi[92,16].B:=0.3;
   GurupRengi[92,17].R:=0.9;
   GurupRengi[92,17].G:=0.3;
   GurupRengi[92,17].B:=0.3;

   GurupRengi[93,16].R:=0.9;
   GurupRengi[93,16].G:=0.3;
   GurupRengi[93,16].B:=0.3;
   GurupRengi[93,17].R:=0.9;
   GurupRengi[93,17].G:=0.3;
   GurupRengi[93,17].B:=0.3;

//Damak--------------------------end

   Gurup[DisNo,18]:='XPROTEZ';
   GurupRengi[DisNo,18].R:=1;
   GurupRengi[DisNo,18].G:=0.6;
   GurupRengi[DisNo,18].B:=0.55;
   GurupAlphaBlend[DisNo,18]:=False;

   Gurup[DisNo,19]:='XKROSE';
   GurupRengi[DisNo,19].R:=0.7;
   GurupRengi[DisNo,19].G:=0.7;
   GurupRengi[DisNo,19].B:=0.7;

   Gurup[DisNo,21]:='X';
   Gurup[DisNo,22]:='X';
   Gurup[DisNo,23]:='X';
   Gurup[DisNo,24]:='X';

   Gurup[DisNo,25]:='XDOKUM';
   GurupRengi[DisNo,25].R:=0.9;
   GurupRengi[DisNo,25].G:=0.9;
   GurupRengi[DisNo,25].B:=0.9;

   Gurup[DisNo,28]:='XKAPLAMA';
   Gurup[DisNo,29]:='XKOPRU';

   Gurup[DisNo,26]:='X';

   Gurup[DisNo,27]:='X';

   Gurup[DisNo,30]:='DISVAR';

   Gurup[DisNo,31]:='XAMALGAMDOLGU';
   GurupRengi[DisNo,31].R:=0.4;
   GurupRengi[DisNo,31].G:=0.4;
   GurupRengi[DisNo,31].B:=0.4;

   Gurup[DisNo,32]:='XKOMPOSITDOLGU';
   GurupRengi[DisNo,32].R:=0.8;
   GurupRengi[DisNo,32].G:=0.8;
   GurupRengi[DisNo,32].B:=0.4;

   Gurup[DisNo,33]:='XINLEYDOLGU';
   GurupRengi[DisNo,33].R:=0.7;
   GurupRengi[DisNo,33].G:=0.7;
   GurupRengi[DisNo,33].B:=0.9;

   Gurup[DisNo,34]:='AMPUTASYON_VITAL';
   GurupRengi[DisNo,34].R:=1;
   GurupRengi[DisNo,34].G:=0.2;
   GurupRengi[DisNo,34].B:=0.1;

   Gurup[DisNo,35]:='AMPUTASYON_MORTAL';
   GurupRengi[DisNo,35].R:=0.2;
   GurupRengi[DisNo,35].G:=1;
   GurupRengi[DisNo,35].B:=0.1;

   Gurup[DisNo,36]:='XM';
   Gurup[DisNo,37]:='XO';
   Gurup[DisNo,38]:='XD';
   Gurup[DisNo,39]:='XB';
   Gurup[DisNo,40]:='XL';

   Gurup[DisNo,41]:='XKIST';
   Gurup[DisNo,42]:='XKIST'; //Çünkü Kist Modeli Yok Onun Yerine 41 Numara Apse Olrak Deðiþiyor Ondan;
   GurupRengi[DisNo,41].R:=0.6;
   GurupRengi[DisNo,41].G:=0.6;
   GurupRengi[DisNo,41].B:=0.5;
   GurupAlphaBlend[DisNo,41]:=False;

   Gurup[DisNo,43]:='XABSE';
   GurupRengi[DisNo,43].R:=1;
   GurupRengi[DisNo,43].G:=0.8;
   GurupRengi[DisNo,43].B:=0;
   GurupAlphaBlend[DisNo,43]:=False;

   Gurup[DisNo,44]:='XCURUK';
   GurupRengi[DisNo,44].R:=0.8;
   GurupRengi[DisNo,44].G:=0.4;
   GurupRengi[DisNo,44].B:=0.4;
   GurupAlphaBlend[DisNo,44]:=False;

   Gurup[DisNo,45]:='XKOK';
   Gurup[DisNo,46]:='XKIRIK_SERVIKAL';
   Gurup[DisNo,47]:='XKIRIK_MESSIAL';
   Gurup[DisNo,48]:='XKIRIK_O';
   Gurup[DisNo,49]:='XKIRIK_DISTAL';
   Gurup[DisNo,50]:='XKIRIK_BUCCAL';

   Gurup[DisNo,51]:='XKIRIK_LINGUAL';


   Gurup[DisNo,52]:='XBLACKV_AMALGAM';
   GurupRengi[DisNo,52].R:=0.5;
   GurupRengi[DisNo,52].G:=0.5;
   GurupRengi[DisNo,52].B:=0.5;
   Gurup[DisNo,53]:='XBLACKV_CAM_IONOMER';
   GurupRengi[DisNo,53].R:=0.8;
   GurupRengi[DisNo,53].G:=0.8;
   GurupRengi[DisNo,53].B:=1;
   Gurup[DisNo,54]:='XBLACKV_KOMPOSIT';
   GurupRengi[DisNo,54].R:=0.8;
   GurupRengi[DisNo,54].G:=0.8;
   GurupRengi[DisNo,54].B:=0.5;


   Gurup[DisNo,80]:='XKURON_METAL';
   GurupRengi[DisNo,80].R:=0.7;
   GurupRengi[DisNo,80].G:=0.7;
   GurupRengi[DisNo,80].B:=0.7;
   Gurup[DisNo,81]:='XKURON_SERAMIK';
   GurupRengi[DisNo,81].R:=0.6;
   GurupRengi[DisNo,81].G:=0.6;
   GurupRengi[DisNo,81].B:=0.9;
   Gurup[DisNo,82]:='XKURON_AKRILIK';
   GurupRengi[DisNo,82].R:=0.9;
   GurupRengi[DisNo,82].G:=0.7;
   GurupRengi[DisNo,82].B:=0.7;

   Gurup[5,DisNo]:='YOK';
   Gurup[95,DisNo]:='YOK';
   Gurup[6,DisNo]:='YOK';
   Gurup[96,DisNo]:='YOK';
   Gurup[7,DisNo]:='YOK';
   Gurup[97,DisNo]:='YOK';
   Gurup[8,DisNo]:='YOK';
   Gurup[98,DisNo]:='YOK';



 End;


Procedure ModeliZekaliYerlestir(ModelAdi : String;Sayac : Byte);
 Var
  j,T,a,e,f:Byte;
  GeciciRenk:TGeciciRenk;
  BOLGE : String;
Begin
     Try
          If ModelAdi='DISYOK' Then
          Begin
           DefaultYap(Sayac);
           Gurup[Sayac,30]:='DISYOK';
           Gurup[Sayac,1]:='KOKYOK';
           //Exit;
          end;
          {-------------------------------------------------------------------------------------------------}
          If ModelAdi='IMPLANT' Then
          Begin
           If (Gurup[Sayac,29]<>'KOPRU') and (Gurup[Sayac,28]<>'KAPLAMA') Then
           For T:=1 To 100 Do Gurup[Sayac,T]:='YOK' else For T:=11 To 100 Do Gurup[Sayac,T]:='YOK';
           Gurup[Sayac,11]:='IMPLANT';
           Gurup[Sayac,1]:='KOKYOK';
          End;
          {-------------------------------------------------------------------------------------------------}
          If ModelAdi='KURON_AKRILIK' Then
          Begin
           Gurup[Sayac,2]:='MINE';
           Gurup[Sayac,3]:='M';
           Gurup[Sayac,4]:='O';
           Gurup[Sayac,5]:='D';
           Gurup[Sayac,6]:='B';
           Gurup[Sayac,7]:='L';
           Gurup[Sayac,8]:='V';
           Gurup[Sayac,9]:='I';
           Gurup[Sayac,10]:='F';
           Gurup[Sayac,30]:='DISVAR';
           For a:=2 To 10 Do
           Begin
              GurupRengi[Sayac,a].R:=GurupRengi[Sayac,82].R;
              GurupRengi[Sayac,a].G:=GurupRengi[Sayac,82].G;
              GurupRengi[Sayac,a].B:=GurupRengi[Sayac,82].B;
              Gurup[Sayac,28]:='KAPLAMA';
              Gurup[Sayac,82]:='KURON_AKRILIK';
           End;
          End;
          {-------------------------------------------------------------------------------------------------}
          If ModelAdi='KURON_METAL' Then
          Begin
           Gurup[Sayac,2]:='MINE';
           Gurup[Sayac,3]:='M';
           Gurup[Sayac,4]:='O';
           Gurup[Sayac,5]:='D';
           Gurup[Sayac,6]:='B';
           Gurup[Sayac,7]:='L';
           Gurup[Sayac,8]:='V';
           Gurup[Sayac,9]:='I';
           Gurup[Sayac,10]:='F';
           Gurup[Sayac,30]:='DISVAR';
           For a:=2 To 10 Do
           Begin
              GurupRengi[Sayac,a].R:=GurupRengi[Sayac,80].R;
              GurupRengi[Sayac,a].G:=GurupRengi[Sayac,80].G;
              GurupRengi[Sayac,a].B:=GurupRengi[Sayac,80].B;
              Gurup[Sayac,28]:='KAPLAMA';
              Gurup[Sayac,80]:='KURON_METAL';
           End;
          end;
          {-------------------------------------------------------------------------------------------------}
          If ModelAdi='KURON_SERAMIK' Then
          Begin
           Gurup[Sayac,2]:='MINE';
           Gurup[Sayac,3]:='M';
           Gurup[Sayac,4]:='O';
           Gurup[Sayac,5]:='D';
           Gurup[Sayac,6]:='B';
           Gurup[Sayac,7]:='L';
           Gurup[Sayac,8]:='V';
           Gurup[Sayac,9]:='I';
           Gurup[Sayac,10]:='F';
           Gurup[Sayac,30]:='DISVAR';
           For a:=2 To 10 Do
           Begin
              GurupRengi[Sayac,a].R:=GurupRengi[Sayac,81].R;
              GurupRengi[Sayac,a].G:=GurupRengi[Sayac,81].G;
              GurupRengi[Sayac,a].B:=GurupRengi[Sayac,81].B;
              Gurup[Sayac,28]:='KAPLAMA';
              Gurup[Sayac,81]:='KURON_SERAMIK';
           End;
          End;
          {-------------------------------------------------------------------------------------------------}
          If ModelAdi='KOPRU' Then
          Begin
           Gurup[Sayac,2]:='MINE';
           Gurup[Sayac,3]:='M';
           Gurup[Sayac,4]:='O';
           Gurup[Sayac,5]:='D';
           Gurup[Sayac,6]:='B';
           Gurup[Sayac,7]:='L';
           Gurup[Sayac,8]:='V';
           Gurup[Sayac,9]:='I';
           Gurup[Sayac,10]:='F';
           Gurup[Sayac,30]:='DISVAR';
           For a:=2 To 10 Do
           Begin
              GurupRengi[Sayac,a].R:=0.7;
              GurupRengi[Sayac,a].G:=0.7;
              GurupRengi[Sayac,a].B:=1;
              Gurup[Sayac,29]:='KOPRU';
              Gurup[Sayac,28]:='KAPLAMA';
           End;
          End;
          {-------------------------------------------------------------------------------------------------}
          If Copy(ModelAdi,1,6)='PROTEZ'  Then
          Begin
           Gurup[Sayac,2]:='MINE';
           GurupRengi[Sayac,2].R:=1;
           GurupRengi[Sayac,2].G:=1;
           GurupRengi[Sayac,2].B:=1;
           GurupAlphaBlend[Sayac,2]:=False;

           Gurup[Sayac,3]:='M';
           GurupRengi[Sayac,3].R:=1;
           GurupRengi[Sayac,3].G:=1;
           GurupRengi[Sayac,3].B:=1;
           GurupAlphaBlend[Sayac,3]:=False;

           Gurup[Sayac,4]:='O';
           GurupRengi[Sayac,4].R:=1;
           GurupRengi[Sayac,4].G:=1;
           GurupRengi[Sayac,4].B:=1;
           GurupAlphaBlend[Sayac,4]:=False;

           Gurup[Sayac,5]:='D';
           GurupRengi[Sayac,5].R:=1;
           GurupRengi[Sayac,5].G:=1;
           GurupRengi[Sayac,5].B:=1;
           GurupAlphaBlend[Sayac,5]:=False;

           Gurup[Sayac,6]:='B';
           GurupRengi[Sayac,6].R:=1;
           GurupRengi[Sayac,6].G:=1;
           GurupRengi[Sayac,6].B:=1;
           GurupAlphaBlend[Sayac,6]:=False;

           Gurup[Sayac,7]:='L';
           GurupRengi[Sayac,7].R:=1;
           GurupRengi[Sayac,7].G:=1;
           GurupRengi[Sayac,7].B:=1;
           GurupAlphaBlend[Sayac,7]:=False;

           Gurup[Sayac,8]:='V';
           GurupRengi[Sayac,8].R:=1;
           GurupRengi[Sayac,8].G:=1;
           GurupRengi[Sayac,8].B:=1;
           GurupAlphaBlend[Sayac,8]:=False;

           Gurup[Sayac,9]:='I';
           GurupRengi[Sayac,9].R:=1;
           GurupRengi[Sayac,9].G:=1;
           GurupRengi[Sayac,9].B:=1;
           GurupAlphaBlend[Sayac,9]:=False;

           Gurup[Sayac,10]:='F';
           GurupRengi[Sayac,10].R:=1;
           GurupRengi[Sayac,10].G:=1;
           GurupRengi[Sayac,10].B:=1;
           GurupAlphaBlend[Sayac,10]:=False;

           Gurup[Sayac,30]:='DISVAR';
           Gurup[Sayac,18]:='PROTEZ';
           Gurup[Sayac,28]:='KAPLAMA';
           Gurup[Sayac,1]:='KOKYOK';
           e:=0;
           If (Sayac>=11) and (Sayac<=18) Then
           Begin
             e:=0;
             Gurup[5,Sayac]:='PR'+IntToStr(Sayac-e);
             GurupRengi[5,Sayac].R:=GurupRengi[Sayac,18].R;
             GurupRengi[5,Sayac].G:=GurupRengi[Sayac,18].G;
             GurupRengi[5,Sayac].B:=GurupRengi[Sayac,18].B;

             Gurup[95,Sayac]:='PR'+IntToStr(Sayac-e);
             GurupRengi[95,Sayac].R:=GurupRengi[Sayac,18].R;
             GurupRengi[95,Sayac].G:=GurupRengi[Sayac,18].G;
             GurupRengi[95,Sayac].B:=GurupRengi[Sayac,18].B;
           End;

           If (Sayac>=21) and (Sayac<=28) Then
           Begin
             e:=10;
             Gurup[6,Sayac]:='PR'+IntToStr(Sayac-e);
             GurupRengi[6,Sayac].R:=GurupRengi[Sayac,18].R;
             GurupRengi[6,Sayac].G:=GurupRengi[Sayac,18].G;
             GurupRengi[6,Sayac].B:=GurupRengi[Sayac,18].B;

             Gurup[96,Sayac-e]:='PR'+IntToStr(Sayac-e);
             GurupRengi[96,Sayac-e].R:=GurupRengi[Sayac,18].R;
             GurupRengi[96,Sayac-e].G:=GurupRengi[Sayac,18].G;
             GurupRengi[96,Sayac-e].B:=GurupRengi[Sayac,18].B;
           End;

           If (Sayac>=31) and (Sayac<=38) Then
           Begin
             e:=0;
             Gurup[7,Sayac-e-20]:='PR'+IntToStr(Sayac-e);
             GurupRengi[7,Sayac-e-20].R:=GurupRengi[Sayac,18].R;
             GurupRengi[7,Sayac-e-20].G:=GurupRengi[Sayac,18].G;
             GurupRengi[7,Sayac-e-20].B:=GurupRengi[Sayac,18].B;

             Gurup[97,Sayac-e-20]:='PR'+IntToStr(Sayac-e);
             GurupRengi[97,Sayac-e-20].R:=GurupRengi[Sayac,18].R;
             GurupRengi[97,Sayac-e-20].G:=GurupRengi[Sayac,18].G;
             GurupRengi[97,Sayac-e-20].B:=GurupRengi[Sayac,18].B;
           End;

           If (Sayac>=41) and (Sayac<=48) Then
           Begin
             e:=10;
             Gurup[8,Sayac-e-30]:='PR'+IntToStr(Sayac-e);
             GurupRengi[8,Sayac-e-30].R:=GurupRengi[Sayac,18].R;
             GurupRengi[8,Sayac-e-30].G:=GurupRengi[Sayac,18].G;
             GurupRengi[8,Sayac-e-30].B:=GurupRengi[Sayac,18].B;

             Gurup[98,Sayac-e-30]:='PR'+IntToStr(Sayac-e);
             GurupRengi[98,Sayac-e-30].R:=GurupRengi[Sayac,18].R;
             GurupRengi[98,Sayac-e-30].G:=GurupRengi[Sayac,18].G;
             GurupRengi[98,Sayac-e-30].B:=GurupRengi[Sayac,18].B;
           End;  
          End;
          {-------------------------------------------------------------------------------------------------}
          If ModelAdi='KANAL' Then
          Begin
            if Gurup[Sayac,11]='IMPLANT' then Exit;
            If Gurup[Sayac,1]='KOKYOK' Then Exit;
            Gurup[Sayac,12]:='KANAL';
            GurupAlphaBlend[Sayac,1]:=True;
            GurupRengi[Sayac,1].R:=0.84;
            GurupRengi[Sayac,1].G:=0.84;
            GurupRengi[Sayac,1].B:=0.6;
          End;
          {-------------------------------------------------------------------------------------------------}
          If ModelAdi='AMPUTASYON_VITAL' Then
          Begin
            if Gurup[Sayac,11]='IMPLANT' then Exit;
            If Gurup[Sayac,1]='KOKYOK' Then Exit;
            Gurup[Sayac,34]:='AMPUTASYON';
            GurupAlphaBlend[Sayac,1]:=True;
            GurupRengi[Sayac,1].R:=0.84;
            GurupRengi[Sayac,1].G:=0.84;
            GurupRengi[Sayac,1].B:=0.6;
          End;
          {-------------------------------------------------------------------------------------------------}
          If ModelAdi='AMPUTASYON_MORTAL' Then
          Begin
            if Gurup[Sayac,11]='IMPLANT' then Exit;
            If Gurup[Sayac,1]='KOKYOK' Then Exit;
            Gurup[Sayac,35]:='AMPUTASYON';
            GurupAlphaBlend[Sayac,1]:=True;
            GurupRengi[Sayac,1].R:=0.84;
            GurupRengi[Sayac,1].G:=0.84;
            GurupRengi[Sayac,1].B:=0.6;
          End;
          {-------------------------------------------------------------------------------------------------}
          If ModelAdi='PIN' Then
          Begin
            if Gurup[Sayac,11]='IMPLANT' then Exit;
            If Gurup[Sayac,1]='KOKYOK' Then Exit;
            Gurup[Sayac,13]:='PIN';
            GurupAlphaBlend[Sayac,1]:=True;
            GurupRengi[Sayac,1].R:=0.84;
            GurupRengi[Sayac,1].G:=0.84;
            GurupRengi[Sayac,1].B:=0.6;
          End;
          {-------------------------------------------------------------------------------------------------}
          If ModelAdi='KIRIK_SERVIKAL' Then
          Begin
           If Gurup[Sayac,28]='KAPLAMA' Then Exit;
           For f:=2 To 10 Do Gurup[Sayac,f]:='Yok';
           Gurup[Sayac,46]:='KIRIK_SERVIKAL';
          End;
          If ModelAdi='KIRIK_MESSIAL' Then
          Begin
           If Gurup[Sayac,28]='KAPLAMA' Then Exit;
           Gurup[Sayac,3]:='MYok';
           Gurup[Sayac,47]:='KIRIK_MESSIAL';
          End;
          If ModelAdi='KIRIK_O' Then
          Begin
           If Gurup[Sayac,28]='KAPLAMA' Then Exit;
           Gurup[Sayac,4]:='Yok';
           Gurup[Sayac,9]:='Yok';
           Gurup[Sayac,48]:='KIRIK_O';
          End;
          If ModelAdi='KIRIK_DISTAL' Then
          Begin
           If Gurup[Sayac,28]='KAPLAMA' Then Exit;
           Gurup[Sayac,5]:='DYOK';
           Gurup[Sayac,49]:='KIRIK_DISTAL';
          End;
          If ModelAdi='KIRIK_BUCCAL' Then
          Begin
           If Gurup[Sayac,28]='KAPLAMA' Then Exit;
           Gurup[Sayac,6]:='Yok';
           Gurup[Sayac,50]:='KIRIK_BUCCAL';
          End;
          If ModelAdi='KIRIK_LINGUAL' Then
          Begin
           If Gurup[Sayac,28]='KAPLAMA' Then Exit;
           Gurup[Sayac,7]:='Yok';
           Gurup[Sayac,51]:='KIRIK_LINGUAL';
          End;
          {-------------------------------------------------------------------------------------------------}
          If ModelAdi='BRAKET' Then
          Begin
            Gurup[Sayac,14]:='BRAKET';
          End;
          If ModelAdi='BRAKETCIKART' Then
          Begin
            Gurup[Sayac,14]:='XBRAKET';
          End;
          {-------------------------------------------------------------------------------------------------}
          If ModelAdi='KROSE' Then
          Begin
           Gurup[Sayac,19]:='KROSE';
          End;
          {-------------------------------------------------------------------------------------------------}
          If ModelAdi='DOKUM' Then
          Begin
           If Gurup[Sayac,28]='KAPLAMA' Then Exit; 
           For T:=1 To 100 Do Gurup[Sayac,T]:='YOK';
           Gurup[Sayac,1]:='KOK';
           Gurup[Sayac,25]:='DOKUM';
          End;
          {-------------------------------------------------------------------------------------------------}
          If ModelAdi='KIST' Then
          Begin
           Gurup[Sayac,41]:='APSE';
           Gurup[Sayac,42]:='KIST';
          End;
          {-------------------------------------------------------------------------------------------------}
          If ModelAdi='APSE' Then
          Begin
           Gurup[Sayac,43]:='APSE';
          End;
          {-------------------------------------------------------------------------------------------------}
          If ModelAdi='KOK' Then
          Begin
           if Gurup[Sayac,11]='IMPLANT' then Exit;
           If Gurup[Sayac,1]='KOKYOK' Then Exit;
           For f:=2 To 10 Do Gurup[Sayac,f]:='Yok';
           Gurup[Sayac,45]:='KOK';
          End;
          {-------------------------------------------------------------------------------------------------}
          If (Lib_Tedavi_Form_Main.DataSetModel.FieldByName('MODELADI').AsString='AMALGAMDOLGU') Or
             (Lib_Tedavi_Form_Main.DataSetModel.FieldByName('MODELADI').AsString='KOMPOSITDOLGU') or
             (Lib_Tedavi_Form_Main.DataSetModel.FieldByName('MODELADI').AsString='INLEYDOLGU') or
             (Lib_Tedavi_Form_Main.DataSetModel.FieldByName('MODELADI').AsString='CAMIONOMER') or
             (Lib_Tedavi_Form_Main.DataSetModel.FieldByName('MODELADI').AsString='CURUK') Then
          Begin
           If Gurup[Sayac,28]='KAPLAMA' Then Exit;
           Bolge := Lib_Tedavi_Form_Main.DataSetModel.FieldByName('YAPILANBOLGE').AsString;
           If (Lib_Tedavi_Form_Main.DataSetModel.FieldByName('MODELADI').AsString='AMALGAMDOLGU') Then
           Begin
              Gurup[Sayac,31]:='AMALGAMDOLGU';
              GeciciRenk.R:=GurupRengi[Sayac,31].R;
              GeciciRenk.G:=GurupRengi[Sayac,31].G;
              GeciciRenk.B:=GurupRengi[Sayac,31].B;
           End;
           If (Lib_Tedavi_Form_Main.DataSetModel.FieldByName('MODELADI').AsString='KOMPOSITDOLGU') Then
           Begin
              Gurup[Sayac,32]:='KOMPOSITDOLGU';
              GeciciRenk.R:=GurupRengi[Sayac,32].R;
              GeciciRenk.G:=GurupRengi[Sayac,32].G;
              GeciciRenk.B:=GurupRengi[Sayac,32].B;
           End;
           If (Lib_Tedavi_Form_Main.DataSetModel.FieldByName('MODELADI').AsString='INLEYDOLGU') Then
           Begin
              Gurup[Sayac,33]:='INLEYDOLGU';
              GeciciRenk.R:=GurupRengi[Sayac,33].R;
              GeciciRenk.G:=GurupRengi[Sayac,33].G;
              GeciciRenk.B:=GurupRengi[Sayac,33].B;
           End;
           If (Lib_Tedavi_Form_Main.DataSetModel.FieldByName('MODELADI').AsString='CAMIONOMER') Then
           Begin
              Gurup[Sayac,15]:='CAMIONOMER';
              GeciciRenk.R:=GurupRengi[Sayac,15].R;
              GeciciRenk.G:=GurupRengi[Sayac,15].G;
              GeciciRenk.B:=GurupRengi[Sayac,15].B;
           End;
           If (Lib_Tedavi_Form_Main.DataSetModel.FieldByName('MODELADI').AsString='CURUK') Then
           Begin
              Gurup[Sayac,44]:='CURUK';
              GeciciRenk.R:=GurupRengi[Sayac,44].R;
              GeciciRenk.G:=GurupRengi[Sayac,44].G;
              GeciciRenk.B:=GurupRengi[Sayac,44].B;
           End;
           For j:=1 To 10 Do
           Begin
              If (Copy(Bolge,j,1)='M') Then
              Begin
                 Gurup[Sayac,36]:='M';
                 Gurup[Sayac,3]:='M';
                 GurupRengi[Sayac,3].R:=GeciciRenk.R;
                 GurupRengi[Sayac,3].G:=GeciciRenk.G;
                 GurupRengi[Sayac,3].B:=GeciciRenk.B;
              End;
              If (Copy(Bolge,j,1)='O') Then
              Begin
                 Gurup[Sayac,37]:='O';
                 Gurup[Sayac,4]:='O';
                 Gurup[Sayac,9]:='I';
                 GurupRengi[Sayac,4].R:=GeciciRenk.R;
                 GurupRengi[Sayac,4].G:=GeciciRenk.G;
                 GurupRengi[Sayac,4].B:=GeciciRenk.B;
                 GurupRengi[Sayac,9].R:=GeciciRenk.R;
                 GurupRengi[Sayac,9].G:=GeciciRenk.G;
                 GurupRengi[Sayac,9].B:=GeciciRenk.B;
              End;
              If (Copy(Bolge,j,1)='D') Then
              Begin
                 Gurup[Sayac,38]:='D';
                 Gurup[Sayac,5]:='D';
                 GurupRengi[Sayac,5].R:=GeciciRenk.R;
                 GurupRengi[Sayac,5].G:=GeciciRenk.G;
                 GurupRengi[Sayac,5].B:=GeciciRenk.B;
              End;
              If (Copy(Bolge,j,1)='B') Then
              Begin
                 Gurup[Sayac,39]:='B';
                 Gurup[Sayac,6]:='B';
                 GurupRengi[Sayac,6].R:=GeciciRenk.R;
                 GurupRengi[Sayac,6].G:=GeciciRenk.G;
                 GurupRengi[Sayac,6].B:=GeciciRenk.B;
              End;
              If (Copy(Bolge,j,1)='L') Then
              Begin
                 Gurup[Sayac,40]:='L';
                 Gurup[Sayac,7]:='L';
                 GurupRengi[Sayac,7].R:=GeciciRenk.R;
                 GurupRengi[Sayac,7].G:=GeciciRenk.G;
                 GurupRengi[Sayac,7].B:=GeciciRenk.B;

              End;
           End;
          End;
          {-------------------------------------------------------------------------------------------------}
          If Lib_Tedavi_Form_Main.DataSetModel.FieldByName('MODELADI').AsString='BLACKV_AMALGAM' Then
          Begin
            If Gurup[Sayac,28]='KAPLAMA' Then Exit;
            Gurup[Sayac,52]:='BLACKV_AMALGAM';
            Gurup[Sayac,8]:='V';
            GurupRengi[Sayac,8].R:=GurupRengi[Sayac,52].R;
            GurupRengi[Sayac,8].G:=GurupRengi[Sayac,52].G;
            GurupRengi[Sayac,8].B:=GurupRengi[Sayac,52].B;
          End;
          {-------------------------------------------------------------------------------------------------}
          If Lib_Tedavi_Form_Main.DataSetModel.FieldByName('MODELADI').AsString='BLACKV_CAM_IONOMER' Then
          Begin
            If Gurup[Sayac,28]='KAPLAMA' Then Exit;
            Gurup[Sayac,53]:='BLACKV_CAM_IONOMER';
            Gurup[Sayac,8]:='V';
            GurupRengi[Sayac,8].R:=GurupRengi[Sayac,53].R;
            GurupRengi[Sayac,8].G:=GurupRengi[Sayac,53].G;
            GurupRengi[Sayac,8].B:=GurupRengi[Sayac,53].B;
          End;
          {-------------------------------------------------------------------------------------------------}
          If Lib_Tedavi_Form_Main.DataSetModel.FieldByName('MODELADI').AsString='BLACKV_KOMPOSIT' Then
          Begin
            If Gurup[Sayac,28]='KAPLAMA' Then Exit;
            Gurup[Sayac,54]:='BLACKV_KOMPOSIT';
            Gurup[Sayac,8]:='V';
            GurupRengi[Sayac,8].R:=GurupRengi[Sayac,54].R;
            GurupRengi[Sayac,8].G:=GurupRengi[Sayac,54].G;
            GurupRengi[Sayac,8].B:=GurupRengi[Sayac,54].B;
          End;
          {-------------------------------------------------------------------------------------------------}
     Except
     end;
End;

Procedure F2ModellleriYerlestir(DisNo:Byte);
Var T:Byte;
X,Y,b,c:Integer;

a,d : Byte;
St:String;
Artis:Byte;
TextW : Integer;

Function KokSayisi:Byte;
Begin
   KokSayisi:=1;
   If DisNo = 18 Then KokSayisi:=3;
   If DisNo = 17 Then KokSayisi:=3;
   If DisNo = 16 Then KokSayisi:=3;
   If DisNo = 15 Then KokSayisi:=1;
   If DisNo = 14 Then KokSayisi:=2;

   If DisNo = 28 Then KokSayisi:=3;
   If DisNo = 27 Then KokSayisi:=3;
   If DisNo = 26 Then KokSayisi:=3;
   If DisNo = 25 Then KokSayisi:=1;
   If DisNo = 24 Then KokSayisi:=2;

   If DisNo = 48 Then KokSayisi:=2;
   If DisNo = 47 Then KokSayisi:=2;
   If DisNo = 46 Then KokSayisi:=2;


   If DisNo = 38 Then KokSayisi:=2;
   If DisNo = 37 Then KokSayisi:=2;
   If DisNo = 36 Then KokSayisi:=2;

End;

Begin


   If (DisNo>=11) And (DisNo<=18) Then
   Begin
      X:=(18-Disno)*F2Weight;
      Y:=UstT+F2Height;
      b:=-1;
      c:=1;
   End;
   If(DisNo>=21) And (DisNo<=28) Then
   Begin
      X:=F2Formw-(29-Disno)*F2Weight+41;
      Y:=UstT+F2Height;
      b:=-1;
      c:=-1;
   End;
   If (DisNo>=31) And (DisNo<=38) Then
   Begin
      X:=F2Formw-(39-Disno)*F2Weight+41;
      Y:=AltT;
      b:=1;
      c:=-1;
   End;
   If (DisNo>=41) And (DisNo<=48) Then
   Begin
      X:=(48-Disno)*F2Weight;
      Y:=AltT;
      b:=1;
      c:=1;
   End;

  // If Gurup[DisNo,45]:='XKOK' Then

   If Gurup[DisNo,46]='KIRIK_SERVIKAL' Then
   Begin
       Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Color:=ClGray;
       Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Style:=bsDiagCross;
       Lib_Tedavi_Form_Main.F2K.Canvas.FloodFill(X+36*c,Y+20*b,ClBlack,fsBorder);
       Lib_Tedavi_Form_Main.F2K.Canvas.FloodFill(X+20*c,Y+20*b,ClBlack,fsBorder);
       Lib_Tedavi_Form_Main.F2K.Canvas.FloodFill(X+5*c,Y+20*b,ClBlack,fsBorder);
       Lib_Tedavi_Form_Main.F2K.Canvas.FloodFill(X+20*c,Y+38*b,ClBlack,fsBorder);
       Lib_Tedavi_Form_Main.F2K.Canvas.FloodFill(X+20*c,Y+4*b,ClBlack,fsBorder);
       Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Style:=bsSolid;
   End;

   If Gurup[DisNo,47]='KIRIK_MESSIAL' Then
   Begin
       Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Color:=ClGray;
       Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Style:=bsDiagCross;
       Lib_Tedavi_Form_Main.F2K.Canvas.FloodFill(X+36*c,Y+20*b,ClBlack,fsBorder);
       Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Style:=bsSolid;
   End;

   If Gurup[DisNo,48]='KIRIK_O' Then
   Begin
       Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Color:=ClGray;
       Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Style:=bsDiagCross;
       Lib_Tedavi_Form_Main.F2K.Canvas.FloodFill(X+20*c,Y+20*b,ClBlack,fsBorder);
       Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Style:=bsSolid;
   End;

   If Gurup[DisNo,49]='KIRIK_DISTAL' Then
   Begin
       Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Color:=ClGray;
       Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Style:=bsDiagCross;
       Lib_Tedavi_Form_Main.F2K.Canvas.FloodFill(X+5*c,Y+20*b,ClBlack,fsBorder);
       Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Style:=bsSolid;
   End;

   If Gurup[DisNo,50]='KIRIK_BUCCAL' Then
   Begin
       Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Color:=ClGray;
       Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Style:=bsDiagCross;
       Lib_Tedavi_Form_Main.F2K.Canvas.FloodFill(X+20*c,Y+38*b,ClBlack,fsBorder);
       Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Style:=bsSolid;
   End;

   If Gurup[DisNo,51]='KIRIK_LINGUAL' Then
   Begin
       Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Color:=ClGray;
       Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Style:=bsDiagCross;
       Lib_Tedavi_Form_Main.F2K.Canvas.FloodFill(X+20*c,Y+4*b,ClBlack,fsBorder);
       Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Style:=bsSolid;
   End;


   If (Gurup[DisNo,31]='AMALGAMDOLGU') or
      (Gurup[DisNo,32]='KOMPOSITDOLGU') or
      (Gurup[DisNo,33]='INLEYDOLGU') or
      (Gurup[DisNo,15]='CAMIONOMER') or
      (Gurup[DisNo,44]='CURUK') Then
   Begin
      If (Gurup[DisNo,44]='CURUK') Then Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Color:=$006B95B4;
      If (Gurup[DisNo,15]='CAMIONOMER') Then Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Color:=ClYellow;
      If (Gurup[DisNo,31]='AMALGAMDOLGU') Then Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Color:=$009D7268;
      If (Gurup[DisNo,32]='KOMPOSITDOLGU') Then Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Color:=$0099F2EE;
      If (Gurup[DisNo,33]='INLEYDOLGU') Then Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Color:=$00FEDDCF;

      Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Style:=bsSolid;
      If Gurup[DisNo,36]='M' Then
             Lib_Tedavi_Form_Main.F2K.Canvas.FloodFill(X+36*c,Y+20*b,ClBlack,fsBorder);
      If Gurup[DisNo,37]='O'  Then
            Lib_Tedavi_Form_Main.F2K.Canvas.FloodFill(X+20*c,Y+20*b,ClBlack,fsBorder);
      If Gurup[DisNo,38]='D'  Then
             Lib_Tedavi_Form_Main.F2K.Canvas.FloodFill(X+5*c,Y+20*b,ClBlack,fsBorder);
      If Gurup[DisNo,39]='B'  Then
             Lib_Tedavi_Form_Main.F2K.Canvas.FloodFill(X+20*c,Y+38*b,ClBlack,fsBorder);
      If Gurup[DisNo,40]='L'  Then
             Lib_Tedavi_Form_Main.F2K.Canvas.FloodFill(X+20*c,Y+4*b,ClBlack,fsBorder);
   End;

   If Gurup[DisNo,12]='KANAL' Then
   Begin
       Lib_Tedavi_Form_Main.F2K.Canvas.Pen.Color:=ClRed;
       Lib_Tedavi_Form_Main.F2K.Canvas.Pen.Width:=1;
       If KokSayisi=3 Then
       Begin
           Lib_Tedavi_Form_Main.F2K.Canvas.Rectangle(X+8*c,Y+(F2Weight-1)*b,X+10*c,Y+(F2Height-10)*b);
           Lib_Tedavi_Form_Main.F2K.Canvas.Rectangle(X+31*c,Y+(F2Weight-1)*b,X+33*c,Y+(F2Height-10)*b);
           Lib_Tedavi_Form_Main.F2K.Canvas.Rectangle(X+20*c,Y+(F2Weight+12)*b,X+22*c,Y+(F2Height-10)*b);
       End;
       If KokSayisi=1 Then
       Begin
           Lib_Tedavi_Form_Main.F2K.Canvas.Rectangle(X+19*c,Y+(F2Weight-1)*b,X+21*c,Y+(F2Height-6)*b);
       End;
       If KokSayisi=2 Then
       Begin
         If (DisNo>=11) And (DisNo<=28) Then
         Begin
           Lib_Tedavi_Form_Main.F2K.Canvas.Rectangle(X+16*c,Y+(F2Weight-1)*b,X+18*c,Y+(F2Height-6)*b);
           Lib_Tedavi_Form_Main.F2K.Canvas.Rectangle(X+23*c,Y+(F2Weight-1)*b,X+25*c,Y+(F2Height-6)*b);
         End;
         If (DisNo>=31) And (DisNo<=48) Then
         Begin
           Lib_Tedavi_Form_Main.F2K.Canvas.Rectangle(X+9*c,Y+(F2Weight-1)*b,X+11*c,Y+(F2Height-11)*b);
           Lib_Tedavi_Form_Main.F2K.Canvas.Rectangle(X+30*c,Y+(F2Weight-1)*b,X+32*c,Y+(F2Height-11)*b);
         End;
       End;
   End;

   If Gurup[DisNo,52]='BLACKV_AMALGAM' Then
   Begin
      Lib_Tedavi_Form_Main.F2K.Canvas.Pen.Color:=ClGray;
      Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Color:=$009D7268;
      Lib_Tedavi_Form_Main.F2K.Canvas.Font.Color:=ClWhite;
      Lib_Tedavi_Form_Main.F2K.Canvas.Rectangle(X+C*10,Y+34*b,X+C*30,Y+34*b+12*b);
      Lib_Tedavi_Form_Main.F2K.Canvas.Font.Size:=6;
      Lib_Tedavi_Form_Main.F2K.Canvas.Font.Name:='Arial';
      If (B<0) And (C>0) Then Lib_Tedavi_Form_Main.F2K.Canvas.TextOut(X+C*17,Y+45*b,'V');
      If (B>0) And (C>0) Then Lib_Tedavi_Form_Main.F2K.Canvas.TextOut(X+C*17,Y+35*b,'V');
      If (B<0) And (C<0) Then Lib_Tedavi_Form_Main.F2K.Canvas.TextOut(X+C*23,Y+45*b,'V');
      If (B>0) And (C<0) Then Lib_Tedavi_Form_Main.F2K.Canvas.TextOut(X+C*23,Y+35*b,'V');
   End;
   If Gurup[DisNo,53]='BLACKV_CAM_IONOMER' Then
   Begin
      Lib_Tedavi_Form_Main.F2K.Canvas.Pen.Color:=ClGray;
      Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Color:=ClYellow;
      Lib_Tedavi_Form_Main.F2K.Canvas.Font.Color:=ClBlack;
      Lib_Tedavi_Form_Main.F2K.Canvas.Rectangle(X+C*10,Y+34*b,X+C*30,Y+34*b+12*b);
      Lib_Tedavi_Form_Main.F2K.Canvas.Font.Size:=6;
      Lib_Tedavi_Form_Main.F2K.Canvas.Font.Name:='Arial';
      If (B<0) And (C>0) Then Lib_Tedavi_Form_Main.F2K.Canvas.TextOut(X+C*17,Y+45*b,'V');
      If (B>0) And (C>0) Then Lib_Tedavi_Form_Main.F2K.Canvas.TextOut(X+C*17,Y+35*b,'V');
      If (B<0) And (C<0) Then Lib_Tedavi_Form_Main.F2K.Canvas.TextOut(X+C*23,Y+45*b,'V');
      If (B>0) And (C<0) Then Lib_Tedavi_Form_Main.F2K.Canvas.TextOut(X+C*23,Y+35*b,'V');
   End;
   If Gurup[DisNo,54]='BLACKV_KOMPOSIT' Then
   Begin
      Lib_Tedavi_Form_Main.F2K.Canvas.Pen.Color:=ClGray;
      Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Color:=$0099F2EE;
      Lib_Tedavi_Form_Main.F2K.Canvas.Font.Color:=ClBlack;
      Lib_Tedavi_Form_Main.F2K.Canvas.Rectangle(X+C*10,Y+34*b,X+C*30,Y+34*b+12*b);
      Lib_Tedavi_Form_Main.F2K.Canvas.Font.Size:=6;
      Lib_Tedavi_Form_Main.F2K.Canvas.Font.Name:='Arial';
      If (B<0) And (C>0) Then Lib_Tedavi_Form_Main.F2K.Canvas.TextOut(X+C*17,Y+45*b,'V');
      If (B>0) And (C>0) Then Lib_Tedavi_Form_Main.F2K.Canvas.TextOut(X+C*17,Y+35*b,'V');
      If (B<0) And (C<0) Then Lib_Tedavi_Form_Main.F2K.Canvas.TextOut(X+C*23,Y+45*b,'V');
      If (B>0) And (C<0) Then Lib_Tedavi_Form_Main.F2K.Canvas.TextOut(X+C*23,Y+35*b,'V');
   End;

   If Gurup[DisNo,43]='APSE' Then
   Begin
      Lib_Tedavi_Form_Main.F2K.Canvas.Pen.Color:=ClOlive;
      Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Color:=ClYellow;
      Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Style:=BsSolid;
      Lib_Tedavi_Form_Main.F2K.Canvas.Ellipse(X,Y+73*b,X+C*41,Y+73*b+20*b);
      Lib_Tedavi_Form_Main.F2K.Canvas.Font.Color:=ClOlive;
      Lib_Tedavi_Form_Main.F2K.Canvas.Font.Size:=8;
      Lib_Tedavi_Form_Main.F2K.Canvas.Font.Name:='Arial';
      If (B<0) And (C>0) Then Lib_Tedavi_Form_Main.F2K.Canvas.TextOut(X+8,Y+90*b,'Apse');
      If (B>0) And (C>0) Then Lib_Tedavi_Form_Main.F2K.Canvas.TextOut(X+8,Y+76*b,'Apse');
      If (B<0) And (C<0) Then Lib_Tedavi_Form_Main.F2K.Canvas.TextOut(X-33,Y+90*b,'Apse');
      If (B>0) And (C<0) Then Lib_Tedavi_Form_Main.F2K.Canvas.TextOut(X-33,Y+76*b,'Apse');
   End;



   If (Gurup[DisNo,30]='DISYOK') Then
   Begin
        Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Color:=ClWhite;
        Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Style:=bsSolid;
        Lib_Tedavi_Form_Main.F2K.Canvas.Pen.Color:=ClWhite;
        Lib_Tedavi_Form_Main.F2K.Canvas.Rectangle(X,Y,X+C*41,Y+41*b);
        Lib_Tedavi_Form_Main.F2K.Canvas.Pen.Color:=ClWhite;
        Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Color:=ClWhite;
        Lib_Tedavi_Form_Main.F2K.Canvas.Rectangle(X,Y+41*b,X+C*41,Y+41*b+161*b);
   End;

   If Gurup[DisNo,13]='PIN' Then
   Begin
      Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Color:=ClSilver;
      Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Style:=bsSolid;
      Lib_Tedavi_Form_Main.F2K.Canvas.Pen.Color:=ClGray;
      Lib_Tedavi_Form_Main.F2K.Canvas.Rectangle(X+6*c,Y+(F2Weight-3)*b,X+10*c,Y+(F2Height-46)*b);
      Lib_Tedavi_Form_Main.F2K.Canvas.Rectangle(X+30*c,Y+(F2Weight-3)*b,X+34*c,Y+(F2Height-46)*b);
//      Lib_Tedavi_Form_Main.F2K.Canvas.Rectangle(X+20*c,Y+(F2Weight+12)*b,X+22*c,Y+(F2Height-40)*b);
   End;

   If Gurup[DisNo,14]='BRAKET' Then
   Begin
      Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Color:=ClRed;
      Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Style:=bsSolid;
      Lib_Tedavi_Form_Main.F2K.Canvas.Pen.Color:=ClGray;
      Lib_Tedavi_Form_Main.F2K.Canvas.Rectangle(X+10*c,Y+(F2Weight-3)*b,X+30*c,Y+(F2Height-70)*b);
      Lib_Tedavi_Form_Main.F2K.Canvas.Rectangle(X+5*c,Y+(F2Weight-5)*b,X+35*c,Y+(F2Weight-7)*b);
  //    Lib_Tedavi_Form_Main.F2K.Canvas.Rectangle(X+30*c,Y+(F2Weight-3)*b,X+34*c,Y+(F2Height-46)*b);
//      Lib_Tedavi_Form_Main.F2K.Canvas.Rectangle(X+20*c,Y+(F2Weight+12)*b,X+22*c,Y+(F2Height-40)*b);
   End;

   If (Gurup[DisNo,29]='KOPRU') or (Gurup[DisNo,28]='KAPLAMA') Then
   Begin
        Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Color:=$009DD8D9;
        If (Gurup[DisNo,80]='KURON_METAL') Then
        Begin
          Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Color:=$00B69785;
          Artis:=5;
          St:='Metal'
        End;
        If (Gurup[DisNo,81]='KURON_SERAMIK') Then
        Begin
          Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Color:=$00C5F9FA;
          St:='Seramik';
          Artis:=0;
        End;
        If (Gurup[DisNo,82]='KURON_AKRILIK') Then
        Begin
           Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Color:=$009DD8D9;
           Artis:=5;
           St:='Akrilik'
        End;
        Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Style:=bsSolid;
        Lib_Tedavi_Form_Main.F2K.Canvas.Pen.Color:=ClRed;
        Lib_Tedavi_Form_Main.F2K.Canvas.Rectangle(X,Y,X+C*41,Y+41*b);
        Lib_Tedavi_Form_Main.F2K.Canvas.Font.Size:=7;
        Lib_Tedavi_Form_Main.F2K.Canvas.Font.Color:=ClGray;
        Lib_Tedavi_Form_Main.F2K.Canvas.Font.Name:='Arial';
        TextW:=Lib_Tedavi_Form_Main.F2K.Canvas.TextWidth(St);

        If (B<0) And (C>0) Then Lib_Tedavi_Form_Main.F2K.Canvas.TextOut(X+2+Artis,Y+33*b,St);
        If (B>0) And (C>0) Then Lib_Tedavi_Form_Main.F2K.Canvas.TextOut(X+2+Artis,Y+10*b,St);
        If (B<0) And (C<0) Then Lib_Tedavi_Form_Main.F2K.Canvas.TextOut(X-39+Artis,Y+33*b,St);
        If (B>0) And (C<0) Then Lib_Tedavi_Form_Main.F2K.Canvas.TextOut(X-39+Artis,Y+10*b,St);
   End;


   If Gurup[DisNo,18]='PROTEZ' Then
   Begin
      Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Color:=$007EA6F8;
      Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Style:=bsSolid;
      Lib_Tedavi_Form_Main.F2K.Canvas.Pen.Color:=Clred;
      Lib_Tedavi_Form_Main.F2K.Canvas.Rectangle(X,Y,X+C*41,Y+41*b);
      Lib_Tedavi_Form_Main.F2K.Canvas.Font.Color:=ClWhite;
      Lib_Tedavi_Form_Main.F2K.Canvas.Font.Size:=14;
      Lib_Tedavi_Form_Main.F2K.Canvas.Font.Name:='Arial';
      If (B<0) And (C>0) Then Lib_Tedavi_Form_Main.F2K.Canvas.TextOut(X+12,Y+33*b,'P');
      If (B>0) And (C>0) Then Lib_Tedavi_Form_Main.F2K.Canvas.TextOut(X+12,Y+10*b,'P');
      If (B<0) And (C<0) Then Lib_Tedavi_Form_Main.F2K.Canvas.TextOut(X-29,Y+33*b,'P');
      If (B>0) And (C<0) Then Lib_Tedavi_Form_Main.F2K.Canvas.TextOut(X-29,Y+10*b,'P');
      Lib_Tedavi_Form_Main.F2K.Canvas.Pen.Color:=ClWhite;
      Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Color:=ClWhite;
      Lib_Tedavi_Form_Main.F2K.Canvas.Rectangle(X,Y+41*b,X+C*41,Y+41*b+161*b);
   End;

   If Gurup[DisNo,11]='IMPLANT' Then
   Begin
      Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Color:=ClWhite;
      Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Style:=bsSolid;
      Lib_Tedavi_Form_Main.F2K.Canvas.Pen.Color:=ClWhite;
      If (Gurup[DisNo,18]<>'PROTEZ') And (Gurup[DisNo,29]<>'KOPRU') And (Gurup[DisNo,28]<>'KAPLAMA') Then
      Begin
        Lib_Tedavi_Form_Main.F2K.Canvas.Rectangle(X,Y,X+C*41,Y+41*b);
      End;

      Lib_Tedavi_Form_Main.F2K.Canvas.Pen.Color:=ClWhite;
      Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Color:=ClWhite;
      Lib_Tedavi_Form_Main.F2K.Canvas.Rectangle(X,Y+41*b,X+C*41,Y+41*b+105*b);
      Lib_Tedavi_Form_Main.F2K.Canvas.Pen.Color:=ClBlue;
      Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Color:=ClBlue;
      Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Style:=bsHorizontal;
      Lib_Tedavi_Form_Main.F2K.Canvas.Rectangle(X+C*14,Y+40*b,X+C*29,Y+103*b);
   End;

   If Gurup[DisNo,42]='KIST' Then
   Begin
      Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Style:=BsSolid;
      Lib_Tedavi_Form_Main.F2K.Canvas.Pen.Color:=ClNavy;
      Lib_Tedavi_Form_Main.F2K.Canvas.Brush.Color:=ClRed;
      Lib_Tedavi_Form_Main.F2K.Canvas.Ellipse(X+6*C,Y+85*b,X+C*41-C*6,Y+85*b+18*b);
      Lib_Tedavi_Form_Main.F2K.Canvas.Font.Color:=ClWhite;
      Lib_Tedavi_Form_Main.F2K.Canvas.Font.Size:=8;
      If (B<0) And (C>0) Then Lib_Tedavi_Form_Main.F2K.Canvas.TextOut(X+12,Y+101*b,'Kist');
      If (B>0) And (C>0) Then Lib_Tedavi_Form_Main.F2K.Canvas.TextOut(X+12,Y+87*b,'Kist');
      If (B<0) And (C<0) Then Lib_Tedavi_Form_Main.F2K.Canvas.TextOut(X-29,Y+101*b,'Kist');
      If (B>0) And (C<0) Then Lib_Tedavi_Form_Main.F2K.Canvas.TextOut(X-29,Y+87*b,'Kist');
   End;
End;

Procedure YapilanIslemModelleriniOlustur;
Var Sayac,T : Byte;
   j,a : Byte;
   I2 : Array[1..100] of Integer;
   DisID : String;
Begin

F2ModelleriniGoster;

For sayac:=1 To 100 Do
Begin
  For T:=1 To 100 Do Gurup[Sayac,T]:='YOK';
  DefaultYap(Sayac);
End;


Lib_Tedavi_Form_Main.DataSetModel.First;
Repeat
    DisID:=Lib_Tedavi_Form_Main.DataSetModel.FieldByName('Dis_ID').AsString;
    For Sayac:=1 To 100 Do
    Begin
     For a:=0 To Round((Length(DisID)+1)/3) Do
      If Copy(DisID,1+a*3,2)=IntToStr(Sayac) Then
      Begin
        if Lib_Tedavi_Form_Main.IslemTuru='D' then
        Begin
          If Lib_Tedavi_Form_Main.DataSetModel.FieldByName('DPT').AsString='D' Then ModeliZekaliYerlestir(Lib_Tedavi_Form_Main.DataSetModel.FieldByName('MODELADI').AsString,Sayac);
        end;
        if Lib_Tedavi_Form_Main.IslemTuru='T' then
        Begin
          If (Lib_Tedavi_Form_Main.DataSetModel.FieldByName('DPT').AsString='DT') or
             (Lib_Tedavi_Form_Main.DataSetModel.FieldByName('DPT').AsString='D') Then ModeliZekaliYerlestir(Lib_Tedavi_Form_Main.DataSetModel.FieldByName('MODELADI').AsString,Sayac);
        end;
        if Lib_Tedavi_Form_Main.IslemTuru='P' then
        Begin
            If (Lib_Tedavi_Form_Main.DataSetModel.FieldByName('DPT').AsString='D') Then ModeliZekaliYerlestir(Lib_Tedavi_Form_Main.DataSetModel.FieldByName('MODELADI').AsString,Sayac);
            If (Lib_Tedavi_Form_Main.DataSetModel.FieldByName('DPT').AsString='DP')Then
            Begin
             If (Lib_Tedavi_Form_Main.DataSetModel.FieldByName('TEDAVINO').AsInteger=Lib_Tedavi_Form_Main.PlanNumarasi) Then ModeliZekaliYerlestir(Lib_Tedavi_Form_Main.DataSetModel.FieldByName('MODELADI').AsString,Sayac);
          end;
        end;
      End;
    End;
    Lib_Tedavi_Form_Main.DataSetModel.Next;
Until Lib_Tedavi_Form_Main.DataSetModel.Eof;

For Sayac:=1 To 100 Do
Begin
   F2ModellleriYerlestir(Sayac);
End;

End;


end.






















































