-- dernière mise à jour: 29/12/2026 11:15
with Ada.Text_IO, Ada.IO_Exceptions, outils, medecin, centre;
use Ada.Text_IO, outils, medecin, centre;

procedure main is

   -- ------------------------------------------------------------------
   -- 1. Procedures des sous-menus
   -- ------------------------------------------------------------------

   procedure SousMenuPatients (C : in out T_Centre) is
      Choix_P             : Character;
      Nom_Med_S, Prenom_S : String (1 .. TAILLE_NOM);
      Nom_S               : String (1 .. TAILLE_NOM);
      L1, L2, L3          : Natural;
      Prenom_M, Nom_M     : T_Mot;
      Est_Femme           : Boolean;
      Sp                  : T_Specialite;
   begin
      loop
         New_Line;
         Put_Line ("=== MENU PATIENTS ===");
         Put_Line ("1. Inscrire un nouveau patient");
         Put_Line ("2. Prendre un rendez-vous");
         Put_Line ("3. Lister tous les patients");
         Put_Line ("4. Lister les patients d'une specialite");
         Put_Line ("5. Visualiser la fiche d'un patient");
         Put_Line ("6. Enregistrer le depart d'un patient");
         Put_Line ("R. Retour au menu principal");
         SaisirChoix ("Votre choix : ", Choix_P);

         case Choix_P is
            when '1'    =>
               SaisirStringNonVide ("Praticien traitant : ", Nom_Med_S, L1);
               SaisirStringNonVide ("Prenom du patient : ", Prenom_S, L2);
               SaisirStringNonVide ("Nom du patient : ", Nom_S, L3);
               SaisirOuiNon
                 ("Le patient est-il une femme (O/N) ? ", Est_Femme);
               addPatient
                 (C,
                  Nom_Med_S (1 .. L1),
                  Prenom_S (1 .. L2),
                  Nom_S (1 .. L3),
                  Est_Femme);

            when '2'    =>
               SaisirStringNonVide ("Prenom du patient : ", Prenom_S, L2);
               SaisirStringNonVide ("Nom du patient : ", Nom_S, L3);
               SaisirSpecialite (Sp);
               addRdv (C, Prenom_S (1 .. L2), Nom_S (1 .. L3), Sp);

            when '3'    =>
               AfficherTousPatients (C);

            when '4'    =>
               SaisirSpecialite (Sp);
               AfficherPatientsSpecialite (C, Sp);

            when '5'    =>
               SaisirChaineVersMot ("Prenom du patient : ", Prenom_M);
               SaisirChaineVersMot ("Nom du patient : ", Nom_M);
               VisualiserPatient (C, Prenom_M, Nom_M);

            when '6'    =>
               SaisirChaineVersMot ("Prenom du patient : ", Prenom_M);
               SaisirChaineVersMot ("Nom du patient : ", Nom_M);
               DepartPatient (C, Prenom_M, Nom_M);

            when 'R'    =>
               exit;

            when others =>
               Put_Line ("Choix non propose. Recommencez.");
         end case;
      end loop;
   end SousMenuPatients;

   procedure SousMenuPraticiens (C : in out T_Centre) is
      Choix_M   : Character;
      Nom_Med_S : String (1 .. TAILLE_NOM);
      L         : Natural;
      Nom_Med_M : T_Mot;
      Sp        : T_Specialite;
      Tarif     : Float;
   begin
      loop
         New_Line;
         Put_Line ("=== MENU PRATICIENS ===");
         Put_Line ("1. Ajouter un praticien");
         Put_Line ("2. Supprimer un praticien");
         Put_Line ("3. Lister tous les praticiens");
         Put_Line ("4. Lister les praticiens d'une specialite");
         Put_Line ("5. Visualiser un praticien");
         Put_Line ("6. Realiser une consultation d'un praticien");
         Put_Line ("7. Realiser toutes les consultations du jour");
         Put_Line ("R. Retour au menu principal");
         SaisirChoix ("Votre choix : ", Choix_M);

         case Choix_M is
            when '1'    =>
               SaisirStringNonVide ("Nom du praticien : ", Nom_Med_S, L);
               SaisirSpecialite (Sp);
               SaisirFloatPositif ("Tarif de la consultation : ", Tarif);
               addMedecin (C, Nom_Med_S (1 .. L), Sp, Tarif);

            when '2'    =>
               SaisirChaineVersMot
                 ("Nom du praticien a supprimer : ", Nom_Med_M);
               SupprimerMedecin (C, Nom_Med_M);

            when '3'    =>
               AfficherTousMedecins (C);

            when '4'    =>
               SaisirSpecialite (Sp);
               AfficherMedecinsSpecialite (C, Sp);

            when '5'    =>
               SaisirChaineVersMot ("Nom du praticien : ", Nom_Med_M);
               VisualiserMedecin (C, Nom_Med_M);

            when '6'    =>
               SaisirChaineVersMot ("Nom du praticien : ", Nom_Med_M);
               RealiserConsultMedecin (C, Nom_Med_M);

            when '7'    =>
               SaisirChaineVersMot ("Nom du praticien : ", Nom_Med_M);
               RealiserJourneeMedecin (C, Nom_Med_M);

            when 'R'    =>
               exit;

            when others =>
               Put_Line ("Choix non propose. Recommencez.");
         end case;
      end loop;
   end SousMenuPraticiens;

   procedure SousMenuAnalyses (C : in T_Centre) is
      Choix_A : Character;
   begin
      loop
         New_Line;
         Put_Line ("=== MENU ANALYSES ===");
         Put_Line ("1. Patients avec le plus de consultations");
         Put_Line ("2. Statistiques sur les examens prescrits");
         Put_Line ("3. Praticiens avec le moins de consultations");
         Put_Line ("4. Chiffre d'affaires global");
         Put_Line ("R. Retour au menu principal");
         SaisirChoix ("Votre choix : ", Choix_A);

         case Choix_A is
            when '1'    =>
               AfficherPatientsMaxConsults (C);

            when '2'    =>
               StatistiquesExamens (C);

            when '3'    =>
               AfficherMedecinsMinConsults (C);

            when '4'    =>
               AfficherChiffreAffairesGlobal (C);

            when 'R'    =>
               exit;

            when others =>
               Put_Line ("Choix non propose. Recommencez.");
         end case;
      end loop;
   end SousMenuAnalyses;

   procedure SousMenuJournee (C : in out T_Centre) is
      Choix_J : Character;
   begin
      loop
         New_Line;
         Put_Line ("=== MENU JOURNEE / DATE ===");
         Put_Line ("1. Afficher la date du jour");
         Put_Line ("2. Passer au lendemain");
         Put_Line ("R. Retour au menu principal");
         SaisirChoix ("Votre choix : ", Choix_J);

         case Choix_J is
            when '1'    =>
               Put ("Date du jour : ");
               afficherDate (C.Date_Jour);
               New_Line;

            when '2'    =>
               PasserAuLendemain (C);
               Put_Line ("Passage au lendemain effectue.");

            when 'R'    =>
               exit;

            when others =>
               Put_Line ("Choix non propose. Recommencez.");
         end case;
      end loop;
   end SousMenuJournee;

   -- ------------------------------------------------------------------
   -- 2. Initialisation du centre et de la date de depart
   -- ------------------------------------------------------------------

   procedure InitialiserCentre (C : in out T_Centre) is
   begin
      C.Nb_Medecins := 0;
      C.Nb_Patients := 0;

      -- 7 praticiens (tarifs en Float)
      addMedecin (C, "Sleep ", dentiste, 28.0);
      addMedecin (C, "Greene ", general, 25.0);
      addMedecin (C, "Ross ", general, 25.0);
      addMedecin (C, "Carter ", ophtalmo, 25.0);
      addMedecin (C, "Who ", dermato, 25.0);
      addMedecin (C, "House ", kine, 25.0);
      addMedecin (C, "White ", gyneco, 25.0);

      -- 20 patients
      addPatient (C, "Sleep ", "Michelle ", "Ine ", True);
      addPatient (C, "Sleep ", "Harry ", "Potter ", False);
      addPatient (C, "Sleep ", "Jean ", "Neymar ", False);
      addPatient (C, "Sleep ", "Thomas ", "Omalley ", False);
      addPatient (C, "Greene ", "Kevin ", "Costner ", False);
      addPatient (C, "Greene ", "Barbara ", "Papa ", True);
      addPatient (C, "Greene ", "Thomas ", "Photo ", False);
      addPatient (C, "Ross ", "Hermione ", "Granger ", True);
      addPatient (C, "Who ", "Harry ", "Covaire ", False);
      addPatient (C, "Who ", "Sophie ", "Fonfec ", True);
      addPatient (C, "Who ", "John ", "Doff ", False);
      addPatient (C, "Who ", "Judas ", "Nana ", False);
      addPatient (C, "Who ", "Sacha ", "Touille ", False);
      addPatient (C, "Who ", "Laury ", "Culaire ", True);
      addPatient (C, "Who ", "Deby ", "Scott ", True);
      addPatient (C, "House ", "Anna ", "Konda ", True);
      addPatient (C, "House ", "Agathe ", "Deblouz ", True);
      addPatient (C, "House ", "Oussama ", "Lerbon ", False);
      addPatient (C, "House ", "Elie ", "Quoptaire ", False);
      addPatient (C, "House ", "Mehdi ", "Caman ", False);

      -- 17 RDV (rejet attendu sur Oussama Lerbon chez gyneco)
      addRdv (C, "Hermione ", "Granger ", general);
      addRdv (C, "Michelle ", "Ine ", ophtalmo);
      addRdv (C, "Harry ", "Potter ", dermato);
      addRdv (C, "Kevin ", "Costner ", kine);
      addRdv (C, "Barbara ", "Papa ", gyneco);
      addRdv (C, "Thomas ", "Photo ", general);
      addRdv (C, "Harry ", "Covaire ", kine);
      addRdv (C, "Sophie ", "Fonfec ", general);
      addRdv (C, "John ", "Doff ", general);
      addRdv (C, "Laury ", "Culaire ", gyneco);
      addRdv (C, "Laury ", "Culaire ", dentiste);
      addRdv (C, "Deby ", "Scott ", general);
      addRdv (C, "Anna ", "Konda ", ophtalmo);
      addRdv (C, "Agathe ", "Deblouz ", general);
      addRdv (C, "Oussama ", "Lerbon ", gyneco); -- erreur attendue
      addRdv (C, "Elie ", "Quoptaire ", dermato);
      addRdv (C, "Mehdi ", "Caman ", kine);
   end InitialiserCentre;

   procedure InitialiserDateDepart (C : in out T_Centre) is
      Date_Init    : T_Date := (J => 13, M => jan, A => 2027);
      Changer_Date : Boolean;
   begin
      Put ("Date de depart par defaut : ");
      afficherDate (Date_Init);
      New_Line;
      SaisirOuiNon ("Modifier la date de depart (O/N) ? ", Changer_Date);
      if Changer_Date then
         saisieDate (Date_Init);
      end if;
      C.Date_Jour := Date_Init;
   end InitialiserDateDepart;

   -- ------------------------------------------------------------------
   -- 3. Corps principal
   -- ------------------------------------------------------------------

   Centre_Sante : T_Centre;
   Choix        : Character;

begin
   Put_Line ("=== MAISON DE SANTE - LA MARE DE LA TOUR CARREE ===");
   InitialiserCentre (Centre_Sante);
   InitialiserDateDepart (Centre_Sante);

   loop
      New_Line;
      Put_Line ("=== MENU PRINCIPAL ===");
      Put_Line ("1. Patients");
      Put_Line ("2. Praticiens");
      Put_Line ("3. Analyses");
      Put_Line ("4. Journee / Date");
      Put_Line ("Q. Quitter");
      SaisirChoix ("Votre choix : ", Choix);

      case Choix is
         when '1'    =>
            SousMenuPatients (Centre_Sante);

         when '2'    =>
            SousMenuPraticiens (Centre_Sante);

         when '3'    =>
            SousMenuAnalyses (Centre_Sante);

         when '4'    =>
            SousMenuJournee (Centre_Sante);

         when 'Q'    =>
            Put_Line ("Au revoir.");
            exit;

         when others =>
            Put_Line ("Choix non propose. Recommencez.");
      end case;
   end loop;

exception
   when Ada.IO_Exceptions.End_Error =>
      New_Line;
      Put_Line ("Fin de saisie detectee. Arret du programme.");
end main;
