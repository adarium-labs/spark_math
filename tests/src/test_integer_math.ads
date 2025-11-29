--------------------------------------------------------------------------------
--  Spark_Math Tests - Unit Test Suite for Integer Math Functions
--  Copyright (c) 2025
--  SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
--------------------------------------------------------------------------------

--  Package: Test_Integer_Math
--
--  Purpose: AUnit test suite for Spark_Math.Integer package functions.
--
--  Responsibilities:
--    * Test Sqrt with perfect squares and floor cases
--    * Test Power with basic and edge cases
--    * Test GCD with various input patterns
--    * Test Max and Min functions
--
--  SPARK Status: Not Applicable (test code)
--------------------------------------------------------------------------------

with AUnit.Test_Suites;

package Test_Integer_Math is

   --  Returns the test suite containing all integer math tests.
   --  @return Access to the test suite
   function Suite return AUnit.Test_Suites.Access_Test_Suite;

end Test_Integer_Math;
