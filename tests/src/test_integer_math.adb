------------------------------------------------------------------------------
--  Integer Math Test Suite - Implementation
------------------------------------------------------------------------------

with AUnit.Simple_Test_Cases;
with AUnit.Assertions; use AUnit.Assertions;
with Integer_Math_Instance;

package body Test_Integer_Math is

   --  Instantiate with standard Integer for testing
   package Int_Math renames Integer_Math_Instance;

   ---------------------
   -- Sqrt Test Cases --
   ---------------------

   type Sqrt_Perfect_Test is new AUnit.Simple_Test_Cases.Test_Case
   with null record;
   overriding
   function Name (T : Sqrt_Perfect_Test) return AUnit.Message_String;
   overriding
   procedure Run_Test (T : in out Sqrt_Perfect_Test);

   overriding
   function Name (T : Sqrt_Perfect_Test) return AUnit.Message_String is
      pragma Unreferenced (T);
   begin
      return AUnit.Format ("Sqrt: Perfect squares");
   end Name;

   overriding
   procedure Run_Test (T : in out Sqrt_Perfect_Test) is
      pragma Unreferenced (T);
   begin
      Assert (Int_Math.Sqrt (0) = 0, "Sqrt(0) = 0");
      Assert (Int_Math.Sqrt (1) = 1, "Sqrt(1) = 1");
      Assert (Int_Math.Sqrt (4) = 2, "Sqrt(4) = 2");
      Assert (Int_Math.Sqrt (9) = 3, "Sqrt(9) = 3");
      Assert (Int_Math.Sqrt (16) = 4, "Sqrt(16) = 4");
      Assert (Int_Math.Sqrt (25) = 5, "Sqrt(25) = 5");
      Assert (Int_Math.Sqrt (100) = 10, "Sqrt(100) = 10");
      Assert (Int_Math.Sqrt (10000) = 100, "Sqrt(10000) = 100");
   end Run_Test;

   type Sqrt_Floor_Test is new AUnit.Simple_Test_Cases.Test_Case
   with null record;
   overriding
   function Name (T : Sqrt_Floor_Test) return AUnit.Message_String;
   overriding
   procedure Run_Test (T : in out Sqrt_Floor_Test);

   overriding
   function Name (T : Sqrt_Floor_Test) return AUnit.Message_String is
      pragma Unreferenced (T);
   begin
      return AUnit.Format ("Sqrt: Non-perfect (floor)");
   end Name;

   overriding
   procedure Run_Test (T : in out Sqrt_Floor_Test) is
      pragma Unreferenced (T);
   begin
      Assert (Int_Math.Sqrt (2) = 1, "Sqrt(2) = 1");
      Assert (Int_Math.Sqrt (3) = 1, "Sqrt(3) = 1");
      Assert (Int_Math.Sqrt (5) = 2, "Sqrt(5) = 2");
      Assert (Int_Math.Sqrt (8) = 2, "Sqrt(8) = 2");
      Assert (Int_Math.Sqrt (10) = 3, "Sqrt(10) = 3");
      Assert (Int_Math.Sqrt (99) = 9, "Sqrt(99) = 9");
      Assert (Int_Math.Sqrt (101) = 10, "Sqrt(101) = 10");
      Assert (Int_Math.Sqrt (1_000_000) = 1000, "Sqrt(1000000) = 1000");
      --  Large values
      Assert
        (Int_Math.Sqrt (2_147_395_600) = 46340, "Sqrt(2147395600) = 46340");
      Assert
        (Int_Math.Sqrt (Integer'Last) = 46340, "Sqrt(Integer'Last) = 46340");
   end Run_Test;

   ----------------------
   -- Power Test Cases --
   ----------------------

   type Power_Basic_Test is new AUnit.Simple_Test_Cases.Test_Case
   with null record;
   overriding
   function Name (T : Power_Basic_Test) return AUnit.Message_String;
   overriding
   procedure Run_Test (T : in out Power_Basic_Test);

   overriding
   function Name (T : Power_Basic_Test) return AUnit.Message_String is
      pragma Unreferenced (T);
   begin
      return AUnit.Format ("Power: Basic powers");
   end Name;

   overriding
   procedure Run_Test (T : in out Power_Basic_Test) is
      pragma Unreferenced (T);
   begin
      Assert (Int_Math.Power (2, 0) = 1, "2^0 = 1");
      Assert (Int_Math.Power (2, 1) = 2, "2^1 = 2");
      Assert (Int_Math.Power (2, 2) = 4, "2^2 = 4");
      Assert (Int_Math.Power (2, 3) = 8, "2^3 = 8");
      Assert (Int_Math.Power (2, 10) = 1024, "2^10 = 1024");
      Assert (Int_Math.Power (3, 4) = 81, "3^4 = 81");
      Assert (Int_Math.Power (10, 3) = 1000, "10^3 = 1000");
   end Run_Test;

   type Power_Edge_Test is new AUnit.Simple_Test_Cases.Test_Case
   with null record;
   overriding
   function Name (T : Power_Edge_Test) return AUnit.Message_String;
   overriding
   procedure Run_Test (T : in out Power_Edge_Test);

   overriding
   function Name (T : Power_Edge_Test) return AUnit.Message_String is
      pragma Unreferenced (T);
   begin
      return AUnit.Format ("Power: Edge cases");
   end Name;

   overriding
   procedure Run_Test (T : in out Power_Edge_Test) is
      pragma Unreferenced (T);
   begin
      Assert (Int_Math.Power (0, 1) = 0, "0^1 = 0");
      Assert (Int_Math.Power (0, 5) = 0, "0^5 = 0");
      Assert (Int_Math.Power (1, 30) = 1, "1^30 = 1");
      Assert (Int_Math.Power (-1, 0) = 1, "-1^0 = 1");
      Assert (Int_Math.Power (-1, 2) = 1, "-1^2 = 1");
      Assert (Int_Math.Power (-1, 3) = -1, "-1^3 = -1");
      Assert (Int_Math.Power (-1, 30) = 1, "-1^30 = 1");
      Assert (Int_Math.Power (5, 0) = 1, "5^0 = 1");
      --  Negative bases beyond -1
      Assert (Int_Math.Power (-2, 2) = 4, "-2^2 = 4");
      Assert (Int_Math.Power (-2, 3) = -8, "-2^3 = -8");
      Assert (Int_Math.Power (-3, 4) = 81, "-3^4 = 81");
   end Run_Test;

   --------------------
   -- GCD Test Cases --
   --------------------

   type GCD_Basic_Test is new AUnit.Simple_Test_Cases.Test_Case
   with null record;
   overriding
   function Name (T : GCD_Basic_Test) return AUnit.Message_String;
   overriding
   procedure Run_Test (T : in out GCD_Basic_Test);

   overriding
   function Name (T : GCD_Basic_Test) return AUnit.Message_String is
      pragma Unreferenced (T);
   begin
      return AUnit.Format ("GCD: Basic");
   end Name;

   overriding
   procedure Run_Test (T : in out GCD_Basic_Test) is
      pragma Unreferenced (T);
   begin
      Assert (Int_Math.GCD (12, 8) = 4, "GCD(12, 8) = 4");
      Assert (Int_Math.GCD (48, 18) = 6, "GCD(48, 18) = 6");
      Assert (Int_Math.GCD (56, 42) = 14, "GCD(56, 42) = 14");
      Assert (Int_Math.GCD (100, 25) = 25, "GCD(100, 25) = 25");
      Assert (Int_Math.GCD (7, 11) = 1, "GCD(7, 11) = 1 (coprime)");
      Assert (Int_Math.GCD (1, 100) = 1, "GCD(1, 100) = 1");
      --  Same numbers
      Assert (Int_Math.GCD (42, 42) = 42, "GCD(42, 42) = 42");
      Assert (Int_Math.GCD (1, 1) = 1, "GCD(1, 1) = 1");
      --  Consecutive (always coprime)
      Assert (Int_Math.GCD (99, 100) = 1, "GCD(99, 100) = 1");
      Assert (Int_Math.GCD (1000, 1001) = 1, "GCD(1000, 1001) = 1");
      --  Commutativity
      Assert (Int_Math.GCD (8, 12) = 4, "GCD(8, 12) = 4 (commutative)");
      Assert (Int_Math.GCD (18, 48) = 6, "GCD(18, 48) = 6 (commutative)");
      --  One divides the other
      Assert (Int_Math.GCD (12, 3) = 3, "GCD(12, 3) = 3");
      Assert (Int_Math.GCD (100, 10) = 10, "GCD(100, 10) = 10");
      --  Large values
      Assert
        (Int_Math.GCD (1_000_000, 999_999) = 1, "GCD(1000000, 999999) = 1");
   end Run_Test;

   -------------------------
   -- Max/Min Test Cases --
   -------------------------

   type MaxMin_Test is new AUnit.Simple_Test_Cases.Test_Case with null record;
   overriding
   function Name (T : MaxMin_Test) return AUnit.Message_String;
   overriding
   procedure Run_Test (T : in out MaxMin_Test);

   overriding
   function Name (T : MaxMin_Test) return AUnit.Message_String is
      pragma Unreferenced (T);
   begin
      return AUnit.Format ("Max/Min: Basic");
   end Name;

   overriding
   procedure Run_Test (T : in out MaxMin_Test) is
      pragma Unreferenced (T);
   begin
      Assert (Int_Math.Max (5, 3) = 5, "Max(5, 3) = 5");
      Assert (Int_Math.Max (3, 5) = 5, "Max(3, 5) = 5");
      Assert (Int_Math.Max (-5, -3) = -3, "Max(-5, -3) = -3");
      Assert (Int_Math.Max (5, 5) = 5, "Max(5, 5) = 5");
      --  Zero comparisons
      Assert (Int_Math.Max (0, 5) = 5, "Max(0, 5) = 5");
      Assert (Int_Math.Max (-5, 0) = 0, "Max(-5, 0) = 0");
      Assert (Int_Math.Max (0, 0) = 0, "Max(0, 0) = 0");

      Assert (Int_Math.Min (5, 3) = 3, "Min(5, 3) = 3");
      Assert (Int_Math.Min (3, 5) = 3, "Min(3, 5) = 3");
      Assert (Int_Math.Min (-5, -3) = -5, "Min(-5, -3) = -5");
      Assert (Int_Math.Min (5, 5) = 5, "Min(5, 5) = 5");
      --  Zero comparisons
      Assert (Int_Math.Min (0, 5) = 0, "Min(0, 5) = 0");
      Assert (Int_Math.Min (-5, 0) = -5, "Min(-5, 0) = -5");
      Assert (Int_Math.Min (0, 0) = 0, "Min(0, 0) = 0");
   end Run_Test;

   -----------
   -- Suite --
   -----------

   function Suite return AUnit.Test_Suites.Access_Test_Suite is
      Result : constant AUnit.Test_Suites.Access_Test_Suite :=
        AUnit.Test_Suites.New_Suite;
   begin
      Result.Add_Test (new Sqrt_Perfect_Test);
      Result.Add_Test (new Sqrt_Floor_Test);
      Result.Add_Test (new Power_Basic_Test);
      Result.Add_Test (new Power_Edge_Test);
      Result.Add_Test (new GCD_Basic_Test);
      Result.Add_Test (new MaxMin_Test);
      return Result;
   end Suite;

end Test_Integer_Math;
