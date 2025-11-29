------------------------------------------------------------------------------
--  Fixed-Point Math Test Suite - Implementation
------------------------------------------------------------------------------

with AUnit.Simple_Test_Cases;
with AUnit.Assertions; use AUnit.Assertions;
with Spark_Math.Fixed;

package body Test_Fixed_Math is

   --  Define fixed-point type for testing (Q16.8 format)
   type Fixed_16 is
     delta 2.0 ** (-8) range -2.0 ** 15 .. 2.0 ** 15 - 2.0 ** (-8);
   package Fix_Math is new Spark_Math.Fixed (Fixed_16);

   --  Tolerance for comparisons (must be a multiple of Small = 1/256)
   Epsilon : constant Fixed_16 := 5.0 / 256.0;  --  ~0.0195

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
      return AUnit.Format ("Fixed Sqrt: Perfect squares");
   end Name;

   overriding
   procedure Run_Test (T : in out Sqrt_Perfect_Test) is
      pragma Unreferenced (T);
      Result : Fixed_16;
   begin
      Result := Fix_Math.Sqrt (0.0);
      Assert (Result = 0.0, "Sqrt(0.0) = 0.0");

      Result := Fix_Math.Sqrt (1.0);
      Assert (abs (Result - 1.0) < Epsilon, "Sqrt(1.0) ~ 1.0");

      Result := Fix_Math.Sqrt (4.0);
      Assert (abs (Result - 2.0) < Epsilon, "Sqrt(4.0) ~ 2.0");

      Result := Fix_Math.Sqrt (9.0);
      Assert (abs (Result - 3.0) < Epsilon, "Sqrt(9.0) ~ 3.0");

      Result := Fix_Math.Sqrt (16.0);
      Assert (abs (Result - 4.0) < Epsilon, "Sqrt(16.0) ~ 4.0");

      Result := Fix_Math.Sqrt (25.0);
      Assert (abs (Result - 5.0) < Epsilon, "Sqrt(25.0) ~ 5.0");

      Result := Fix_Math.Sqrt (100.0);
      Assert (abs (Result - 10.0) < Epsilon, "Sqrt(100.0) ~ 10.0");
   end Run_Test;

   type Sqrt_Approx_Test is new AUnit.Simple_Test_Cases.Test_Case
   with null record;
   overriding
   function Name (T : Sqrt_Approx_Test) return AUnit.Message_String;
   overriding
   procedure Run_Test (T : in out Sqrt_Approx_Test);

   overriding
   function Name (T : Sqrt_Approx_Test) return AUnit.Message_String is
      pragma Unreferenced (T);
   begin
      return AUnit.Format ("Fixed Sqrt: Approximations");
   end Name;

   overriding
   procedure Run_Test (T : in out Sqrt_Approx_Test) is
      pragma Unreferenced (T);
      Result : Fixed_16;
   begin
      Result := Fix_Math.Sqrt (2.0);
      Assert (abs (Result - 361.0 / 256.0) < Epsilon, "Sqrt(2.0) ~ 1.41");

      Result := Fix_Math.Sqrt (3.0);
      Assert (abs (Result - 443.0 / 256.0) < Epsilon, "Sqrt(3.0) ~ 1.73");

      Result := Fix_Math.Sqrt (5.0);
      Assert (abs (Result - 573.0 / 256.0) < Epsilon, "Sqrt(5.0) ~ 2.24");

      Result := Fix_Math.Sqrt (50.0);
      Assert (abs (Result - 1810.0 / 256.0) < Epsilon, "Sqrt(50.0) ~ 7.07");

      --  Very small values
      Result := Fix_Math.Sqrt (1.0 / 256.0);  --  Sqrt(Small)
      Assert (Result >= 0.0, "Sqrt(Small) >= 0");

      Result := Fix_Math.Sqrt (0.5);
      --  sqrt(0.5) â 0.707, check result is in valid range
      Assert (Result > 0.5 and Result < 1.0, "Sqrt(0.5) in (0.5, 1.0)");

      --  Larger values
      Result := Fix_Math.Sqrt (1000.0);
      --  sqrt(1000) â 31.622776, 31.622776 * 256 â 8095
      Assert (abs (Result - 8095.0 / 256.0) < Epsilon, "Sqrt(1000.0) ~ 31.62");

      Result := Fix_Math.Sqrt (10000.0);
      Assert (abs (Result - 100.0) < Epsilon, "Sqrt(10000.0) ~ 100.0");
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
      return AUnit.Format ("Fixed Max/Min: Basic");
   end Name;

   overriding
   procedure Run_Test (T : in out MaxMin_Test) is
      pragma Unreferenced (T);
   begin
      Assert (Fix_Math.Max (5.5, 3.25) = 5.5, "Max(5.5, 3.25) = 5.5");
      Assert (Fix_Math.Max (3.25, 5.5) = 5.5, "Max(3.25, 5.5) = 5.5");
      Assert (Fix_Math.Max (-5.5, -3.25) = -3.25, "Max(-5.5, -3.25) = -3.25");
      Assert (Fix_Math.Max (5.5, 5.5) = 5.5, "Max(5.5, 5.5) = 5.5");
      --  Zero comparisons
      Assert (Fix_Math.Max (0.0, 5.5) = 5.5, "Max(0.0, 5.5) = 5.5");
      Assert (Fix_Math.Max (-5.5, 0.0) = 0.0, "Max(-5.5, 0.0) = 0.0");
      Assert (Fix_Math.Max (0.0, 0.0) = 0.0, "Max(0.0, 0.0) = 0.0");
      --  Negative vs positive
      Assert (Fix_Math.Max (-10.0, 10.0) = 10.0, "Max(-10.0, 10.0) = 10.0");

      Assert (Fix_Math.Min (5.5, 3.25) = 3.25, "Min(5.5, 3.25) = 3.25");
      Assert (Fix_Math.Min (3.25, 5.5) = 3.25, "Min(3.25, 5.5) = 3.25");
      Assert (Fix_Math.Min (-5.5, -3.25) = -5.5, "Min(-5.5, -3.25) = -5.5");
      Assert (Fix_Math.Min (5.5, 5.5) = 5.5, "Min(5.5, 5.5) = 5.5");
      --  Zero comparisons
      Assert (Fix_Math.Min (0.0, 5.5) = 0.0, "Min(0.0, 5.5) = 0.0");
      Assert (Fix_Math.Min (-5.5, 0.0) = -5.5, "Min(-5.5, 0.0) = -5.5");
      Assert (Fix_Math.Min (0.0, 0.0) = 0.0, "Min(0.0, 0.0) = 0.0");
      --  Negative vs positive
      Assert (Fix_Math.Min (-10.0, 10.0) = -10.0, "Min(-10.0, 10.0) = -10.0");
   end Run_Test;

   -----------
   -- Suite --
   -----------

   function Suite return AUnit.Test_Suites.Access_Test_Suite is
      Result : constant AUnit.Test_Suites.Access_Test_Suite :=
        AUnit.Test_Suites.New_Suite;
   begin
      Result.Add_Test (new Sqrt_Perfect_Test);
      Result.Add_Test (new Sqrt_Approx_Test);
      Result.Add_Test (new MaxMin_Test);
      return Result;
   end Suite;

end Test_Fixed_Math;
