-- dernière mise à jour: 2/1/2027
with Ada.Text_IO, Ada.Float_Text_IO, Ada.Characters.Handling;
use Ada.Text_IO, Ada.Float_Text_IO, Ada.Characters.Handling;

package body medecin is

   -- ------------------------------------------------------------------
   -- Fonctions
   -- ------------------------------------------------------------------

   function MemeMedecin (M : T_Medecin; Id_Med : T_Identite) return Boolean is
   begin
      return
        not egalesIdentites (Id_Med, ID_VIDE)
        and then egalesIdentites (M.Identite, Id_Med);
   end MemeMedecin;

   function PlacesLibresClientele (M : T_Medecin) return Natural is
   begin
      return P - M.Nb_Patients;
   end PlacesLibresClientele;

   function PlacesLibresLendemain (M : T_Medecin) return Natural is
   begin
      return K - M.Nb_Rdv_Lendemain;
   end PlacesLibresLendemain;

   function EstDansClientele
     (M : T_Medecin; Prenom, Nom : T_Mot) return Boolean
   is
      Id_Cherchee : constant T_Identite := (Prenom => Prenom, Nom => Nom);
      I           : Positive := M.Clientele'First;
      Trouve      : Boolean := False;
   begin
      if not egalesIdentites (Id_Cherchee, ID_VIDE) then
         while I <= M.Nb_Patients and then not Trouve loop
            if egalesIdentites (M.Clientele (I), Id_Cherchee) then
               Trouve := True;
            else
               I := I + 1;
            end if;
         end loop;
      end if;
      return Trouve;
   end EstDansClientele;

   -- ------------------------------------------------------------------
   -- Utilitaire interne (non expose dans medecin.ads)
   -- ------------------------------------------------------------------

   procedure SupprimerDansListe
     (Liste    : in out T_Liste_Consults;
      Nb       : in out Natural;
      Id_Cible : in T_Identite)
   is
      I : Positive := Liste'First;
   begin
      if not egalesIdentites (Id_Cible, ID_VIDE) then
         while I <= Nb loop
            if egalesIdentites (Liste (I), Id_Cible) then
               for J in I .. Nb - 1 loop
                  Liste (J) := Liste (J + 1);
               end loop;
               Liste (Nb) := ID_VIDE;
               Nb := Nb - 1;
            else
               I := I + 1;
            end if;
         end loop;
      end if;
   end SupprimerDansListe;

   -- ------------------------------------------------------------------
   -- Procedures metier (bloc 2)
   -- ------------------------------------------------------------------

   procedure AjouterClient
     (M      : in out T_Medecin;
      Prenom : in T_Mot;
      Nom    : in T_Mot;
      Ok     : out Boolean)
   is
      Id_Client : constant T_Identite := (Prenom => Prenom, Nom => Nom);
   begin
      Ok := False;
      if not egalesIdentites (Id_Client, ID_VIDE)
        and then M.Nb_Patients < P
        and then not EstDansClientele (M, Prenom, Nom)
      then
         M.Nb_Patients := M.Nb_Patients + 1;
         M.Clientele (M.Nb_Patients) := Id_Client;
         Ok := True;
      end if;
   end AjouterClient;

   procedure RetirerClient
     (M : in out T_Medecin; Prenom : in T_Mot; Nom : in T_Mot)
   is
      Id_Client : constant T_Identite := (Prenom => Prenom, Nom => Nom);
      I         : Positive := M.Clientele'First;
   begin
      if not egalesIdentites (Id_Client, ID_VIDE) then
         while I <= M.Nb_Patients loop
            if egalesIdentites (M.Clientele (I), Id_Client) then
               for J in I .. M.Nb_Patients - 1 loop
                  M.Clientele (J) := M.Clientele (J + 1);
               end loop;
               M.Clientele (M.Nb_Patients) := ID_VIDE;
               M.Nb_Patients := M.Nb_Patients - 1;
            else
               I := I + 1;
            end if;
         end loop;
         AnnulerRdvPatient (M, Prenom, Nom);
      end if;
   end RetirerClient;

   procedure AjouterRdvLendemain
     (M      : in out T_Medecin;
      Prenom : in T_Mot;
      Nom    : in T_Mot;
      Ok     : out Boolean)
   is
      Id_Patient : constant T_Identite := (Prenom => Prenom, Nom => Nom);
      I          : Positive := M.Rdv_Lendemain'First;
      Deja_Rdv   : Boolean := False;
   begin
      Ok := False;
      if not egalesIdentites (Id_Patient, ID_VIDE)
        and then M.Nb_Rdv_Lendemain < K
        and then EstDansClientele (M, Prenom, Nom)
      then
         while I <= M.Nb_Rdv_Lendemain and then not Deja_Rdv loop
            if egalesIdentites (M.Rdv_Lendemain (I), Id_Patient) then
               Deja_Rdv := True;
            else
               I := I + 1;
            end if;
         end loop;
         if not Deja_Rdv then
            M.Nb_Rdv_Lendemain := M.Nb_Rdv_Lendemain + 1;
            M.Rdv_Lendemain (M.Nb_Rdv_Lendemain) := Id_Patient;
            Ok := True;
         end if;
      end if;
   end AjouterRdvLendemain;

   procedure AnnulerRdvPatient
     (M : in out T_Medecin; Prenom : in T_Mot; Nom : in T_Mot)
   is
      Id_Patient : constant T_Identite := (Prenom => Prenom, Nom => Nom);
   begin
      if not egalesIdentites (Id_Patient, ID_VIDE) then
         SupprimerDansListe (M.Consults_Jour, M.Nb_Consults_Jour, Id_Patient);
         SupprimerDansListe (M.Rdv_Lendemain, M.Nb_Rdv_Lendemain, Id_Patient);
      end if;
   end AnnulerRdvPatient;

   procedure RealiserUneConsult
     (M : in out T_Medecin; Id_Patient : out T_Identite; Ok : out Boolean) is
   begin
      Id_Patient := ID_VIDE;
      Ok := False;
      if M.Nb_Consults_Jour > 0 then
         Id_Patient := M.Consults_Jour (M.Consults_Jour'First);
         for J in M.Consults_Jour'First .. M.Nb_Consults_Jour - 1 loop
            M.Consults_Jour (J) := M.Consults_Jour (J + 1);
         end loop;
         M.Consults_Jour (M.Nb_Consults_Jour) := ID_VIDE;
         M.Nb_Consults_Jour := M.Nb_Consults_Jour - 1;
         M.Chiffre_Affaires := M.Chiffre_Affaires + M.Tarif;
         M.Nb_Consults_Total := M.Nb_Consults_Total + 1;
         Ok := True;
      end if;
   end RealiserUneConsult;

   procedure RealiserToutesConsults
     (M            : in out T_Medecin;
      Consultes    : out T_Liste_Consults;
      Nb_Consultes : out Natural) is
   begin
      Consultes := (others => ID_VIDE);
      Nb_Consultes := M.Nb_Consults_Jour;
      for I in 1 .. M.Nb_Consults_Jour loop
         Consultes (I) := M.Consults_Jour (I);
         M.Consults_Jour (I) := ID_VIDE;
      end loop;
      if M.Nb_Consults_Jour > 0 then
         M.Chiffre_Affaires :=
           M.Chiffre_Affaires + Float (M.Nb_Consults_Jour) * M.Tarif;
         M.Nb_Consults_Total := M.Nb_Consults_Total + M.Nb_Consults_Jour;
         M.Nb_Consults_Jour := 0;
      end if;
   end RealiserToutesConsults;

   procedure BasculerLendemain (M : in out T_Medecin) is
   begin
      M.Consults_Jour := (others => ID_VIDE);
      for I in 1 .. M.Nb_Rdv_Lendemain loop
         M.Consults_Jour (I) := M.Rdv_Lendemain (I);
         M.Rdv_Lendemain (I) := ID_VIDE;
      end loop;
      M.Nb_Consults_Jour := M.Nb_Rdv_Lendemain;
      M.Nb_Rdv_Lendemain := 0;
   end BasculerLendemain;

   -- ------------------------------------------------------------------
   -- Procedures d'entrees-sorties
   -- ------------------------------------------------------------------
   --! procédure itulitaire pour formater affchge
   procedure AfficherEntier (Val : in Natural) is
      Img : constant String := Natural'Image (Val);
   begin
      Put (Img (Img'First + 1 .. Img'Last));
   end AfficherEntier;

   procedure AfficherMedecin (M : in T_Medecin) is
   begin
      Put ("Praticien : Dr ");
      afficherIdentite (M.Identite);
      New_Line;

      Put ("Specialite : ");
      Put_Line (To_Lower (T_Specialite'Image (M.Specialite)));

      Put ("Tarif : ");
      Put (M.Tarif, Fore => 1, Aft => 2, Exp => 0);
      Put_Line (" euros");

      Put ("Chiffre d'affaires : ");
      Put (M.Chiffre_Affaires, Fore => 1, Aft => 2, Exp => 0);
      Put_Line (" euros");

      Put ("Consultations realisees : ");
      AfficherEntier (M.Nb_Consults_Total);
      New_Line;

      Put ("Clientele (");
      AfficherEntier (M.Nb_Patients);
      Put (" / ");
      AfficherEntier (P);
      Put_Line (") :");
      if M.Nb_Patients = 0 then
         Put_Line ("  Aucun patient");
      else
         for I in 1 .. M.Nb_Patients loop
            Put ("  - ");
            afficherIdentite (M.Clientele (I));
            New_Line;
         end loop;
      end if;

      Put ("Consultations du jour (");
      AfficherEntier (M.Nb_Consults_Jour);
      Put (" / ");
      AfficherEntier (K);
      Put_Line (") :");
      if M.Nb_Consults_Jour = 0 then
         Put_Line ("  Aucune");
      else
         for I in 1 .. M.Nb_Consults_Jour loop
            Put ("  - ");
            afficherIdentite (M.Consults_Jour (I));
            New_Line;
         end loop;
      end if;

      Put ("Rendez-vous du lendemain (");
      AfficherEntier (M.Nb_Rdv_Lendemain);
      Put (" / ");
      AfficherEntier (K);
      Put_Line (") :");
      if M.Nb_Rdv_Lendemain = 0 then
         Put_Line ("  Aucun");
      else
         for I in 1 .. M.Nb_Rdv_Lendemain loop
            Put ("  - ");
            afficherIdentite (M.Rdv_Lendemain (I));
            New_Line;
         end loop;
      end if;
   end AfficherMedecin;

   procedure AfficherRdvNonHonores (M : in T_Medecin) is
   begin
      Put ("Dr ");
      afficherIdentite (M.Identite);
      Put (" (");
      Put (To_Lower (T_Specialite'Image (M.Specialite)));
      Put (") : ");
      if M.Nb_Consults_Jour = 0 then
         Put_Line ("aucun rendez-vous non honore.");
      else
         AfficherEntier (M.Nb_Consults_Jour);
         Put_Line (" rendez-vous non honore(s) :");
         for I in 1 .. M.Nb_Consults_Jour loop
            Put ("  - ");
            afficherIdentite (M.Consults_Jour (I));
            New_Line;
         end loop;
      end if;
   end AfficherRdvNonHonores;

   procedure SaisirSpecialite (Sp : out T_Specialite) is
      -- Longueur max des carac de T_Specialite (dentiste, ophtalmo = 8)
      S    : String (1 .. 8);
      Long : Natural;
   begin
      Put_Line
        ("Specialites : general, dentiste, kine, gyneco, dermato, ophtalmo");
      loop
         SaisirStringNonVide ("Specialite : ", S, Long);
         begin
            Sp := T_Specialite'Value (S (1 .. Long));
            exit;
         exception
            when Constraint_Error =>
               Put_Line ("Specialite inconnue. Recommencez.");
         end;
      end loop;
   end SaisirSpecialite;
end medecin;
