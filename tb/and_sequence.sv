class and_sequence extends uvm_sequence #(and_seq_item);

   `uvm_object_utils(and_sequence)

   function new(string name="and_sequence");
      super.new(name);
   endfunction

   task body();

      repeat(10)
      begin
         req = and_seq_item::type_id::create("req");

         start_item(req);
         assert(req.randomize());
         finish_item(req);
      end

   endtask

endclass
