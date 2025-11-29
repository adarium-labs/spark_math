--------------------------------------------------------------------------------
--  Spark_Math Tests - Main Test Suite (Body)
--  Copyright (c) 2025
--  SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
--------------------------------------------------------------------------------

with Test_Integer_Math;
with Test_Fixed_Math;

package body Test_Suite is

   function Suite return AUnit.Test_Suites.Access_Test_Suite is
      Test_Result : constant AUnit.Test_Suites.Access_Test_Suite :=
        AUnit.Test_Suites.New_Suite;
   begin
      Test_Result.Add_Test (Test_Integer_Math.Suite);
      Test_Result.Add_Test (Test_Fixed_Math.Suite);
      return Test_Result;
   end Suite;

end Test_Suite;
