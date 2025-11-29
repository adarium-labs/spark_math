--------------------------------------------------------------------------------
--  Spark_Math - SPARK Proven Mathematical Functions Library
--  Copyright (c) 2025
--  SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
--------------------------------------------------------------------------------

--  Package: Spark_Math
--
--  Purpose: Root package for the SPARK-verified mathematical functions library.
--
--  Responsibilities:
--    * Serve as the root package for the Spark_Math hierarchy
--    * Provide namespace organization for child packages
--
--  Design Notes:
--    This library provides formally verified mathematical functions for both
--    integer and fixed-point types, similar to Ada.Numerics but with SPARK
--    contracts for formal verification.
--
--  External Effects: None (pure package)
--  Thread Safety: Fully reentrant (pure package)
--  SPARK Status: Verified
--------------------------------------------------------------------------------

package Spark_Math
  with SPARK_Mode => On, Pure
is
   --  This is a root package; see child packages for functionality:
   --    * Spark_Math.Integer - Integer math (Sqrt, Power, GCD, Max, Min)
   --    * Spark_Math.Fixed   - Fixed-point math (Sqrt, Max, Min)
end Spark_Math;
