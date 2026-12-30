-- dernière mise à jour: 30/12/2026

package body patient is

   -- ------------------------------------------------------------------
   -- Fonctions [BOUCHONS TEMPORAIRES]
   -- ------------------------------------------------------------------

   function MemePatient (P : T_Patient; Prenom, Nom : T_Mot) return Boolean is
      pragma Unreferenced (P, Prenom, Nom);
   begin
      return False;
   end MemePatient;

   function ATraitant (P : T_Patient; Spe : T_Specialite) return Boolean is
      pragma Unreferenced (P, Spe);
   begin
      return False;
   end ATraitant;

   -- ------------------------------------------------------------------
   -- Procedures [BOUCHONS TEMPORAIRES]
   -- ------------------------------------------------------------------

   procedure SaisiePatient (P : out T_Patient) is
   begin
      P :=
        (Identite         => (Prenom => NOM_VIDE, Nom => NOM_VIDE),
         Est_Femme        => False,
         Traitants        => (others => Id_VIDE),
         Nb_Consults      => 0,
         Derniere_Consult => (J => 13, M => jan, A => 2027),
         Examens          => (others => aucun),
         Montant_Total    => 0.0);
   end SaisiePatient;

   procedure AfficherFiche (P : in T_Patient) is
      pragma Unreferenced (P);
   begin
      null;
   end AfficherFiche;

   procedure DefinirTraitant
     (P : in out T_Patient; Spe : in T_Specialite; Id_Med : in T_Identite)
   is
      pragma Unreferenced (P, Spe, Id_Med);
   begin
      null;
   end DefinirTraitant;

   procedure EffacerTraitant (P : in out T_Patient; Spe : in T_Specialite) is
      pragma Unreferenced (P, Spe);
   begin
      null;
   end EffacerTraitant;

   procedure AjouterExamen (P : in out T_Patient; Ex : in T_Examen) is
      pragma Unreferenced (P, Ex);
   begin
      null;
   end AjouterExamen;

   procedure MajApresConsult
     (P        : in out T_Patient;
      Date_C   : in T_Date;
      Montant  : in Float;
      Examen_P : in T_Examen)
   is
      pragma Unreferenced (P, Date_C, Montant, Examen_P);
   begin
      null;
   end MajApresConsult;

end patient;
