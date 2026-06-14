
class and_agent extends uvm_agent;

   and_driver drv;
   uvm_sequencer #(and_seq_item) seqr;
   and_monitor mon;

   `uvm_component_utils(and_agent)

   function new(string name, uvm_component parent);
      super.new(name,parent);
   endfunction

   function void build_phase(uvm_phase phase);

      drv  = and_driver::type_id::create("drv",this);
      seqr = uvm_sequencer#(and_seq_item)::type_id::create("seqr",this);
      mon  = and_monitor::type_id::create("mon",this);

   endfunction

   function void connect_phase(uvm_phase phase);

      drv.seq_item_port.connect(seqr.seq_item_export);

   endfunction

endclass
