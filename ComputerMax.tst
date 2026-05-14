load Computer.hdl,
output-file ComputerMax.out,
compare-to ComputerMax.cmp,
output-list time%S1.4.1 reset%B2.1.2 ARegister[]%D1.7.1 DRegister[]%D1.7.1 PC[]%D0.4.0 RAM16K[0]%D1.7.1 RAM16K[1]%D1.7.1 RAM16K[2]%D1.7.1;

ROM32K load Max.hack,

// first run: max(3,5)
set RAM16K[0] 3,
set RAM16K[1] 5,
output;

repeat 14 {
    tick, tock, output;
}

set reset 1,
tick, tock, output;

// second run: max(23456,12345)
set reset 0,
set RAM16K[0] 23456,
set RAM16K[1] 12345,
output;

repeat 10 {
    tick, tock, output;
}

set reset 1,
tick, tock, output;

// third run: max(20,56)
set reset 0,
set RAM16K[0] 20,
set RAM16K[1] 56,
output;

repeat 50 {
    tick, tock, output;
}

set reset 1,
tick, tock, output;

// fourth run: max(5,3)
set reset 0,
set RAM16K[0] 5,
set RAM16K[1] 3,
output;

repeat 10 {
    tick, tock, output;
}

set reset 1,
tick, tock, output;

// fifth run: max(33,0)
set reset 0,
set RAM16K[0] 33,
set RAM16K[1] 0,
output;

repeat 10 {
    tick, tock, output;
}

set reset 1,
tick, tock, output;

// sixth run: max(54,100)
set reset 0,
set RAM16K[0] 54,
set RAM16K[1] 100,
output;

repeat 50 {
    tick, tock, output;
}