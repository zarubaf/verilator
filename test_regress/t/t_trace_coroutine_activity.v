// DESCRIPTION: Verilator: Regression test for trace activity setter
// placement with coroutines (#7078 repair, PR #7296).
//
// When AstCAwait became a statement node, V3Trace incorrectly inserted
// __Vm_traceActivity setters at module scope instead of inside the
// coroutine function, causing "V3Localize: AstVarRef not under function".
//
// Wide signals are needed to defeat the trace optimization heuristic that
// collapses simple signals to "always trace" (V3Trace.cpp graphOptimize).
//
// SPDX-FileCopyrightText: 2026 Axelera AI
// SPDX-License-Identifier: CC0-1.0

module t;
  // Wide signals force high trace complexity, preventing "always trace" collapse
  logic [511:0] a = '0;
  logic [511:0] b = '0;
  logic [511:0] c = '0;

  // Each coroutine writes to a different wide signal on a different schedule,
  // ensuring separate trace activity codes
  always begin
    #7;
    a = ~a;
  end

  always begin
    #13;
    b = ~b;
  end

  initial begin
    #3;
    c = '1;
    #100;
    $write("*-* All Finished *-*\n");
    $finish;
  end
endmodule
