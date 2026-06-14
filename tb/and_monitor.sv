class and_monitor extends uvm_monitor;

   virtual and_if vif;

   uvm_analysis_port #(and_seq_item) ap;

   `uvm_component_utils(and_monitor)

   function new(string name, uvm_component parent);
      super.new(name,parent);
      ap=new("ap",this);
   endfunction

   function void build_phase(uvm_phase phase);

      if(!uvm_config_db #(virtual and_if)::get(this,"","vif",vif))
         `uvm_fatal("MON","Interface not found")

   endfunction

   task run_phase(uvm_phase phase);

      and_seq_item tr;

      forever begin

         #10;

         tr=and_seq_item::type_id::create("tr");

         tr.a=vif.a;
         tr.b=vif.b;

         ap.write(tr);

      end

   endtask

endclass
