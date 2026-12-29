with Ada.Text_IO, Ada.Characters.Handling;
use Ada.Text_IO, Ada.Characters.Handling;

package body outils is

   -- ------------------------------------------------------------------
   -- 1. Sous-programmes sur les chaines (T_Mot) [BOUCHONS TEMPORAIRES]
   -- ------------------------------------------------------------------

   function versMot (S : String) return T_Mot is
      pragma Unreferenced (S);
   begin
      return NOM_VIDE;
   end versMot;

   procedure saisieMot (Mot : out T_Mot) is
   begin
      Mot := NOM_VIDE;
   end saisieMot;

   procedure afficherMot (Mot : in T_Mot) is
      pragma Unreferenced (Mot);
   begin
      null;
   end afficherMot;

   function egauxMot (Mot1, Mot2 : T_Mot) return Boolean is
      pragma Unreferenced (Mot1, Mot2);
   begin
      return False;
   end egauxMot;

   -- ------------------------------------------------------------------
   -- 2. Sous-programmes sur les identites (T_Identite) [BOUCHONS]
   -- ------------------------------------------------------------------

   procedure saisieIdentite (Id : out T_Identite) is
   begin
      Id := (Prenom => NOM_VIDE, Nom => NOM_VIDE);
   end saisieIdentite;

   procedure afficherIdentite (Id : in T_Identite) is
      pragma Unreferenced (Id);
   begin
      null;
   end afficherIdentite;

   function egalesIdentites (Id1, Id2 : T_Identite) return Boolean is
      pragma Unreferenced (Id1, Id2);
   begin
      return False;
   end egalesIdentites;

   -- ------------------------------------------------------------------
   -- 3. Sous-programmes sur les dates (T_Date) [BOUCHONS]
   -- ------------------------------------------------------------------

   function nbJours (M : T_Mois; A : Positive) return T_Int31 is
      pragma Unreferenced (M, A);
   begin
      return 31;
   end nbJours;

   function demain (D : T_Date) return T_Date is
   begin
      return D;
   end demain;

   procedure saisieDate (D : out T_Date) is
   begin
      D := (J => 13, M => jan, A => 2027);
   end saisieDate;

   procedure afficherDate (D : in T_Date) is
      pragma Unreferenced (D);
   begin
      null;
   end afficherDate;

   -- ------------------------------------------------------------------
   -- 4. Utilitaires de saisie securisee
   -- ------------------------------------------------------------------

   -- Gere les lignes vides, les saisies de plus d'un caractere et la casse
   procedure SaisirChoix (Invite : in String; C : out Character) is
      Ligne   : String (1 .. 80);
      Dernier : Natural;
   begin
      loop
         Put (Invite);
         Get_Line (Ligne, Dernier);
         if Dernier = Ligne'Last then
            Skip_Line;
            Put_Line ("Entree trop longue. Saisissez un seul caractere.");
         elsif Dernier = 1 then
            C := To_Upper (Ligne (1));
            exit;
         else
            Put_Line ("Saisissez exactement un caractere.");
         end if;
      end loop;
   end SaisirChoix;

   procedure SaisirOuiNon (Invite : in String; Reponse : out Boolean) is
      pragma Unreferenced (Invite);
   begin
      Reponse := False;
   end SaisirOuiNon;

   procedure SaisirStringNonVide
     (Invite : in String; Texte : out String; Long : out Natural)
   is
      pragma Unreferenced (Invite);
   begin
      Texte := (others => ' ');
      Long := 0;
   end SaisirStringNonVide;

   procedure SaisirChaineVersMot (Invite : in String; Mot : out T_Mot) is
      pragma Unreferenced (Invite);
   begin
      Mot := NOM_VIDE;
   end SaisirChaineVersMot;

   procedure SaisirFloatPositif (Invite : in String; Val : out Float) is
      pragma Unreferenced (Invite);
   begin
      Val := 0.0;
   end SaisirFloatPositif;

end outils;
