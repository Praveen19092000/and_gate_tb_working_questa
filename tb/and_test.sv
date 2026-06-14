class and_test extends uvm_test;

   and_env env;

   `uvm_component_utils(and_test)

   function new(string name, uvm_component parent);
      super.new(name,parent);
   endfunction

   function void build_phase(uvm_phase phase);

      env = and_env::type_id::create("env",this);

   endfunction

   task run_phase(uvm_phase phase);

      and_sequence seq;

      phase.raise_objection(this);

      seq = and_sequence::type_id::create("seq");

      seq.start(env.agt.seqr);

      #100;

      phase.drop_objection(this);

   endtask

endclass
