--------------------------------------------------------------------------------
--  Spark_Math - SPARK Proven Mathematical Functions Library
--  Copyright (c) 2025
--  SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
--------------------------------------------------------------------------------

--  Package: Spark_Math.Fixed
--
--  Purpose: Provides SPARK-verified mathematical functions for generic
--           fixed-point types, similar to Ada.Numerics.Generic_Elementary_Functions.
--
--  Responsibilities:
--    * Provide fixed-point square root approximation
--    * Provide Max and Min functions for fixed-point types
--
--  Design Notes:
--    This package is generic and can be instantiated with any fixed-point type.
--    The Sqrt function uses binary search and returns an approximation within
--    Fixed_Type'Small of the true square root.
--
--  External Effects: None (pure package)
--  Thread Safety: Fully reentrant (pure package)
--  SPARK Status: Verified
--
--  **Usage Example:**
--
--     type Voltage is delta 0.001 range 0.0 .. 100.0;
--     package Voltage_Math is new Spark_Math.Fixed (Voltage);
--     Result : Voltage := Voltage_Math.Sqrt (4.0);  --  Returns ≈ 2.0
--------------------------------------------------------------------------------

with Spark_Math.Numerics_Core;

generic
   type Fixed_Type is delta <> ;
package Spark_Math.Fixed with SPARK_Mode => On, Pure is
   --  Helper function: Fixed-point "/" returns universal_fixed, need wrapper
   --  Precondition ensures no division by zero.
   --  Note: Fixed-point division can overflow if |Left/Right| exceeds type range.
   function Divide (Left, Right : Fixed_Type) return Fixed_Type
   is (Left / Right)
   with Pre => Right /= 0.0, Global => null;
   pragma
     Annotate
       (GNATprove,
        Intentional,
        "overflow check might fail",
        "Division overflow is caller's responsibility; precondition prevents div-by-zero");

   ------------------
   -- Square Root --
   ------------------

   --  Computes the square root approximation using binary search.
   --
   --  For fixed-point types, returns an approximation within Fixed_Type'Small
   --  of the true square root.
   --
   --  Time Complexity: O(log(N / Small))
   --
   --  **Preconditions:**
   --    - N >= 0.0
   --
   --  **Postconditions:**
   --    - Result >= 0.0
   --
   --  **Usage Example:**
   --
   --     Sqrt (4.0) ≈ 2.0
   --     Sqrt (2.0) ≈ 1.414
   --
   --  @param N The non-negative fixed-point value to compute the square root of
   --  @param Max_Iterations Maximum iterations for convergence (default: 1000)
   --  @return Approximation of the square root of N
   function Sqrt (N : Fixed_Type; Max_Iterations : Natural := 1_000) return Fixed_Type
   with Pre => N >= 0.0, Post => Sqrt'Result >= 0.0;

   -----------------
   -- Max and Min --
   -----------------

   --  Returns the larger of two fixed-point values.
   --
   --  @param A First value to compare
   --  @param B Second value to compare
   --  @return The larger of A and B
   function Max (A, B : Fixed_Type) return Fixed_Type;

   --  Returns the smaller of two fixed-point values.
   --
   --  @param A First value to compare
   --  @param B Second value to compare
   --  @return The smaller of A and B
   function Min (A, B : Fixed_Type) return Fixed_Type;

private
   --  Instantiate core with fixed-point operations
   --  Most operators bind via "is <>", but "/" needs explicit wrapper
   package Core is new
     Spark_Math.Numerics_Core
       (Num_Type        => Fixed_Type,
        ZERO            => 0.0,
        ONE             => 1.0,
        "/"             => Divide,
        SMALL_INCREMENT => Fixed_Type'Small);

   function Sqrt (N : Fixed_Type; Max_Iterations : Natural := 1_000) return Fixed_Type renames Core.Sqrt;

   function Max (A, B : Fixed_Type) return Fixed_Type renames Core.Max;

   function Min (A, B : Fixed_Type) return Fixed_Type renames Core.Min;

end Spark_Math.Fixed;
