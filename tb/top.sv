module top;

import uvm_pkg::*;
import and_pkg::*;

and_if vif();

and_gate dut(
   .a(vif.a),
   .b(vif.b),
   .y(vif.y)
);

initial begin

   uvm_config_db #(virtual and_if)::set(null,
                                        "*",
                                        "vif",
                                        vif);

   run_test("and_test");

end

endmodule
