namespace ComplexArithmetic{
    import Std.Math.*;

    function SumOfComplexNumbers(x: Complex, y: Complex) : Complex{
        return PlusC(x,y);
    }

    function ProductOfComplexNumbers(x: Complex, y: Complex) : Complex{
        return TimesC(x,y);
    }

    function ComplexConjucate(x: Complex, y: Complex) : Complex{
        return Complex(x.Real, -x.Imag);
    }

    function ComplexDivide(x: Complex, y:Complex) : Complex{
        return DividedByC(x, y);
    }

    function ComplexModulus(x: Complex) : Double{
        return AbsComplex(x);
    }

    function ComplexExponent(x: Complex) : Complex{
        return Complex(E()^x.Real * Cos(x.Imag), E()^x.Real * Sin(x.Imag));
    }

    function ComplexExpReal(r : Double, x : Complex) : Complex {
        if AbsD(r) < 1e-9 {
            return Complex(0., 0.);
        }

        let ra = r^x.Real;
        let lnr = Log(r);
        return Complex(ra * Cos(x.Imag * lnr), ra * Sin(x.Imag * lnr));
    }

    function ComplexToComplexPolar(x: Complex) : ComplexPolar{
        let (a, b) = (x.Real, x.Imag);  
        return ComplexPolar(Sqrt(a*a + b*b), ArcTan2(b,a));
    }

    function ComplexPolarToComplex(x : ComplexPolar) : Complex {
        let (r, theta) = (x.Magnitude, x.Argument);
        return Complex(r*Cos(theta), r*Sin(theta));
    }

    function ComplexPolarMult(x : ComplexPolar, y : ComplexPolar) : ComplexPolar {
        mutable theta = x.Argument + y.Argument;
        if theta > PI(){
            set theta -= 2.0*PI();
        }
        if theta <= -PI() {
            set theta += 2.0 * PI();
        }
        return ComplexPolar(x.Magnitude * y.Magnitude, theta);
    }
}