// Bus-level regression for the Rev.B 8 MiB variant; SPDX-License-Identifier: GPL-3.0-or-later
`timescale 1ns/1ps
module autoconfig_tb;
reg clk=0, rst=1, as_n=1, uds=1, lds=1, rw=1, off=0, host_drive=0;
reg ext_cfg=0;
reg [23:0] addr=0;
reg [3:0] data=0;
wire [3:0] bus;
wire cfgo, oe, ras, uc, lc, we_n;
wire [11:0] ma;
assign bus=host_drive ? data : 4'bz;
wire cfgi=off ? 1'b1 : ext_cfg;
gottagofast dut(clk,rst,cfgi,uds,lds,as_n,rw,bus,addr[23:1],ma,cfgo,ras,uc,lc,oe,we_n);
always #70 clk=~clk;
task idle_cycle;
 begin
  @(posedge clk); #3; as_n=0;
  @(posedge clk); #3; as_n=1; uds=1; lds=1; host_drive=0; rw=1;
  @(negedge clk); #3;
 end
endtask
task power_reset;
 begin
  rst=0; repeat(4) @(posedge clk); #5; rst=1; repeat(4) @(posedge clk);
  idle_cycle;
 end
endtask
task read_cfg(input [23:0] a,input [3:0] expected);
 begin
  @(negedge clk); #3; addr=a; as_n=0; rw=1; uds=0;
  @(posedge clk); #5; if(bus!==expected) $fatal(1,"cfg %h = %b expected %b",a,bus,expected);
  as_n=1; uds=1; @(negedge clk); #3;
 end
endtask
task configure;
 begin
  @(posedge clk); #4; addr=24'he80048;rw=0;as_n=0;host_drive=1;data=4'h2;
  #5;uds=0; @(negedge clk); #5; as_n=1;uds=1;host_drive=0;rw=1;
  @(posedge clk); #4;
 end
endtask
task probe(input [23:0] a,input upper,input lower,input isread,input hit);
 reg saw_upper,saw_lower,saw_ras;
 integer i;
 begin
  @(posedge clk); #4; addr=a;rw=isread;as_n=0;uds=~upper;lds=~lower;
  @(negedge clk); #5;
  if(oe!==!hit)$fatal(1,"RAM buffer OE at %h",a);
  if(hit && !isread && we_n!==0)$fatal(1,"write enable");
  saw_upper=0;saw_lower=0;saw_ras=0;
  for(i=0;i<4;i=i+1)begin
   @(posedge clk); #5; saw_ras=saw_ras|!ras;saw_upper=saw_upper|!uc;saw_lower=saw_lower|!lc;
  end
  if(hit && (!saw_ras || saw_upper!==upper || saw_lower!==lower))$fatal(1,"DRAM strobes at %h",a);
  as_n=1;uds=1;lds=1;rw=1; #5;
  if(oe!==1)$fatal(1,"bus release");
  repeat(4)@(posedge clk);
 end
endtask
initial begin
 power_reset;
 ext_cfg=1; idle_cycle; read_cfg(24'he80000,4'hz);
 ext_cfg=0; idle_cycle; read_cfg(24'he80000,4'he);read_cfg(24'he80002,4'h0); // 8 MiB
 configure;
 read_cfg(24'he80000,4'hz);
 probe(24'h200000,1,1,1,1);probe(24'h500042,1,0,0,1);probe(24'h9ffffe,0,1,0,1);
 probe(24'h1ffffe,1,1,1,0);probe(24'ha00000,1,1,1,0);probe(24'hda2000,1,1,1,0);
 off=1; ext_cfg=0; power_reset;
 read_cfg(24'he80000,4'hz);configure;probe(24'h200000,1,1,1,0);probe(24'h9ffffe,1,1,1,0);
 $display("PASS: Autoconfig, 8 MiB endpoints, byte strobes, IDE address isolation, local OFF, external CFGIN and bus release.");
 $finish;
end
endmodule
