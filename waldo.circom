pragma circom 2.1.0;

include "circomlib/circuits/poseidon.circom";
include "circomlib/circuits/comparators.circom";

template FindWaldo() {
    signal input waldo_x;
    signal input waldo_y;
    signal input guess_x;
    signal input guess_y;
    signal input commitment;
    signal output found;

    component hasher = Poseidon(2);
    hasher.inputs[0] <== waldo_x;
    hasher.inputs[1] <== waldo_y;
    commitment === hasher.out;

    component eqX = IsEqual();
    eqX.in[0] <== guess_x;
    eqX.in[1] <== waldo_x;

    component eqY = IsEqual();
    eqY.in[0] <== guess_y;
    eqY.in[1] <== waldo_y;

    found <== eqX.out * eqY.out;
    found * (found - 1) === 0;
}

component main {public [commitment]} = FindWaldo();
