class and_driver extends uvm_driver #(and_seq_item);

   virtual and_if vif;

   `uvm_component_utils(and_driver)

   function new(string name, uvm_component parent);
      super.new(name,parent);
   endfunction

   function void build_phase(uvm_phase phase);
      super.build_phase(phase);

      if(!uvm_config_db #(virtual and_if)::get(this,"","vif",vif))
         `uvm_fatal("DRV","Interface not found")
   endfunction

   task run_phase(uvm_phase phase);

      forever begin

         seq_item_port.get_next_item(req);

         vif.a = req.a;
         vif.b = req.b;

         #10;

         seq_item_port.item_done();

      end

   endtask

endclass
