library MainLib
{
    // Console program to display "Hello Novakod World!"
    component CHello(
        in  active ubyte iWebConsole,
    	out active ubyte oWebConsole)
    {
        // Sends a string to the console
        function puts(ubyte& str)
            // Local variable
            uint:5 i
        {
            i = (uint:5)0;
            while(str[i] != 0)
            {
                oWebConsole := str[i];
                i++;
            };
            return;
        }
        // Constant string
        const string cHelloWorld = "Hello Novakod World!\n";
        uint:5 i;

        // String variable
        ubyte sHelloWorld[22];

        // Executed once before loop() starts
        setup()
        {
            // Copy constant string to string variable
            i = (uint:5)0;
            while(cHelloWorld[i] != 0 )
            {
                sHelloWorld[i] = cHelloWorld[i];
                i++;
            }
            return;
        }

        // Main process loop
        loop()
        {
            // Wait for a char
            while(!istrig(iWebConsole)) {};

            // Call puts() as in C++
            call puts(sHelloWorld);

            // Loops forever
            // Type another character to repeat
        }
    };
};

// Schematic
component main(
    in  ubyte iWebConsole,
    out ubyte oWebConsole)
{
    // Processes
    main::CHello  PHello;

    // Signals
    ubyte sConsoleIn  = {PHello.iWebConsole, iWebConsole};
    ubyte sConsoleOut = {PHello.oWebConsole, oWebConsole};
};
