-- dernière mise à jour: 30/12/2026

with Ada.Text_IO; use Ada.Text_IO;

package body centre is

   -- ------------------------------------------------------------------
   -- Fonctions [BOUCHONS TEMPORAIRES]
   -- ------------------------------------------------------------------

   function ChercherMedecin (C : T_Centre; Id_Med : T_Identite) return Natural
   is
      pragma Unreferenced (C, Id_Med);
   begin
      return 0;
   end ChercherMedecin;

   function ChercherPatient (C : T_Centre; Prenom, Nom : T_Mot) return Natural
   is
      pragma Unreferenced (C, Prenom, Nom);
   begin
      return 0;
   end ChercherPatient;

   function ChiffreAffairesGlobal (C : T_Centre) return Float is
      pragma Unreferenced (C);
   begin
      return 0.0;
   end ChiffreAffairesGlobal;

   -- ------------------------------------------------------------------
   -- Procedures [BOUCHONS TEMPORAIRES]
   -- ------------------------------------------------------------------

   procedure addMedecin
     (C          : in out T_Centre;
      Prenom_Med : in String;
      Nom_Med    : in String;
      Specialite : in T_Specialite;
      Tarif      : in Float)
   is
      pragma Unreferenced (C, Prenom_Med, Nom_Med, Specialite, Tarif);
   begin
      null;
   end addMedecin;

   procedure addPatient
     (C          : in out T_Centre;
      Prenom_Med : in String;
      Nom_Med    : in String;
      Prenom     : in String;
      Nom        : in String;
      Est_Femme  : in Boolean)
   is
      pragma Unreferenced (C, Prenom_Med, Nom_Med, Prenom, Nom, Est_Femme);
   begin
      null;
   end addPatient;

   procedure addRdv
     (C          : in out T_Centre;
      Prenom     : in String;
      Nom        : in String;
      Specialite : in T_Specialite)
   is
      pragma Unreferenced (C, Prenom, Nom, Specialite);
   begin
      null;
   end addRdv;

   procedure AfficherTousPatients (C : in T_Centre) is
      pragma Unreferenced (C);
   begin
      Put_Line ("[TODO] AfficherTousPatients");
   end AfficherTousPatients;

   procedure AfficherPatientsSpecialite
     (C : in T_Centre; Spe : in T_Specialite)
   is
      pragma Unreferenced (C, Spe);
   begin
      Put_Line ("[TODO] AfficherPatientsSpecialite");
   end AfficherPatientsSpecialite;

   procedure VisualiserPatient (C : in T_Centre; Prenom, Nom : in T_Mot) is
      pragma Unreferenced (C, Prenom, Nom);
   begin
      Put_Line ("[TODO] VisualiserPatient");
   end VisualiserPatient;

   procedure DepartPatient (C : in out T_Centre; Prenom, Nom : in T_Mot) is
      pragma Unreferenced (C, Prenom, Nom);
   begin
      Put_Line ("[TODO] DepartPatient");
   end DepartPatient;

   procedure AfficherTousMedecins (C : in T_Centre) is
      pragma Unreferenced (C);
   begin
      Put_Line ("[TODO] AfficherTousMedecins");
   end AfficherTousMedecins;

   procedure VisualiserMedecin (C : in T_Centre; Id_Med : in T_Identite) is
      pragma Unreferenced (C, Id_Med);
   begin
      Put_Line ("[TODO] VisualiserMedecin");
   end VisualiserMedecin;

   procedure AfficherMedecinsSpecialite
     (C : in T_Centre; Spe : in T_Specialite)
   is
      pragma Unreferenced (C, Spe);
   begin
      Put_Line ("[TODO] AfficherMedecinsSpecialite");
   end AfficherMedecinsSpecialite;

   procedure RealiserConsultMedecin
     (C : in out T_Centre; Id_Med : in T_Identite)
   is
      pragma Unreferenced (C, Id_Med);
   begin
      Put_Line ("[TODO] RealiserConsultMedecin");
   end RealiserConsultMedecin;

   procedure RealiserJourneeMedecin
     (C : in out T_Centre; Id_Med : in T_Identite)
   is
      pragma Unreferenced (C, Id_Med);
   begin
      Put_Line ("[TODO] RealiserJourneeMedecin");
   end RealiserJourneeMedecin;

   procedure SupprimerMedecin (C : in out T_Centre; Id_Med : in T_Identite) is
      pragma Unreferenced (C, Id_Med);
   begin
      Put_Line ("[TODO] SupprimerMedecin");
   end SupprimerMedecin;

   procedure AfficherPatientsMaxConsults (C : in T_Centre) is
      pragma Unreferenced (C);
   begin
      Put_Line ("[TODO] AfficherPatientsMaxConsults");
   end AfficherPatientsMaxConsults;

   procedure AfficherMedecinsMinConsults (C : in T_Centre) is
      pragma Unreferenced (C);
   begin
      Put_Line ("[TODO] AfficherMedecinsMinConsults");
   end AfficherMedecinsMinConsults;

   procedure StatistiquesExamens (C : in T_Centre) is
      pragma Unreferenced (C);
   begin
      Put_Line ("[TODO] StatistiquesExamens");
   end StatistiquesExamens;

   procedure AfficherChiffreAffairesGlobal (C : in T_Centre) is
      pragma Unreferenced (C);
   begin
      Put_Line ("[TODO] AfficherChiffreAffairesGlobal");
   end AfficherChiffreAffairesGlobal;

   procedure PasserAuLendemain (C : in out T_Centre) is
      pragma Unreferenced (C);
   begin
      Put_Line ("[TODO] PasserAuLendemain");
   end PasserAuLendemain;

end centre;
