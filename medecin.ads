-- dernière mise à jour: 1/1/2027

with outils; use outils;

package medecin is

   P : constant Positive := 30;      -- Nb max de patients par praticien
   K : constant Positive := 12;      -- Nb max de consultations par jour

   type T_Specialite is (general, dentiste, kine, gyneco, dermato, ophtalmo);
   type T_Examen is
     (sanguin, radiographie, echographie, scanner, grossesse, ECG, aucun);

   -- Clientèle d'un praticien
   type T_Clientele is array (1 .. P) of T_Identite;

   -- Liste des consultations du jour ou des RDV du lendemain
   type T_Liste_Consults is array (1 .. K) of T_Identite;

   type T_Medecin is record
      Identite          : T_Identite;
      Specialite        : T_Specialite := general;
      Tarif             : Float := 0.0;
      Chiffre_Affaires  : Float := 0.0;
      Nb_Consults_Total : Natural := 0;
      Nb_Patients       : Natural range 0 .. P := 0;
      Clientele         : T_Clientele;
      Nb_Consults_Jour  : Natural range 0 .. K := 0;
      Consults_Jour     : T_Liste_Consults;
      Nb_Rdv_Lendemain  : Natural range 0 .. K := 0;
      Rdv_Lendemain     : T_Liste_Consults;
   end record;

   -- Note : T_Tab_Medecins (1 .. N) est déplacé dans centre.ads

   -- Fonctions

   -- Vérifie si le praticien porte le nom ET prenom donné
   function MemeMedecin (M : T_Medecin; Id_Med : T_Identite) return Boolean;

   -- Retourne le nombre de places libres dans la clientèle du praticien
   function PlacesLibresClientele (M : T_Medecin) return Natural;

   -- Retourne le nombre de places libres pour les rendez-vous du lendemain
   function PlacesLibresLendemain (M : T_Medecin) return Natural;

   -- Indique si le patient est dans la clientèle du praticien
   function EstDansClientele
     (M : T_Medecin; Prenom, Nom : T_Mot) return Boolean;

   -- Procédures

   --! procédure itulitaire pour formater affchge
   procedure AfficherEntier (Val : in Natural);

   -- Affiche les informations d'un praticien donné
   procedure AfficherMedecin (M : in T_Medecin);

   -- Ajoute un patient à la clientèle
   procedure AjouterClient
     (M      : in out T_Medecin;
      Prenom : in T_Mot;
      Nom    : in T_Mot;
      Ok     : out Boolean);

   -- Retire un patient de la clientèle
   procedure RetirerClient
     (M : in out T_Medecin; Prenom : in T_Mot; Nom : in T_Mot);

   -- Ajoute un rendez-vous pour le lendemain
   procedure AjouterRdvLendemain
     (M      : in out T_Medecin;
      Prenom : in T_Mot;
      Nom    : in T_Mot;
      Ok     : out Boolean);

   -- Annule tous les rendez-vous d'un patient
   procedure AnnulerRdvPatient
     (M : in out T_Medecin; Prenom : in T_Mot; Nom : in T_Mot);

   -- Réalise une consultation du jour

   procedure RealiserUneConsult
     (M : in out T_Medecin; Id_Patient : out T_Identite; Ok : out Boolean);

   -- Réalise toutes les consultations du jour
   procedure RealiserToutesConsults
     (M            : in out T_Medecin;
      Consultes    : out T_Liste_Consults;
      Nb_Consultes : out Natural);

   -- Affiche les rendez-vous du jour non honorés avant le passage au lendemain
   procedure AfficherRdvNonHonores (M : in T_Medecin);

   -- Fait basculer les rendez-vous du lendemain vers les consultations du jour
   procedure BasculerLendemain (M : in out T_Medecin);

   -- Saisie securisee d'une specialite (placee ici pour eviter dep cyrcu)
   procedure SaisirSpecialite (Sp : out T_Specialite);

end medecin;
