class and_env extends uvm_env;

   and_agent agt;
   and_scoreboard sco;

   `uvm_component_utils(and_env)

   function new(string name, uvm_component parent);
      super.new(name,parent);
   endfunction

   function void build_phase(uvm_phase phase);

      agt = and_agent::type_id::create("agt",this);
      sco = and_scoreboard::type_id::create("sco",this);

   endfunction

   function void connect_phase(uvm_phase phase);

      agt.mon.ap.connect(sco.imp);

   endfunction

endclass
