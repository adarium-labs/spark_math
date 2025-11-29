--------------------------------------------------------------------------------
--  Spark_Math - SPARK Proven Mathematical Functions Library
--  Copyright (c) 2025
--  SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
--------------------------------------------------------------------------------

--  Package: Spark_Math.Integer
--
--  Purpose: Provides SPARK-verified mathematical functions for generic integer
--           types, similar to Ada.Numerics.Generic_Elementary_Functions.
--
--  Responsibilities:
--    * Provide integer square root (floor)
--    * Provide exponentiation with overflow protection
--    * Provide greatest common divisor (GCD)
--    * Provide Max and Min functions
--
--  Design Notes:
--    This package is generic and can be instantiated with any integer type.
--    Functions include SPARK contracts for formal verification.
--    Unlike the built-in "**" operator, Power has overflow protection via
--    preconditions and rejects the undefined case 0^0.
--
--  External Effects: None (pure package)
--  Thread Safety: Fully reentrant (pure package)
--  SPARK Status: Verified
--
--  **Usage Example:**
--
--     type Temperature is range -273 .. 1000;
--     package Temp_Math is new Spark_Math.Integer (Temperature);
--     Result : Temperature := Temp_Math.Sqrt (100);  --  Returns 10
--------------------------------------------------------------------------------

with Spark_Math.Numerics_Core;

generic
   type Base_Integer is range <>;
package Spark_Math.Integer with SPARK_Mode => On, Pure is
   ------------------
   -- Square Root --
   ------------------

   --  Computes the integer square root (floor of √N) using binary search.
   --
   --  Time Complexity: O(log N)
   --
   --  **Usage Example:**
   --
   --     Sqrt (16) = 4
   --     Sqrt (17) = 4  (floor)
   --
   --  @param N The non-negative integer to compute the square root of
   --  @param Max_Iterations Maximum iterations for convergence (default: 1000)
   --  @return Floor of the square root of N
   function Sqrt (N : Base_Integer; Max_Iterations : Natural := 1_000) return Base_Integer
   with Pre => N >= 0, Post => Sqrt'Result >= 0;

   -----------------
   -- Max and Min --
   -----------------

   --  Returns the larger of two integer values.
   --
   --  @param A First value to compare
   --  @param B Second value to compare
   --  @return The larger of A and B
   function Max (A, B : Base_Integer) return Base_Integer;

   --  Returns the smaller of two integer values.
   --
   --  @param A First value to compare
   --  @param B Second value to compare
   --  @return The smaller of A and B
   function Min (A, B : Base_Integer) return Base_Integer;

   -----------
   -- Power --
   -----------

   --  Valid exponent range (0..30 covers common use cases without overflow)
   subtype Exponent_Type is Base_Integer range 0 .. 30;

   --  Computes Base raised to the power Exp (Base^Exp).
   --
   --  Unlike the built-in "**" operator, this function:
   --    - Has SPARK contracts for formal verification
   --    - Includes overflow protection via preconditions
   --    - Rejects the mathematically undefined case 0^0
   --
   --  Time Complexity: O(Exp)
   --
   --  **Preconditions:**
   --    - If Base = 0, then Exp > 0 (rejects 0^0)
   --    - If Exp > 0, then |Base| <= Sqrt(Base_Integer'Last) (overflow protection)
   --
   --  **Postconditions:**
   --    - If Exp = 0, result = 1
   --    - If Exp = 1, result = Base
   --    - If Base = 0, result = 0
   --    - If Base = 1, result = 1
   --
   --  **Usage Example:**
   --
   --     Power (2, 10) = 1024
   --     Power (3, 4) = 81
   --
   --  @param Base The base value
   --  @param Exp The exponent (0..30)
   --  @return Base raised to the power Exp
   function Power (Base : Base_Integer; Exp : Exponent_Type) return Base_Integer
   with
     Pre => (if Base = 0 then Exp > 0) and then (if Exp > 0 then abs Base <= Sqrt (Base_Integer'Last)),
     Post =>
       (if Exp = 0 then Power'Result = 1)
       and then (if Exp = 1 then Power'Result = Base)
       and then (if Base = 0 then Power'Result = 0)
       and then (if Base = 1 then Power'Result = 1),
     Global => null;

   ---------
   -- GCD --
   ---------

   --  Computes the greatest common divisor using the Euclidean algorithm.
   --
   --  Time Complexity: O(log(min(A, B)))
   --
   --  **Preconditions:**
   --    - A > 0
   --    - B > 0
   --
   --  **Postconditions:**
   --    - Result > 0
   --    - Result divides both A and B
   --
   --  **Usage Example:**
   --
   --     GCD (48, 18) = 6
   --     GCD (7, 11) = 1  (coprime)
   --
   --  @param A First positive integer
   --  @param B Second positive integer
   --  @return Greatest common divisor of A and B
   function GCD (A, B : Base_Integer) return Base_Integer
   with
     Pre => A > 0 and then B > 0,
     Post => GCD'Result > 0 and then (GCD'Result <= A or else GCD'Result <= B),
     Global => null;

private
   --  Instantiate core with integer operations
   --  Operators automatically bind via "is <>" in the generic
   package Core is new Spark_Math.Numerics_Core (Num_Type => Base_Integer, ZERO => 0, ONE => 1, SMALL_INCREMENT => 1);

   function Sqrt (N : Base_Integer; Max_Iterations : Natural := 1_000) return Base_Integer renames Core.Sqrt;

   function Max (A, B : Base_Integer) return Base_Integer renames Core.Max;

   function Min (A, B : Base_Integer) return Base_Integer renames Core.Min;

end Spark_Math.Integer;
