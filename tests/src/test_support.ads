-------------------------------------------------------------------------------
--  Test_Support - Helpers shared by the Termicap unit tests
--
--  Copyright (c) 2026 Termicap Contributors
--  SPDX-License-Identifier: Apache-2.0
-------------------------------------------------------------------------------

--  @summary
--  Identity helper that keeps GNAT from folding assertions on constants.
--
--  GNAT (-gnatwc) folds comparisons between static constants, enumeration
--  literals and literal array elements, and reports them as "condition is
--  always True". Routing the operand through Opaque hides its value from the
--  front end, so the assertion is evaluated at run time and the warning goes
--  away. The check itself is unchanged: the same declared value is compared.

package Test_Support is

   generic
      type Value_Type (<>) is private;
   function Opaque (Value : Value_Type) return Value_Type;
   --  Returns Value unchanged; the call is not folded at compile time.

end Test_Support;
