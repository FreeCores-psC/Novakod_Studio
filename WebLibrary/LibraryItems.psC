// If the line is too long add... and a popup for the whole line
library libName
{
    // >>>>> for the following display the same lines

    const int C = 5;
    const identifier cStrLits = {abc, def, ghi};
    const int cIntList1to51by5[11] = 1 to 51 step 5;
    const bool cBoolList[3]  = { true, true, false },
    const double cTenth[] = 0.0 to 1.0 step 0.1;
    const fix32 cQ[] = 0.25x32 to 10x32 step 0.25x32;
    const time cDayList[] = 1day to 7day step 1day;

    enum Fruit_t {cStrawberry, cBlueberry = 5, cBlackberry};

    extern int Var;

    extern int Var[8];

    extern in active int portname;

    extern out passive int portname;

    typedef int Typ;

    typedef int Typ[7];

    typedef int:8 Typ;

    define int x = A + B;

    define int x(int a, int b) = a + b;

    // >>>>> for the following header, replace body by { }
    // Example: start() { }

    start()
    {
        body
    }

    setup()
    {
        body
    }

    always()
    {
        body
    }

    timerEnd()
    {
        body
    }

    loop()
    {
        body
    }

    setup()
    {
        body
    }

    sequential main()
    {
        body
    }

    // For function display
    // F fct(param) { }
    // F replace function, put the letter within a square
    function fct(
        param)
    {
        body
    }

    // display on two line
    // template <template param>
    // (indent 4) F fct(param) { }
    template <template param>
    function fct(
        param)
        local vars // do not display
    {
        body
    }

    // For component display
    // C component(ports) { }
    // C for component , put the letter within a square
    component comp(
        ports )
    {
        body
    }

    // display on two line
    // template <template param>
    // (indent 4) C comp(param) { }
    template <template param>
    component comp(
        ports)
    {
        body
    }
};