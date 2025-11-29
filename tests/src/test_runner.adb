--------------------------------------------------------------------------------
--  Spark_Math Tests - Test Runner
--  Copyright (c) 2025
--  SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
--------------------------------------------------------------------------------

--  Procedure: Test_Runner
--
--  Purpose: Main entry point for running all Spark_Math unit tests.
--           Uses AUnit framework with text output.
--------------------------------------------------------------------------------

with AUnit.Reporter.Text;
with AUnit.Run;
with Test_Suite;

procedure Test_Runner is
   procedure Run_All_Tests is new AUnit.Run.Test_Runner (Test_Suite.Suite);
   Text_Reporter : AUnit.Reporter.Text.Text_Reporter;
begin
   Run_All_Tests (Text_Reporter);
end Test_Runner;
