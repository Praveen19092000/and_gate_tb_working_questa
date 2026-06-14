class and_scoreboard extends uvm_scoreboard;

   uvm_analysis_imp #(and_seq_item,and_scoreboard) imp;

   `uvm_component_utils(and_scoreboard)

   function new(string name, uvm_component parent);
      super.new(name,parent);
      imp=new("imp",this);
   endfunction

   function void write(and_seq_item tr);

      bit exp;

      exp = tr.a & tr.b;

      `uvm_info("SCO",
                $sformatf("a=%0b b=%0b expected=%0b",
                          tr.a,tr.b,exp),
                UVM_LOW)

   endfunction

endclass
