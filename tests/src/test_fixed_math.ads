--------------------------------------------------------------------------------
--  Spark_Math Tests - Unit Test Suite for Fixed-Point Math Functions
--  Copyright (c) 2025
--  SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
--------------------------------------------------------------------------------

--  Package: Test_Fixed_Math
--
--  Purpose: AUnit test suite for Spark_Math.Fixed package functions.
--
--  Responsibilities:
--    * Test Sqrt with perfect squares and approximations
--    * Test Max and Min functions with fixed-point values
--
--  SPARK Status: Not Applicable (test code)
--------------------------------------------------------------------------------

with AUnit.Test_Suites;

package Test_Fixed_Math is

   --  Returns the test suite containing all fixed-point math tests.
   --  @return Access to the test suite
   function Suite return AUnit.Test_Suites.Access_Test_Suite;

end Test_Fixed_Math;
