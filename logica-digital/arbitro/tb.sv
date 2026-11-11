`timescale 1ns/1ps

module tb ();
    
    reg    [3:0]   req;
    wire   [3:0]   grant;
    wire   [1:0]   grant_num;
    wire           available;

    arbitro arb_dut (.req(req), .grant(grant), .grant_num(grant_num), .available(available));


    initial begin
        $sdf_annotate("atrasos_arbitro.sdf", tb.arb_dut, , "sdf_log.txt", "MINIMUM");
        req = 4'b0;
        #160ns;
        $finish();
    end

    initial begin
        $monitor("%4t ns | req = %b | grant = %b | grant_num = %d | available = %b", $time, req, grant, grant_num, available);
    end

    always begin : estimulo_req
        req = req + 1;
        #10;        
    end

endmodule