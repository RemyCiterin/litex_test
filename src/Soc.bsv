import StmtFSM::*;
import UART::*;
import Fifo::*;

interface Soc;
  (* always_ready, always_enabled *) method Bit#(1) transmit;

  (* always_ready, always_enabled, prefix="" *)
  method Action debug((* port="debug" *) Bit#(8) debug);

  (* always_ready, always_enabled *) method Bool udp_ready;

  (* always_ready, always_enabled, prefix="" *)
  method Action udp_valid((* port="udp_valid" *) Bool valid);

  (* always_ready, always_enabled, prefix="" *)
  method Action udp_data((* port="udp_data" *) Bit#(8) data);

  (* always_ready, always_enabled, prefix="" *)
  method Action udp_error((* port="udp_error" *) Bool error);

  (* always_ready, always_enabled, prefix="" *)
  method Action udp_last((* port="udp_last" *) Bool last);
endinterface

module mkSoc(Soc);
  let uart <- mkTxUART(434);

  Fifo#(2, Tuple3#(Bit#(8),Bool,Bool)) fifo <- mkFifo;

  match {.data, .last, .error} = fifo.first;

  Reg#(Bit#(8)) debug1 <- mkRegU;
  Reg#(Bit#(8)) debug2 <- mkRegU;

  rule debug_rl if (debug1 != debug2);
    uart.put(debug1);
    debug2 <= debug1;
  endrule

  mkAlwaysFSM(seq
      // Display "RESET\n\r"
      uart.put('h52);
      uart.put('h45);
      uart.put('h53);
      uart.put('h45);
      uart.put('h54);
      uart.put(10);
      uart.put(13);

      uart.put(data);
      uart.put(10);
      uart.put(13);
      fifo.deq;
  endseq);

  Wire#(Bit#(8)) in_data <- mkDWire(?);
  Wire#(Bool) in_valid <- mkDWire(?);
  Wire#(Bool) in_error <- mkDWire(?);
  Wire#(Bool) in_last <- mkDWire(?);

  rule enq if (in_valid);
    fifo.enq(tuple3(in_data, in_last, in_error));
  endrule

  method udp_ready = fifo.canEnq;
  method udp_valid = in_valid._write;
  method udp_data = in_data._write;
  method udp_error = in_error._write;
  method udp_last = in_last._write;
  method transmit = uart.transmit;
  method debug = debug1._write;
endmodule
