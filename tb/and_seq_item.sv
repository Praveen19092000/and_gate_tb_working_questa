class and_seq_item extends uvm_sequence_item;

   rand bit a;
   rand bit b;

   `uvm_object_utils(and_seq_item)

   function new(string name="and_seq_item");
      super.new(name);
   endfunction

endclass
