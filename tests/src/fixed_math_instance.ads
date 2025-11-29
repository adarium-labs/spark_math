--------------------------------------------------------------------------------
--  Spark_Math Tests - Fixed-Point Math Package Instance
--  Copyright (c) 2025
--  SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
--------------------------------------------------------------------------------

--  Package: Fixed_Math_Instance
--
--  Purpose: Instantiation of Spark_Math.Fixed with a Q16.16 fixed-point type
--           for use in unit tests and SPARK analysis.
--
--  Design Notes:
--    Defines Fixed_Q16 with 16 fractional bits.
--    Range: approximately -32768.0 to 32768.0
--    Resolution: 2^(-16) ≈ 0.000015
--
--  SPARK Status: Verified
--------------------------------------------------------------------------------

pragma SPARK_Mode (On);

with Spark_Math.Fixed;

package Fixed_Math_Instance is

   --  Q16.16 fixed-point type with 16 fractional bits
   type Fixed_Q16 is delta 2.0**(-16) range -32768.0 .. 32768.0 - 2.0**(-16);

   --  Instantiation of Spark_Math.Fixed for Fixed_Q16
   package Math is new Spark_Math.Fixed (Fixed_Q16);

end Fixed_Math_Instance;
