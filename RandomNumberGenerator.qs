namespace Quantum {
    import Std.Convert.*;
    import Std.Math.*;

    @EntryPoint()
    operation GenerateRandomNumber() : Int{
        let max = 10;
        Message($"Sampling a random number between 0 and {max}: ");
        return GenerateRandomNumberInRange(max);
    }

    // Generates a random number between 0 and `max`.
    operation GenerateRandomNumberInRange(max : Int) : Int{
        // Determine the number of bits needed to represent `max` and store it
        // in the `nBits` variable. Then generate `nBits` random bits which will
        // represent the generated random number.

        mutable bits = [];
        let nBits = BitSizeI(max);
        for idxBits in 1..nBits{
            set bits += [GenerateRandomBit()];
        }

        let sample = ResultArrayAsInt(bits);

        // Return random number if it is within the requested range.
        // Generate it again if it is outside the range.
        return sample > max ? GenerateRandomNumberInRange(max) | sample;
    }


    // Generates a random bit either 0 or 1
    operation GenerateRandomBit() : Result {
        use q1 = Qubit();
        H(q1);
        let result = M(q1);
        Reset(q1);
        return result;
    }
}