-- dernière mise à jour: 30/12/2026

with outils, patient, medecin; use outils, patient, medecin;

package centre is

   N            : constant Positive := 20;      -- Nb max de praticiens
   MAX_PATIENTS : constant Positive := N * P;   -- Nb max de patients au centre

   -- Tableau des praticiens de la maison de santé (max = N)
   type T_Tab_Medecins is array (1 .. N) of T_Medecin;

   -- Liste des patients du centre (max = N * P)
   type T_Tab_Patients is array (1 .. MAX_PATIENTS) of T_Patient;

   type T_Centre is record
      Nb_Medecins : Natural range 0 .. N := 0;
      Medecins    : T_Tab_Medecins;
      Nb_Patients : Natural range 0 .. MAX_PATIENTS := 0;
      Patients    : T_Tab_Patients;
      Date_Jour   : T_Date;
   end record;

   -- Fonctions

   -- Retourne l'indice du praticien (0 si absent)
   function ChercherMedecin (C : T_Centre; Id_Med : T_Identite) return Natural;

   -- Retourne l'indice du patient (Prenom, Nom) dans C.Patients (0 si absent)
   function ChercherPatient (C : T_Centre; Prenom, Nom : T_Mot) return Natural;

   -- Calcule le chiffre d'affaires global de la maison
   function ChiffreAffairesGlobal (C : T_Centre) return Float;

   -- Procédures

   -- Ajoute un nouveau praticien dans le centre
   procedure addMedecin
     (C          : in out T_Centre;
      Prenom_Med : in String;
      Nom_Med    : in String;
      Specialite : in T_Specialite;
      Tarif      : in Float);

   -- Ajoute un patient
   procedure addPatient
     (C          : in out T_Centre;
      Prenom_Med : in String;
      Nom_Med    : in String;
      Prenom     : in String;
      Nom        : in String;
      Est_Femme  : in Boolean);

   -- Ajoute une demande de rendez-vous
   procedure addRdv
     (C          : in out T_Centre;
      Prenom     : in String;
      Nom        : in String;
      Specialite : in T_Specialite);

   -- Affiche la liste de tous les patients du centre
   procedure AfficherTousPatients (C : in T_Centre);

   -- Affiche la liste des patients suivis dans une spécialité
   procedure AfficherPatientsSpecialite
     (C : in T_Centre; Spe : in T_Specialite);

   -- Affiche la fiche d'un patient et ses praticiens
   procedure VisualiserPatient (C : in T_Centre; Prenom, Nom : in T_Mot);

   -- Gère le départ d'un patient
   procedure DepartPatient (C : in out T_Centre; Prenom, Nom : in T_Mot);

   -- Affiche la liste de tous les praticiens du centre
   procedure AfficherTousMedecins (C : in T_Centre);

   -- Visualise les informations d'un praticien
   procedure VisualiserMedecin (C : in T_Centre; Id_Med : in T_Identite);

   -- Affiche les praticiens d'une spécialité
   procedure AfficherMedecinsSpecialite
     (C : in T_Centre; Spe : in T_Specialite);

   -- Réalise une consultation d'un praticien
   procedure RealiserConsultMedecin
     (C : in out T_Centre; Id_Med : in T_Identite);

   -- Réalise toutes les consultations du jour
   procedure RealiserJourneeMedecin
     (C : in out T_Centre; Id_Med : in T_Identite);

   -- Supprime un praticien
   procedure SupprimerMedecin (C : in out T_Centre; Id_Med : in T_Identite);

   -- Affiche les patients ayant eu le plus grand nombre de consultations
   procedure AfficherPatientsMaxConsults (C : in T_Centre);

   -- Affiche les praticiens avec le plus petit nombre de consultations
   procedure AfficherMedecinsMinConsults (C : in T_Centre);

   -- Calcule et affiche les taux de prescription
   procedure StatistiquesExamens (C : in T_Centre);

   -- Affiche le chiffre d'affaires global de la maison
   procedure AfficherChiffreAffairesGlobal (C : in T_Centre);

   -- Passe au lendemain
   procedure PasserAuLendemain (C : in out T_Centre);

end centre;
