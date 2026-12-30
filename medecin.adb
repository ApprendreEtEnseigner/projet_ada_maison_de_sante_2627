-- dernière mise à jour: 30/12/2026

package body medecin is

   -- ------------------------------------------------------------------
   -- Fonctions [BOUCHONS TEMPORAIRES]
   -- ------------------------------------------------------------------

   function MemeMedecin (M : T_Medecin; Id_Med : T_Identite) return Boolean is
      pragma Unreferenced (M, Id_Med);
   begin
      return False;
   end MemeMedecin;

   function PlacesLibresClientele (M : T_Medecin) return Natural is
      pragma Unreferenced (M);
   begin
      return 0;
   end PlacesLibresClientele;

   function PlacesLibresLendemain (M : T_Medecin) return Natural is
      pragma Unreferenced (M);
   begin
      return 0;
   end PlacesLibresLendemain;

   function EstDansClientele
     (M : T_Medecin; Prenom, Nom : T_Mot) return Boolean
   is
      pragma Unreferenced (M, Prenom, Nom);
   begin
      return False;
   end EstDansClientele;

   -- ------------------------------------------------------------------
   -- Procedures [BOUCHONS TEMPORAIRES]
   -- ------------------------------------------------------------------

   procedure AfficherMedecin (M : in T_Medecin) is
      pragma Unreferenced (M);
   begin
      null;
   end AfficherMedecin;

   procedure AjouterClient
     (M      : in out T_Medecin;
      Prenom : in T_Mot;
      Nom    : in T_Mot;
      Ok     : out Boolean)
   is
      pragma Unreferenced (M, Prenom, Nom);
   begin
      Ok := False;
   end AjouterClient;

   procedure RetirerClient
     (M : in out T_Medecin; Prenom : in T_Mot; Nom : in T_Mot)
   is
      pragma Unreferenced (M, Prenom, Nom);
   begin
      null;
   end RetirerClient;

   procedure AjouterRdvLendemain
     (M      : in out T_Medecin;
      Prenom : in T_Mot;
      Nom    : in T_Mot;
      Ok     : out Boolean)
   is
      pragma Unreferenced (M, Prenom, Nom);
   begin
      Ok := False;
   end AjouterRdvLendemain;

   procedure AnnulerRdvPatient
     (M : in out T_Medecin; Prenom : in T_Mot; Nom : in T_Mot)
   is
      pragma Unreferenced (M, Prenom, Nom);
   begin
      null;
   end AnnulerRdvPatient;

   procedure RealiserUneConsult
     (M : in out T_Medecin; Id_Patient : out T_Identite; Ok : out Boolean)
   is
      pragma Unreferenced (M);
   begin
      Id_Patient := (Prenom => NOM_VIDE, Nom => NOM_VIDE);
      Ok := False;
   end RealiserUneConsult;

   procedure RealiserToutesConsults
     (M            : in out T_Medecin;
      Consultes    : out T_Liste_Consults;
      Nb_Consultes : out Natural)
   is
      pragma Unreferenced (M);
   begin
      Consultes := (others => (Prenom => NOM_VIDE, Nom => NOM_VIDE));
      Nb_Consultes := 0;
   end RealiserToutesConsults;

   procedure AfficherRdvNonHonores (M : in T_Medecin) is
      pragma Unreferenced (M);
   begin
      null;
   end AfficherRdvNonHonores;

   procedure BasculerLendemain (M : in out T_Medecin) is
      pragma Unreferenced (M);
   begin
      null;
   end BasculerLendemain;

   procedure SaisirSpecialite (Sp : out T_Specialite) is
   begin
      Sp := general;
   end SaisirSpecialite;

end medecin;
