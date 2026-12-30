-- dernière mise à jour: 30/12/2026

package outils is

   TAILLE_NOM : constant Positive := 25; -- Longueur max d'un nom/prénom

   -- Chaîne de caractères : texte rempli d'espaces + longueur utile
   type T_Mot is record
      Texte    : String (1 .. TAILLE_NOM) := (others => ' ');
      Longueur : Natural range 0 .. TAILLE_NOM := 0;
   end record;

   TEXTE_VIDE : constant String (1 .. TAILLE_NOM) := (others => ' ');
   NOM_VIDE   : constant T_Mot := (Texte => TEXTE_VIDE, Longueur => 0);

   -- Couple (prénom, nom) pour identifier un patient ou un RDV
   type T_Identite is record
      Prenom : T_Mot := NOM_VIDE;
      Nom    : T_Mot := NOM_VIDE;
   end record;

   ID_VIDE : constant T_Identite := (Prenom => NOM_VIDE, Nom => NOM_VIDE);

   type T_Mois is
     (jan, fev, mar, avr, mai, jun, jul, aout, sept, oct, nov, dec);
   subtype T_Int31 is Integer range 1 .. 31;

   type T_Date is record
      J : T_Int31 := 1;
      M : T_Mois := jan;
      A : Positive := 2026;
   end record;

   -- Sous-programmes sur les chaînes (T_Mot)

   -- Convertit un String quelconque en T_Mot (supprime les espaces finaux, complète avec ' ')
   function versMot (S : String) return T_Mot;

   -- Saisit un mot au clavier
   procedure saisieMot (Mot : out T_Mot);

   -- Affiche uniquement les caractères utiles d'un mot (1 .. Mot.Longueur)
   procedure afficherMot (Mot : in T_Mot);

   -- Compare deux mots (même longueur et mêmes caractères utiles)
   function egauxMot (Mot1, Mot2 : T_Mot) return Boolean;

   -- Sous-programmes sur les identités (T_Identite)

   -- Saisit une identité
   procedure saisieIdentite (Id : out T_Identite);

   -- Affiche une identité
   procedure afficherIdentite (Id : in T_Identite);

   -- Compare deux identités (nom et prénom)
   function egalesIdentites (Id1, Id2 : T_Identite) return Boolean;

   -- Sous-programmes sur les dates (T_Date)

   -- Retourne le nombre de jours du mois M de l'année A (gère les années bissextiles)
   function nbJours (M : T_Mois; A : Positive) return T_Int31;

   -- Retourne la date du lendemain de D
   function demain (D : T_Date) return T_Date;

   -- Saisit une date valide au clavier
   procedure saisieDate (D : out T_Date);

   -- Affiche une date
   procedure afficherDate (D : in T_Date);

   -- Utilitaires de saisie securisee
   procedure SaisirChoix (Invite : in String; C : out Character);
   procedure SaisirOuiNon (Invite : in String; Reponse : out Boolean);
   procedure SaisirStringNonVide
     (Invite : in String; Texte : out String; Long : out Natural);
   procedure SaisirChaineVersMot (Invite : in String; Mot : out T_Mot);
   procedure SaisirFloatPositif (Invite : in String; Val : out Float);

end outils;
