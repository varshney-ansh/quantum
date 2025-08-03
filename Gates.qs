namespace QuantumGates {
    operation EntangleQubits (qs : Qubit[]) : Unit is Adj + Ctl {
        CNOT(qs[0], qs[1]);
    }

    operation BellState (qs : Qubit[]) : Unit is Adj + Ctl {
        // Implement your solution here...
        H(qs[0]);
        CNOT(qs[0], qs[1]);
    }

    operation RelativePhaseMinusOne (qs : Qubit[]) : Unit is Adj + Ctl {
        // Implement your solution here...
        CZ(qs[0], qs[1]);
    }

    

    //  operation FredkinGate (qs : Qubit[]) : Unit is Adj + Ctl {
    //     // Implement your solution here...
    //     Controlled SWAP([qs[0]], (qs[1], qs[2]));
    // }
}