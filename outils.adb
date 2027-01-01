--! dernière mise à jour: 31/12/2026
with Ada.Text_IO, Ada.Characters.Handling;
use Ada.Text_IO, Ada.Characters.Handling;

package body outils is

   -- ------------------------------------------------------------------
   -- 0. Utilitaires communs
   -- ------------------------------------------------------------------

   function EstBissextile (A : Positive) return Boolean is
   begin
      return ((A mod 4 = 0) and (A mod 100 /= 0)) or (A mod 400 = 0);
   end EstBissextile;

   -- Determine les bornes utiles d'une chaine sans espaces de debut/fin
   procedure BornesUtiles (S : in String; Deb, Fin : out Integer) is
   begin
      Deb := S'First;
      Fin := S'Last;
      if S'Length = 0 then
         return;
      end if;
      while Deb <= Fin and then S (Deb) = ' ' loop
         Deb := Deb + 1;
      end loop;
      while Fin >= Deb and then S (Fin) = ' ' loop
         Fin := Fin - 1;
      end loop;
   end BornesUtiles;

   procedure SaisirEntierBorne
     (Invite : in String; Min_Val, Max_Val : in Integer; Val : out Integer)
   is
      Buf      : String (1 .. 80);
      K        : Natural;
      Deb, Fin : Integer;
      Temp     : Integer;
   begin
      loop
         Put (Invite);
         Get_Line (Buf, K);
         if K = Buf'Last then
            Skip_Line;
            Put_Line ("Saisie trop longue.");
         else
            BornesUtiles (Buf (1 .. K), Deb, Fin);
            if Deb > Fin then
               Put_Line ("La saisie ne peut pas etre vide.");
            else
               begin
                  Temp := Integer'Value (Buf (Deb .. Fin));
                  if Temp < Min_Val or else Temp > Max_Val then
                     Put ("Entrez un entier entre");
                     Put (Integer'Image (Min_Val));
                     Put (" et");
                     Put (Integer'Image (Max_Val));
                     Put_Line (".");
                  else
                     Val := Temp;
                     exit;
                  end if;
               exception
                  when Constraint_Error =>
                     Put_Line ("Entier invalide. Recommencez.");
               end;
            end if;
         end if;
      end loop;
   end SaisirEntierBorne;
   -- ------------------------------------------------------------------
   -- 1. Sous-programmes sur les chaines (T_Mot)
   -- ------------------------------------------------------------------

   function versMot (S : String) return T_Mot is
      Res      : T_Mot := NOM_VIDE;
      Deb, Fin : Integer;
      Len      : Natural;
   begin
      BornesUtiles (S, Deb, Fin);
      if Deb > Fin then
         return NOM_VIDE;
      end if;

      Len := Fin - Deb + 1;
      if Len > TAILLE_NOM then
         Len := TAILLE_NOM;
      end if;

      while Len > 0 and then S (Deb + Len - 1) = ' ' loop
         Len := Len - 1;
      end loop;

      Res.Longueur := Len;
      Res.Texte (1 .. Len) := S (Deb .. Deb + Len - 1);
      return Res;
   end versMot;

   procedure saisieMot (Mot : out T_Mot) is
      Buf      : String (1 .. TAILLE_NOM + 1);
      K        : Natural;
      Deb, Fin : Integer;
   begin
      loop
         Get_Line (Buf, K);
         if K = Buf'Last then
            Skip_Line;
            Put
              ("Mot trop long (max"
               & Positive'Image (TAILLE_NOM)
               & " caracteres). Recommencez : ");
         else
            BornesUtiles (Buf (1 .. K), Deb, Fin);
            if Deb > Fin then
               Put ("La saisie ne peut pas etre vide. Recommencez : ");
            else
               Mot := versMot (Buf (Deb .. Fin));
               exit;
            end if;
         end if;
      end loop;
   end saisieMot;
   procedure afficherMot (Mot : in T_Mot) is
   begin
      Put (Mot.Texte (1 .. Mot.Longueur));
   end afficherMot;

   function egauxMot (Mot1, Mot2 : T_Mot) return Boolean is
   begin
      return
        Mot1.Longueur = Mot2.Longueur
        and then
          Mot1.Texte (1 .. Mot1.Longueur) = Mot2.Texte (1 .. Mot2.Longueur);
   end egauxMot;

   -- ------------------------------------------------------------------
   -- 2. Sous-programmes sur les identites (T_Identite)
   -- ------------------------------------------------------------------

   procedure saisieIdentite (Id : out T_Identite) is
   begin
      Put ("Prenom : ");
      saisieMot (Id.Prenom);
      Put ("Nom : ");
      saisieMot (Id.Nom);
   end saisieIdentite;

   procedure afficherIdentite (Id : in T_Identite) is
   begin
      afficherMot (Id.Prenom);
      if Id.Prenom.Longueur > 0 and then Id.Nom.Longueur > 0 then
         Put (' ');
      end if;
      afficherMot (Id.Nom);
   end afficherIdentite;

   function egalesIdentites (Id1, Id2 : T_Identite) return Boolean is
   begin
      return
        egauxMot (Id1.Prenom, Id2.Prenom) and then egauxMot (Id1.Nom, Id2.Nom);
   end egalesIdentites;

   -- ------------------------------------------------------------------
   -- 3. Sous-programmes sur les dates (T_Date)
   -- ------------------------------------------------------------------

   function nbJours (M : T_Mois; A : Positive) return T_Int31 is
   begin
      case M is
         when avr | jun | sept | nov                   =>
            return 30;

         when fev                                      =>
            if EstBissextile (A) then
               return 29;
            else
               return 28;
            end if;

         when jan | mar | mai | jul | aout | oct | dec =>
            return 31;
      end case;
   end nbJours;

   function demain (D : T_Date) return T_Date is
      Res : T_Date := D;
   begin
      if D.J < nbJours (D.M, D.A) then
         Res.J := D.J + 1;
      else
         Res.J := 1;
         if D.M = T_Mois'Last then
            Res.M := T_Mois'First;
            Res.A := D.A + 1;
         else
            Res.M := T_Mois'Succ (D.M);
         end if;
      end if;
      return Res;
   end demain;

   procedure saisieDate (D : out T_Date) is
      A_Int : Integer;
      M_Int : Integer;
      J_Int : Integer;
      M_Val : T_Mois;
      Max_J : T_Int31;
   begin
      SaisirEntierBorne ("Annee (1900-2100) : ", 1900, 2100, A_Int);
      SaisirEntierBorne ("Mois (1-12) : ", 1, 12, M_Int);
      M_Val := T_Mois'Val (M_Int - 1);
      Max_J := nbJours (M_Val, A_Int);
      if Max_J = 28 then
         SaisirEntierBorne ("Jour (1-28) : ", 1, Max_J, J_Int);
      elsif Max_J = 29 then
         SaisirEntierBorne ("Jour (1-29) : ", 1, Max_J, J_Int);
      elsif Max_J = 30 then
         SaisirEntierBorne ("Jour (1-30) : ", 1, Max_J, J_Int);
      else
         SaisirEntierBorne ("Jour (1-31) : ", 1, Max_J, J_Int);
      end if;
      D := (J => J_Int, M => M_Val, A => A_Int);
   end saisieDate;

   procedure afficherDate (D : in T_Date) is
      J_Img : constant String := T_Int31'Image (D.J);
      A_Img : constant String := Positive'Image (D.A);
   begin
      if D.J < 10 then
         Put ('0');
      end if;
      Put (J_Img (J_Img'First + 1 .. J_Img'Last));
      Put (' ');
      Put (To_Lower (T_Mois'Image (D.M)));
      Put (' ');
      Put (A_Img (A_Img'First + 1 .. A_Img'Last));
   end afficherDate;

   -- ------------------------------------------------------------------
   -- 4. Utilitaires de saisie securisee
   -- ------------------------------------------------------------------

   -- Gere les Ss vides, les saisies de plus d'un caractere et la casse
   procedure SaisirChoix (Invite : in String; C : out Character) is
      S : String (1 .. 80);
      k : Natural;
   begin
      loop
         Put (Invite);
         Get_Line (S, k);
         if k = S'Last then
            Skip_Line;
            Put_Line ("Saisie trop longue. Saisissez un seul caractere.");
         elsif k = 1 then
            C := To_Upper (S (1));
            exit;
         else
            Put_Line ("Saisissez uniquement un caractere.");
         end if;
      end loop;
   end SaisirChoix;

   procedure SaisirOuiNon (Invite : in String; Reponse : out Boolean) is
      C : Character;
   begin
      loop
         SaisirChoix (Invite, C);
         if C = 'O' then
            Reponse := True;
            exit;
         elsif C = 'N' then
            Reponse := False;
            exit;
         else
            Put_Line ("Repondez par O ou N.");
         end if;
      end loop;
   end SaisirOuiNon;

   procedure SaisirStringNonVide
     (Invite : in String; Texte : out String; Long : out Natural)
   is
      Buf      : String (1 .. Texte'Length + 1);
      K        : Natural;
      Deb, Fin : Integer;
      Len      : Natural;
      Max_Img  : constant String := Natural'Image (Texte'Length);
   begin
      Texte := (others => ' ');
      Long := 0;
      if Texte'Length = 0 then
         return;
      end if;
      loop
         Put (Invite);
         Get_Line (Buf, K);
         if K = Buf'Last then
            Skip_Line;
            Put ("Saisie trop longue (max ");
            Put (Max_Img (Max_Img'First + 1 .. Max_Img'Last));
            Put_Line (" caracteres). Recommencez.");
         else
            BornesUtiles (Buf (1 .. K), Deb, Fin);
            if Deb > Fin then
               Put_Line ("La saisie ne peut pas etre vide.");
            else
               Len := Fin - Deb + 1;
               Texte (Texte'First .. Texte'First + Len - 1) :=
                 Buf (Deb .. Fin);
               Long := Len;
               exit;
            end if;
         end if;
      end loop;
   end SaisirStringNonVide;

   procedure SaisirChaineVersMot (Invite : in String; Mot : out T_Mot) is
   begin
      Put (Invite);
      saisieMot (Mot);
   end SaisirChaineVersMot;

   procedure SaisirFloatPositif (Invite : in String; Val : out Float) is
      Buf       : String (1 .. 80);
      K         : Natural;
      Deb, Fin  : Integer;
      Temp      : Float;
      Start     : Positive;
      Pos_Point : Natural;
      Format_Ok : Boolean;
   begin
      loop
         Put (Invite);
         Get_Line (Buf, K);
         if K = Buf'Last then
            Skip_Line;
            Put_Line ("Saisie trop longue.");
         else
            BornesUtiles (Buf (1 .. K), Deb, Fin);
            if Deb > Fin then
               Put_Line ("La saisie ne peut pas etre vide.");
            else
               begin
                  Temp := Float'Value (Buf (Deb .. Fin));
                  if Temp <= 0.0 then
                     Put_Line ("Entrez un nombre strictement positif.");
                  else
                     Format_Ok := True;
                     Pos_Point := 0;
                     if Buf (Deb) = '+' then
                        Start := Deb + 1;
                     else
                        Start := Deb;
                     end if;
                     for I in Start .. Fin loop
                        if Buf (I) = '.' then
                           Pos_Point := I;
                        elsif Buf (I) < '0' or else Buf (I) > '9' then
                           Format_Ok := False;
                           exit;
                        end if;
                     end loop;
                     if not Format_Ok then
                        Put_Line
                          ("Format invalide (chiffres et point uniquement).");
                     elsif Pos_Point /= 0 and then Fin - Pos_Point > 2 then
                        Put_Line
                          ("Maximum deux chiffres apres le point decimal.");
                     else
                        Val := Temp;
                        exit;
                     end if;
                  end if;
               exception
                  when Constraint_Error =>
                     Put_Line ("Nombre invalide. Recommencez.");
               end;
            end if;
         end if;
      end loop;
   end SaisirFloatPositif;
end outils;
