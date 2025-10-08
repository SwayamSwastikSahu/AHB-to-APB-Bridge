`timescale 1ns / 1ps

module top_tb();

reg hclk, hresetn;
wire hready_out, hwrite, hready_in;
wire [31:0] hr_data, haddr, hwdata, paddr, pwdata, paddrout, pwdataout, pr_data;  // pr_data as wire
wire [1:0] hresp, htrans;
wire penable, pwrite, pwriteout, penableout;
wire [2:0] psel, pselout;

// Module instantiations
AHB_Master ahb (.Hclk(hclk), .Hresetn(hresetn), .Hresp(hresp), .Hrdata(hr_data), .Hwrite(hwrite), .Hreadyin(hready_in), .Hreadyout(hready_out), .Htrans(htrans), .Hwdata(hwdata), .Haddr(haddr));

Bridge_Top bridge (.Hclk(hclk), .Hresetn(hresetn), .Hwrite(hwrite), .Hreadyin(hready_in), .Hwdata(hwdata), .Haddr(haddr), .Htrans(htrans), .Prdata(pr_data), .Penable(penable), .Pwrite(pwrite), .Pselx(psel), .Paddr(paddr), .Pwdata(pwdata), .Hreadyout(hready_out), .Hresp(hresp), .Hrdata(hr_data));

APB_Interface apb (.Pwrite(pwrite), .Pselx(psel), .Penable(penable), .Paddr(paddr), .Pwdata(pwdata), .Pwriteout(pwriteout), .Pselxout(pselout), .Penableout(penableout), .Paddrout(paddrout), .Pwdataout(pwdataout), .Prdata(pr_data));


// Clock
initial begin
    hclk = 0;
    forever #10 hclk = ~hclk;
end

// Test
initial begin
    hresetn = 0;
    #100;
    hresetn = 1;
    
    // Run all tests
    ahb.single_write();
    #100;
    
    ahb.single_read();
    #100;
    
    ahb.burst_write();
    #100;
    
    ahb.burst_read();
    #100;
    
    $finish;
end

endmodule