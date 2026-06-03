`timescale 1ns/1ps

module pipeline_control(

    input logic stall,

    output logic pc_write,
    output logic if_id_write,
    output logic insert_bubble

);

always_comb begin

    if(stall) begin

        pc_write      = 1'b0;
        if_id_write   = 1'b0;
        insert_bubble = 1'b1;

    end
    else begin

        pc_write      = 1'b1;
        if_id_write   = 1'b1;
        insert_bubble = 1'b0;

    end

end

endmodule