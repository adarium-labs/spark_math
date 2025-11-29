--------------------------------------------------------------------------------
--  Spark_Math Tests - Integer Math Package Instance
--  Copyright (c) 2025
--  SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
--------------------------------------------------------------------------------

--  Package: Integer_Math_Instance
--
--  Purpose: Instantiation of Spark_Math.Integer with Standard.Integer
--           for use in unit tests and SPARK analysis.
--
--  SPARK Status: Verified
--------------------------------------------------------------------------------

pragma SPARK_Mode (On);

with Spark_Math.Integer;

package Integer_Math_Instance is new Spark_Math.Integer (Integer);
