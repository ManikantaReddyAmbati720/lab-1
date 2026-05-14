load Computer.hdl,
output-file ComputerMul.out,
compare-to ComputerMul.cmp,
output-list time%S1.4.1 reset%B2.1.2 ARegister[]%D1.7.1 DRegister[]%D1.7.1 PC[]%D0.4.0 RAM16K[0]%D1.7.1 RAM16K[1]%D1.7.1 RAM16K[2]%D1.7.1;

ROM32K load Mult.hack,

// initialize
set reset 1,
tick, tock, output;

// test 1: 3 * 3
set reset 0,
set RAM16K[0] 3,
set RAM16K[1] 3,
output;
repeat 14 { tick, tock, output; }

// test 2: 5 * 2
set reset 1,
tick, tock, output;
set reset 0,
set RAM16K[0] 5,
set RAM16K[1] 2,
output;
repeat 14 { tick, tock, output; }

// test 3: 0 * 4
set reset 1,
tick, tock, output;
set reset 0,
set RAM16K[0] 0,
set RAM16K[1] 4,
output;
repeat 14 { tick, tock, output; }

// test 4: 30 * 2
set reset 1,
tick, tock, output;
set reset 0,
set RAM16K[0] 30,
set RAM16K[1] 2,
output;
repeat 14 { tick, tock, output; }

// test 5: 7 * 15
set reset 1,
tick, tock, output;
set reset 0,
set RAM16K[0] 7,
set RAM16K[1] 15,
output;
repeat 14 { tick, tock, output; }