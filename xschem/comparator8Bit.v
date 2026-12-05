// sch_path: /home/rexy/project/comparator/xschem/comparator8Bit.sch
module comparator8Bit
(
  output wire GT,
  output wire EQ,
  output wire LT,
  input wire B6,
  input wire B5,
  input wire B4,
  input wire B3,
  input wire B2,
  input wire B1,
  input wire B0,
  input wire A7,
  input wire B7,
  input wire A6,
  input wire A5,
  input wire A4,
  input wire A3,
  input wire A2,
  input wire A1,
  input wire A0,
  input wire VDD,
  input wire GND
);
wire NA7 ;
wire net10 ;
wire net11 ;
wire net12 ;
wire net13 ;
wire net14 ;
wire net15 ;
wire net16 ;
wire net17 ;
wire net18 ;
wire net19 ;
wire net20 ;
wire net21 ;
wire net22 ;
wire net1 ;
wire net2 ;
wire net3 ;
wire net4 ;
wire net5 ;
wire net6 ;
wire net7 ;
wire net8 ;
wire net9 ;

sky130_fd_sc_hd__a22oi_1
x1 ( 
 .A1( B7 ),
 .A2( NA7 ),
 .B1( A6 ),
 .B2( net15 ),
 .Y( net1 )
);


sky130_fd_sc_hd__o22ai_1
x2 ( 
 .A1( net15 ),
 .A2( A6 ),
 .B1( A5 ),
 .B2( net16 ),
 .Y( net2 )
);


sky130_fd_sc_hd__a22oi_1
x3 ( 
 .A1( net16 ),
 .A2( A5 ),
 .B1( A4 ),
 .B2( net17 ),
 .Y( net22 )
);


sky130_fd_sc_hd__o22ai_1
x4 ( 
 .A1( net17 ),
 .A2( A4 ),
 .B1( A3 ),
 .B2( net18 ),
 .Y( net3 )
);


sky130_fd_sc_hd__a22oi_1
x5 ( 
 .A1( net18 ),
 .A2( A3 ),
 .B1( A2 ),
 .B2( net19 ),
 .Y( net5 )
);


sky130_fd_sc_hd__o22ai_1
x6 ( 
 .A1( net19 ),
 .A2( A2 ),
 .B1( A1 ),
 .B2( net20 ),
 .Y( net4 )
);


sky130_fd_sc_hd__a22oi_1
x7 ( 
 .A1( net20 ),
 .A2( A1 ),
 .B1( A0 ),
 .B2( net21 ),
 .Y( net6 )
);


sky130_fd_sc_hd__o22ai_1
x8 ( 
 .A1( net21 ),
 .A2( A0 ),
 .B1( B7 ),
 .B2( NA7 ),
 .Y( net7 )
);


sky130_fd_sc_hd__o21ai_1
x9 ( 
 .A1( net2 ),
 .A2( net22 ),
 .B1( net1 ),
 .Y( net8 )
);


sky130_fd_sc_hd__nor2_1
x10 ( 
 .A( net2 ),
 .B( net3 ),
 .Y( net9 )
);


sky130_fd_sc_hd__o21ai_1
x11 ( 
 .A1( net6 ),
 .A2( net4 ),
 .B1( net5 ),
 .Y( net10 )
);


sky130_fd_sc_hd__nor2_1
x12 ( 
 .A( net4 ),
 .B( net7 ),
 .Y( net11 )
);


sky130_fd_sc_hd__a21oi_1
x13 ( 
 .A1( net10 ),
 .A2( net9 ),
 .B1( net8 ),
 .Y( net12 )
);


sky130_fd_sc_hd__nand2_1
x14 ( 
 .A( net9 ),
 .B( net11 ),
 .Y( net13 )
);


sky130_fd_sc_hd__nor2_1
x15 ( 
 .A( B7 ),
 .B( NA7 ),
 .Y( net14 )
);


sky130_fd_sc_hd__nor2_1
x16 ( 
 .A( net12 ),
 .B( net14 ),
 .Y( GT )
);


sky130_fd_sc_hd__nor2b_1
x17 ( 
 .A( net13 ),
 .B_N( net12 ),
 .Y( EQ )
);


sky130_fd_sc_hd__o21a_1
x18 ( 
 .A1( net12 ),
 .A2( net14 ),
 .B1( net13 ),
 .X( LT )
);


sky130_fd_sc_hd__inv_1
x19 ( 
 .A( B6 ),
 .Y( net15 )
);


sky130_fd_sc_hd__inv_1
x20 ( 
 .A( B5 ),
 .Y( net16 )
);


sky130_fd_sc_hd__inv_1
x21 ( 
 .A( B4 ),
 .Y( net17 )
);


sky130_fd_sc_hd__inv_1
x22 ( 
 .A( B3 ),
 .Y( net18 )
);


sky130_fd_sc_hd__inv_1
x23 ( 
 .A( B2 ),
 .Y( net19 )
);


sky130_fd_sc_hd__inv_1
x24 ( 
 .A( B1 ),
 .Y( net20 )
);


sky130_fd_sc_hd__inv_1
x25 ( 
 .A( B0 ),
 .Y( net21 )
);


sky130_fd_sc_hd__inv_1
x26 ( 
 .A( A7 ),
 .Y( NA7 )
);

endmodule
