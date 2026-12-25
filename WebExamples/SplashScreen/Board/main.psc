library LibMain
{
    // Keys bit    0         1         2          3
    enum Cmd_t{ cReset = 1, cUp = 2, cDown = 4, cLoad = 8 };

    component CCounter (
        in  active  Cmd_t   iCmd,
        in  passive uint:10 iLoadVal,
    	out passive uint:10 oCount )
    {
        start()
        {
            oCount    = (uint:10)0;
        }

        loop() // Infinite sequential loop
        {
            // Wait for a command
            while(!istrig(iCmd)) {};

            // Execute command
            switch(iCmd)
            {
                case cReset:
                    oCount = 0ub;
                    break;
                case cUp:
                    oCount++;
                    break;
                case cDown:
                    oCount--;
                    break;
                case cLoad:
                    oCount = iLoadVal;
                    break;
            }
        }
    };
};

// Schematic
component main(
    in  uint:4  Keys,
    in  uint:10 Switches,
    out uint:10 Leds)
{
    // Processes
    LibMain::CCounter  PCounter;

    // Signals
    uint:4  signal0  = {Keys, PCounter.iCmd};
    uint:10 signal1  = {Switches, PCounter.iLoadVal};
    uint:10 signal2  = {PCounter.oCount, Leds};
 };
