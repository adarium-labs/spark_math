--------------------------------------------------------------------------------
--  Spark_Math - SPARK Proven Mathematical Functions Library
--  Copyright (c) 2025
--  SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
--------------------------------------------------------------------------------

--  Package: Spark_Math.Numerics_Core
--
--  Purpose: Core generic package providing algorithm implementations for both
--           integer and fixed-point numeric types.
--
--  Responsibilities:
--    * Implement binary search square root algorithm
--    * Provide generic Max and Min functions
--    * Support any numeric type via generic formal parameters
--
--  Design Notes:
--    This is an internal implementation package. Users should instantiate
--    Spark_Math.Integer or Spark_Math.Fixed for type-specific APIs.
--    The package uses generic formal parameters to work with any numeric type
--    that provides the required operators and constants.
--
--  External Effects: None (pure package)
--  Thread Safety: Fully reentrant (pure package)
--  SPARK Status: Verified
--------------------------------------------------------------------------------

generic
   type Num_Type is private;

   --  Identity constants for the numeric type
   ZERO : Num_Type;  --  Additive identity (0 for integers, 0.0 for fixed)
   ONE : Num_Type;  --  Multiplicative identity (1 for integers, 1.0 for fixed)

   --  Comparison operators (use default operators with is <>)
   with function "<=" (Left, Right : Num_Type) return Boolean is <>;
   with function ">" (Left, Right : Num_Type) return Boolean is <>;
   with function ">=" (Left, Right : Num_Type) return Boolean is <>;

   --  Arithmetic operators
   with function "+" (Left, Right : Num_Type) return Num_Type is <>;
   with function "-" (Left, Right : Num_Type) return Num_Type is <>;
   with function "/" (Left, Right : Num_Type) return Num_Type is <>;

   --  Smallest increment (1 for integers, 'Small for fixed-point)
   SMALL_INCREMENT : Num_Type;

package Spark_Math.Numerics_Core with SPARK_Mode => On, Pure
is
   ------------------
   -- Square Root --
   ------------------

   --  Computes the integer square root (floor of √N) using binary search.
   --
   --  For integer types, returns floor(√N).
   --  For fixed-point types, returns approximation within SMALL_INCREMENT.
   --
   --  Time Complexity: O(log N)
   --
   --  **Preconditions:**
   --    - N >= ZERO
   --
   --  **Postconditions:**
   --    - Result >= ZERO
   --
   --  **Usage Example:**
   --
   --     Result := Sqrt (16);  --  Returns 4
   --     Result := Sqrt (17);  --  Returns 4 (floor)
   --
   --  @param N The non-negative value to compute the square root of
   --  @param Max_Iterations Maximum iterations for convergence (default: 1000)
   --  @return Floor of the square root of N
   function Sqrt (N : Num_Type; Max_Iterations : Natural := 1_000) return Num_Type
   with Pre => N >= ZERO, Post => Sqrt'Result >= ZERO, Global => null;

   -----------------
   -- Max and Min --
   -----------------

   --  Returns the larger of two values.
   --
   --  @param A First value to compare
   --  @param B Second value to compare
   --  @return The larger of A and B
   function Max (A, B : Num_Type) return Num_Type
   is (if A >= B then A else B)
   with Post => Max'Result >= A and then Max'Result >= B, Global => null;

   --  Returns the smaller of two values.
   --
   --  @param A First value to compare
   --  @param B Second value to compare
   --  @return The smaller of A and B
   function Min (A, B : Num_Type) return Num_Type
   is (if A <= B then A else B)
   with Post => Min'Result <= A and then Min'Result <= B, Global => null;

end Spark_Math.Numerics_Core;
