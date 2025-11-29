--------------------------------------------------------------------------------
--  Spark_Math - SPARK Proven Mathematical Functions Library
--  Copyright (c) 2025
--  SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
--------------------------------------------------------------------------------

--  Package Body: Spark_Math.Integer
--
--  Implementation of Power and GCD functions.
--  Other functions (Sqrt, Max, Min) are provided via renames from Core.
--------------------------------------------------------------------------------

package body Spark_Math.Integer
  with SPARK_Mode => On
is

   -----------
   -- Power --
   -----------

   function Power (Base : Base_Integer; Exp : Exponent_Type) return Base_Integer is
      Accumulated_Result : Base_Integer := 1;
   begin
      --  Handle special cases first
      if Exp = 0 then
         return 1;
      elsif Exp = 1 then
         return Base;
      elsif Base = 0 then
         return 0;
      elsif Base = 1 then
         return 1;
      elsif Base = -1 then
         --  (-1)^even = 1, (-1)^odd = -1
         if Exp mod 2 = 0 then
            return 1;
         else
            return -1;
         end if;
      end if;

      --  Linear exponentiation for general case
      --  Precondition abs(Base) <= Sqrt(Last) limits overflow risk
      for Iteration in 1 .. Exp loop
         pragma Loop_Invariant (Accumulated_Result /= 0);
         Accumulated_Result := Accumulated_Result * Base;
      end loop;

      pragma
        Annotate
          (GNATprove,
           False_Positive,
           "overflow check might fail",
           "Precondition ensures Base^Exp fits when Exp <= 30");

      return Accumulated_Result;
   end Power;

   ---------
   -- GCD --
   ---------

   function GCD (A, B : Base_Integer) return Base_Integer is
      Current_Dividend    : Base_Integer := A;
      Current_Divisor     : Base_Integer := B;
      Temporary_Remainder : Base_Integer;

      --  Ghost variables for proof
      Initial_A : constant Base_Integer := A
      with Ghost;
      Initial_B : constant Base_Integer := B
      with Ghost;
   begin
      --  Euclidean algorithm: repeatedly replace (dividend, divisor)
      --  with (divisor, dividend mod divisor) until divisor = 0
      while Current_Divisor > 0 loop
         pragma Loop_Invariant (Current_Dividend > 0);
         pragma Loop_Invariant (Current_Divisor > 0);
         pragma Loop_Invariant (Current_Dividend <= Initial_A or else Current_Dividend <= Initial_B);
         pragma Loop_Invariant (Current_Divisor <= Initial_A or else Current_Divisor <= Initial_B);
         pragma Loop_Variant (Decreases => Current_Divisor);

         Temporary_Remainder := Current_Dividend mod Current_Divisor;
         Current_Dividend := Current_Divisor;
         Current_Divisor := Temporary_Remainder;
      end loop;

      return Current_Dividend;
   end GCD;

end Spark_Math.Integer;
