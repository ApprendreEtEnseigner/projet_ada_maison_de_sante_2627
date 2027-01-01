-- dernière mise à jour: 1/1/2027

with outils, medecin; use outils, medecin;

package patient is

   -- Nombre maximal de derniers examens conservés sur une fiche patient
   MAX_EXAMENS : constant Positive := 5;

   -- Tableau des praticiens traitants (au plus un par spécialité)
   type T_Traitants is array (T_Specialite) of T_Identite;

   -- Liste des 5 derniers examens prescrits
   type T_Derniers_Examens is array (1 .. MAX_EXAMENS) of T_Examen;

   type T_Patient is record
      Identite         : T_Identite;
      Est_Femme        : Boolean := False;
      Traitants        : T_Traitants := (others => ID_VIDE);
      Nb_Consults      : Natural := 0;
      Derniere_Consult : T_Date;
      Examens          : T_Derniers_Examens := (others => aucun);
      Montant_Total    : Float := 0.0;
   end record;

   -- Note : T_Tab_Patients (1 .. MAX_PATIENTS) est déplacé dans centre.ads

   -- Fonctions

   -- Vérifie si le patient correspond au couple (prénom, nom) donné
   function MemePatient (P : T_Patient; Prenom, Nom : T_Mot) return Boolean;

   -- Indique si le patient a déjà un praticien traitant pour la spécialité donnée
   function ATraitant (P : T_Patient; Spe : T_Specialite) return Boolean;

   -- Procédures

   -- Saisit une fiche patient
   procedure SaisiePatient (P : out T_Patient);

   -- Affiche la fiche d'un patient
   procedure AfficherFiche (P : in T_Patient);

   -- Définit l'identité (prenom et nom via T_Identite) du praticien traitant pour une spécialité
   procedure DefinirTraitant
     (P : in out T_Patient; Spe : in T_Specialite; Id_Med : in T_Identite);

   -- Supprime le praticien traitant associé à une spécialité
   procedure EffacerTraitant (P : in out T_Patient; Spe : in T_Specialite);

   -- Enregistre un nouvel examen
   procedure AjouterExamen (P : in out T_Patient; Ex : in T_Examen);

   -- Met à jour la fiche du patient après une consultation
   procedure MajApresConsult
     (P        : in out T_Patient;
      Date_C   : in T_Date;
      Montant  : in Float;
      Examen_P : in T_Examen);

end patient;
