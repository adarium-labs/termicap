-------------------------------------------------------------------------------
--  Test_Support - Helpers shared by the Termicap unit tests
--
--  Copyright (c) 2026 Termicap Contributors
--  SPDX-License-Identifier: Apache-2.0
-------------------------------------------------------------------------------

package body Test_Support is

   function Opaque (Value : Value_Type) return Value_Type is
   begin
      return Value;
   end Opaque;

end Test_Support;
