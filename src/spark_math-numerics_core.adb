--------------------------------------------------------------------------------
--  Spark_Math - SPARK Proven Mathematical Functions Library
--  Copyright (c) 2025
--  SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
--------------------------------------------------------------------------------

--  Package Body: Spark_Math.Numerics_Core
--
--  Implementation of the core numeric algorithms.
--------------------------------------------------------------------------------

package body Spark_Math.Numerics_Core
  with SPARK_Mode => On
is

   ----------
   -- Sqrt --
   ----------

   function Sqrt (N : Num_Type; Max_Iterations : Natural := 1_000) return Num_Type is
      --  Local constants (computed in function to satisfy Pure constraint)
      TWO  : constant Num_Type := ONE + ONE;
      FOUR : constant Num_Type := TWO + TWO;

      Lower_Bound     : Num_Type := ZERO;
      Upper_Bound     : Num_Type := N;
      Midpoint        : Num_Type;
      Iteration_Count : Natural := 0;
   begin
      --  For 0 < N < 1: sqrt(N) > N, so use Upper_Bound := ONE
      --  For N >= 1: sqrt(N) <= N
      if N > ZERO and then N <= ONE then
         Upper_Bound := ONE;
      elsif N >= FOUR then
         --  Optimization: sqrt(x) <= x/2 + 1 for x >= 4
         Upper_Bound := N / TWO + ONE;
      end if;

      --  Binary search for floor(√N)
      while Lower_Bound + SMALL_INCREMENT <= Upper_Bound and then Iteration_Count < Max_Iterations loop
         pragma Loop_Invariant (Lower_Bound >= ZERO);
         pragma Loop_Invariant (Upper_Bound >= ZERO);
         pragma Loop_Variant (Increases => Iteration_Count);

         Iteration_Count := Iteration_Count + 1;

         --  Calculate midpoint avoiding overflow
         Midpoint := Lower_Bound + (Upper_Bound - Lower_Bound) / TWO;

         --  Compare Midpoint² with N, but avoid overflow using division
         if Midpoint > ZERO and then Midpoint <= N / Midpoint then
            Lower_Bound := Midpoint + SMALL_INCREMENT;
         elsif not (Midpoint > ZERO) then
            Lower_Bound := SMALL_INCREMENT;
         else
            Upper_Bound := Midpoint - SMALL_INCREMENT;
         end if;
      end loop;

      --  Return the largest value whose square <= N
      --  Use division to avoid overflow: R² <= N  ≡  R <= N/R (for R > 0)
      if Upper_Bound > ZERO and then Upper_Bound <= N / Upper_Bound then
         return Upper_Bound;
      elsif Lower_Bound > ZERO then
         declare
            Candidate_Result : constant Num_Type := Lower_Bound - SMALL_INCREMENT;
         begin
            if Candidate_Result > ZERO and then Candidate_Result <= N / Candidate_Result then
               return Candidate_Result;
            else
               return ZERO;
            end if;
         end;
      else
         return ZERO;
      end if;
   end Sqrt;

end Spark_Math.Numerics_Core;
