--------------------------------------------------------------------------------
--  Spark_Math Tests - Main Test Suite
--  Copyright (c) 2025
--  SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
--------------------------------------------------------------------------------

--  Package: Test_Suite
--
--  Purpose: Aggregates all individual test suites into a single master suite.
--
--  Responsibilities:
--    * Combine Test_Integer_Math and Test_Fixed_Math suites
--    * Provide single entry point for test runner
--
--  SPARK Status: Not Applicable (test code)
--------------------------------------------------------------------------------

with AUnit.Test_Suites;

package Test_Suite is

   --  Returns the master test suite containing all sub-suites.
   --  @return Access to the combined test suite
   function Suite return AUnit.Test_Suites.Access_Test_Suite;

end Test_Suite;
