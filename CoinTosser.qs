namespace CoinToss{
    operation Main(): Result{
        let result = CoinTosser();
        Message("Result of tossing coin: ");
        result == One ? Message("Head") | Message("Tail");
        return result;
    }

    operation CoinTosser() : Result{
        use coin = Qubit();
        H(coin);
        let result = M(coin);
        Reset(coin);
        return result;
    }


}