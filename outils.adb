with ada.Text_IO, ada.Integer_Text_IO, Ada.Characters.Handling;
Use ada.Text_IO, ada.Integer_Text_IO, Ada.Characters.Handling;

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
