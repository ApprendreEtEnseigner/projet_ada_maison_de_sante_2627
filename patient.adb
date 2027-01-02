-- dernière mise à jour: 2/1/2027
with Ada.Text_IO, Ada.Float_Text_IO, Ada.Characters.Handling;
use Ada.Text_IO, Ada.Float_Text_IO, Ada.Characters.Handling;

package body patient is

   -- ------------------------------------------------------------------
   -- Fonctions pures (zero Get, zero Put, zero in explicite)
   -- ------------------------------------------------------------------

   function MemePatient (P : T_Patient; Prenom, Nom : T_Mot) return Boolean is
      Id_Cherchee : constant T_Identite := (Prenom => Prenom, Nom => Nom);
   begin
      return
        not egalesIdentites (Id_Cherchee, ID_VIDE)
        and then egalesIdentites (P.Identite, Id_Cherchee);
   end MemePatient;

   function ATraitant (P : T_Patient; Spe : T_Specialite) return Boolean is
   begin
      return not egalesIdentites (P.Traitants (Spe), ID_VIDE);
   end ATraitant;

   -- ------------------------------------------------------------------
   -- Procedures
   -- ------------------------------------------------------------------

   procedure SaisiePatient (P : out T_Patient) is
      DATE_DEFAUT : constant T_Date := (J => 1, M => jan, A => 2026);
      TRAIT_VIDES : constant T_Traitants := (others => ID_VIDE);
      EX_VIDES    : constant T_Derniers_Examens := (others => aucun);
      Prenom_M    : T_Mot;
      Nom_M       : T_Mot;
      Id          : T_Identite;
      Est_F       : Boolean;
   begin
      SaisirChaineVersMot ("Prenom du patient : ", Prenom_M);
      SaisirChaineVersMot ("Nom du patient : ", Nom_M);
      Id := (Prenom => Prenom_M, Nom => Nom_M);
      SaisirOuiNon ("Le patient est-il une femme (O/N) ? ", Est_F);
      P :=
        (Identite         => Id,
         Est_Femme        => Est_F,
         Traitants        => TRAIT_VIDES,
         Nb_Consults      => 0,
         Derniere_Consult => DATE_DEFAUT,
         Examens          => EX_VIDES,
         Montant_Total    => 0.0);
   end SaisiePatient;

   procedure AfficherFiche (P : in T_Patient) is
      Nb_Img        : constant String := Natural'Image (P.Nb_Consults);
      A_Un_Traitant : Boolean := False;
      A_Un_Examen   : Boolean := False;
   begin
      Put ("Patient : ");
      afficherIdentite (P.Identite);
      New_Line;

      Put ("Sexe : ");
      if P.Est_Femme then
         Put_Line ("Femme");
      else
         Put_Line ("Homme");
      end if;

      Put_Line ("Praticiens traitants :");
      for Sp in T_Specialite loop
         if ATraitant (P, Sp) then
            A_Un_Traitant := True;
            Put ("  - ");
            Put (To_Lower (T_Specialite'Image (Sp)));
            Put (" : Dr ");
            afficherIdentite (P.Traitants (Sp));
            New_Line;
         end if;
      end loop;
      if not A_Un_Traitant then
         Put_Line ("  Aucun");
      end if;

      Put ("Nombre de consultations : ");
      Put_Line (Nb_Img (Nb_Img'First + 1 .. Nb_Img'Last));

      Put ("Derniere consultation : ");
      if P.Nb_Consults = 0 then
         Put_Line ("Aucune");
      else
         afficherDate (P.Derniere_Consult);
         New_Line;
      end if;

      Put_Line ("Derniers examens (du plus recent au plus ancien) :");
      for I in P.Examens'Range loop
         if P.Examens (I) /= aucun then
            A_Un_Examen := True;
            Put ("  - ");
            Put_Line (To_Lower (T_Examen'Image (P.Examens (I))));
         end if;
      end loop;
      if not A_Un_Examen then
         Put_Line ("  Aucun");
      end if;

      Put ("Montant total : ");
      Put (P.Montant_Total, Fore => 1, Aft => 2, Exp => 0);
      Put_Line (" euros");
   end AfficherFiche;

   procedure DefinirTraitant
     (P : in out T_Patient; Spe : in T_Specialite; Id_Med : in T_Identite) is
   begin
      if not egalesIdentites (Id_Med, ID_VIDE)
        and then not (Spe = gyneco and then not P.Est_Femme)
      then
         P.Traitants (Spe) := Id_Med;
      end if;
   end DefinirTraitant;

   procedure EffacerTraitant (P : in out T_Patient; Spe : in T_Specialite) is
   begin
      P.Traitants (Spe) := ID_VIDE;
   end EffacerTraitant;

   procedure AjouterExamen (P : in out T_Patient; Ex : in T_Examen) is
   begin
      if Ex /= aucun and then not (Ex = grossesse and then not P.Est_Femme)
      then
         for I in reverse 2 .. MAX_EXAMENS loop
            P.Examens (I) := P.Examens (I - 1);
         end loop;
         P.Examens (1) := Ex;
      end if;
   end AjouterExamen;

   procedure MajApresConsult
     (P        : in out T_Patient;
      Date_C   : in T_Date;
      Montant  : in Float;
      Examen_P : in T_Examen) is
   begin
      if Montant >= 0.0 then
         P.Nb_Consults := P.Nb_Consults + 1;
         P.Derniere_Consult := Date_C;
         P.Montant_Total := P.Montant_Total + Montant;
         AjouterExamen (P, Examen_P);
      else
         --! E/S dans procedure metier, car besoin informationnel
         Put ("Montant negatif : mise a jour de la consultation ignoree.");
         New_Line;
      end if;
   end MajApresConsult;

end patient;
