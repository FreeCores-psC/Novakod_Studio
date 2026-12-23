// -----------------------------------------------------------
//    7-segments display drivers
//        Converts hexadecimal to 7-segments display
//            0 1 2 3 4 5 6 7 8 9 A b C d E F
//    Components available for 1, 2, 4 and 6 7-segments digits
// -----------------------------------------------------------
//    Copyright (c) 2018-26 Luc Morin.
// -----------------------------------------------------------
library HexTo7segments
{
    /*
        7-segment display (one)

        Input:
            iValue:  Value to display (from 0 to 15 'F')
            iPoint:  Turn On point

        Output:
            oHex:   7-segment connection
    */
    component C1Hex7 (in  passive uint:4 iValue,
                      in  passive bit    iPoint,
                      out passive ubyte  oHex)
    {   // 0 -> LED on and 1 -> LED off
        define ubyte tHex = switch(iValue)
                            {
                                case 0:  01000000ub;
                                case 1:  01111001ub;
                                case 2:  00100100ub;
                                case 3:  00110000ub;
                                case 4:  00011001ub;
                                case 5:  00010010ub;
                                case 6:  00000010ub;
                                case 7:  01111000ub;
                                case 8:  00000000ub;
                                case 9:  00010000ub;
                                case 10: 00001000ub; // A
                                case 11: 00000011ub; // b
                                case 12: 01000110ub; // C
                                case 13: 00100001ub; // d
                                case 14: 00000110ub; // E
                                case 15: 00001110ub; // F
                            };
        // Not used
        define ubyte tHexPoint = tHex | (((ubyte)(!iPoint)) << 7ub);
        always()
        {
            oHex = tHex;
        }
    };

    /*
        7-segment displays (two)

        Input:
            iValue:  Value to display (from 0 to 255 'FF')
            iPoints: Position of point 0: None
                                       1: hex0
                                       2: hex1

        Output:
            oHex0:  First 7-segment connection
            oHex1:  Second 7-segment connection
    */
    component C2Hex7 (in  ubyte  iValue,
                      in  uint:2 iPoints,
                      out ubyte  oHex0,
                      out ubyte  oHex1)
    {
        component C2SeparateValue(in  passive ubyte  iValue,
                                  in  passive uint:2 iPoints,
                                  out passive uint:4 oHex0,
                                  out passive bit    oPoint0,
                                  out passive uint:4 oHex1,
                                  out passive bit    oPoint1)
        {
            always()
            {
                oHex0 = (uint:4)bits(iValue, 3ub, 0ub);
                oHex1 = (uint:4)bits(iValue, 7ub, 4ub);
                oPoint0 = bit(iPoints, 0ub);
                oPoint1 = bit(iPoints, 1ub);
            }
        };

        C2SeparateValue P1;
        C1Hex7 P2;
        C1Hex7 P3;

        ubyte  s0 = {iValue, P1.iValue};
        uint:2 s1 = {iPoints, P1.iPoints};
        uint:4 s2 = {P1.oHex0, P2.iValue};
        bit    s3 = {P1.oPoint0, P2.iPoint};
        uint:4 s4 = {P1.oHex1, P3.iValue};
        bit    s5 = {P1.oPoint1, P3.iPoint};
        ubyte  s6 = {P2.oHex, oHex0};
        ubyte  s7 = {P3.oHex, oHex1};
    };

    /*
        7-segment displays (four)

        Input:
            iValue:  Value to display (from 0 to 65535 'FFFF')
            iPoints: Position of point 0: None
                                       1: hex0
                                       2: hex1
                                       4: hex2
                                       8: hex3

        Output:
            oHex0:  First 7-segment connection
            oHex1:  Second 7-segment connection
            oHex2:  Third 7-segment connection
            oHex3:  Fourth 7-segment connection
    */
    component C4Hex7 (in  ushort iValue,
                      in  uint:4 iPoints,
                      out ubyte  oHex0,
                      out ubyte  oHex1,
                      out ubyte  oHex2,
                      out ubyte  oHex3)
    {
        component C4SeparateValue(in  passive ushort iValue,
                                  in  passive uint:4 iPoints,
                                  out passive uint:4 oHex0,
                                  out passive bit    oPoint0,
                                  out passive uint:4 oHex1,
                                  out passive bit    oPoint1,
                                  out passive uint:4 oHex2,
                                  out passive bit    oPoint2,
                                  out passive uint:4 oHex3,
                                  out passive bit    oPoint3)
        {
            always()
            {
                oHex0 = (uint:4)bits(iValue, 3ub, 0ub);
                oHex1 = (uint:4)bits(iValue, 7ub, 4ub);
                oHex2 = (uint:4)bits(iValue, 11ub, 8ub);
                oHex3 = (uint:4)bits(iValue, 15ub, 12ub);
                oPoint0 = bit(iPoints, 0ub);
                oPoint1 = bit(iPoints, 1ub);
                oPoint2 = bit(iPoints, 2ub);
                oPoint3 = bit(iPoints, 3ub);
            }
        };

        C4SeparateValue P1;
        C1Hex7 P2;
        C1Hex7 P3;
        C1Hex7 P4;
        C1Hex7 P5;

        ushort s0 = {iValue, P1.iValue};
        uint:4 s1 = {iPoints, P1.iPoints};
        uint:4 s2 = {P1.oHex0, P2.iValue};
        bit    s3 = {P1.oPoint0, P2.iPoint};
        uint:4 s4 = {P1.oHex1, P3.iValue};
        bit    s5 = {P1.oPoint1, P3.iPoint};
        uint:4 s6 = {P1.oHex2, P4.iValue};
        bit    s7 = {P1.oPoint2, P4.iPoint};
        uint:4 s8 = {P1.oHex3, P5.iValue};
        bit    s9 = {P1.oPoint3, P5.iPoint};
        ubyte  s10 = {P2.oHex, oHex0};
        ubyte  s11 = {P3.oHex, oHex1};
        ubyte  s12 = {P4.oHex, oHex2};
        ubyte  s13 = {P5.oHex, oHex3};
    };

    /*
        7-segment displays (six)

        Input:
            iValue:  Value to display (from 0 to 4294967295 'FFFFFF')
            iPoints: Position of point 0:  None
                                       1:  hex0
                                       2:  hex1
                                       4:  hex2
                                       8:  hex3
                                       16: hex4
                                       32: hex5

        Output:
            oHex0:  1st 7-segment connection
            oHex1:  2nd 7-segment connection
            oHex2:  3rd 7-segment connection
            oHex3:  4th 7-segment connection
            oHex4:  5th 7-segment connection
            oHex5:  6th 7-segment connection
    */
    component C6Hex7 (in  uint:24 iValue,
                      in  uint:6  iPoints,
                      out ubyte   oHex0,
                      out ubyte   oHex1,
                      out ubyte   oHex2,
                      out ubyte   oHex3,
                      out ubyte   oHex4,
                      out ubyte   oHex5)
    {
        component C6SeparateValue(in  passive uint:24 iValue,
                                  in  passive uint:6  iPoints,
                                  out passive uint:4  oHex0,
                                  out passive bit     oPoint0,
                                  out passive uint:4  oHex1,
                                  out passive bit     oPoint1,
                                  out passive uint:4  oHex2,
                                  out passive bit     oPoint2,
                                  out passive uint:4  oHex3,
                                  out passive bit     oPoint3,
                                  out passive uint:4  oHex4,
                                  out passive bit     oPoint4,
                                  out passive uint:4  oHex5,
                                  out passive bit     oPoint5)
        {
            always()
            {
                oHex0 = (uint:4)bits(iValue, 3ub,  0ub);
                oHex1 = (uint:4)bits(iValue, 7ub,  4ub);
                oHex2 = (uint:4)bits(iValue, 11ub, 8ub);
                oHex3 = (uint:4)bits(iValue, 15ub, 12ub);
                oHex4 = (uint:4)bits(iValue, 19ub, 16ub);
                oHex5 = (uint:4)bits(iValue, 23ub, 20ub);
                oPoint0 = bit(iPoints, 0ub);
                oPoint1 = bit(iPoints, 1ub);
                oPoint2 = bit(iPoints, 2ub);
                oPoint3 = bit(iPoints, 3ub);
                oPoint4 = bit(iPoints, 4ub);
                oPoint5 = bit(iPoints, 5ub);
            }
        };

        C6SeparateValue P1;
        C1Hex7 P2;
        C1Hex7 P3;
        C1Hex7 P4;
        C1Hex7 P5;
        C1Hex7 P6;
        C1Hex7 P7;

        uint:24 s0  = {iValue,   P1.iValue};
        uint:6  s1  = {iPoints,  P1.iPoints};
        uint:4  s2  = {P1.oHex0, P2.iValue};
        bit     s3  = {P1.oPoint0, P2.iPoint};
        uint:4  s4  = {P1.oHex1, P3.iValue};
        bit     s5  = {P1.oPoint1, P3.iPoint};
        uint:4  s6  = {P1.oHex2, P4.iValue};
        bit     s7  = {P1.oPoint2, P4.iPoint};
        uint:4  s8  = {P1.oHex3, P5.iValue};
        bit     s9  = {P1.oPoint3, P5.iPoint};
        uint:4  s10 = {P1.oHex4, P6.iValue};
        bit     s11 = {P1.oPoint4, P6.iPoint};
        uint:4  s12 = {P1.oHex5, P7.iValue};
        bit     s13 = {P1.oPoint5, P7.iPoint};
        ubyte   s14 = {P2.oHex, oHex0};
        ubyte   s15 = {P3.oHex, oHex1};
        ubyte   s16 = {P4.oHex, oHex2};
        ubyte   s17 = {P5.oHex, oHex3};
        ubyte   s18 = {P6.oHex, oHex4};
        ubyte   s19 = {P7.oHex, oHex5};
    };
};

library LibMain
{
    // Keys bit    0         1         2          3
    enum Cmd_t{ cReset = 1, cUp = 2, cDown = 4, cLoad = 8 };

    component CCounter (
        in  active  uint:4  iCmd,
        in  passive uint:10 iLoadVal,
    	out passive uint:10 oCount,
        out passive ushort  oCountDsp,
    	out passive ushort  oLoadDsp )
    {
        start()
        {
            oCount    = (uint:10)0;
            oCountDsp = 0us;
            oLoadDsp  = 0us;
        }

        always()
        {
            // Cast to ushort for displaying
            oCountDsp = oCount;
            oLoadDsp  = iLoadVal;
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
    out uint:10 Leds,
	out ubyte   Hex0,
	out ubyte   Hex1,
	out ubyte   Hex2,
	out ubyte   Hex3,
	out ubyte   Hex4,
	out ubyte   Hex5)
{
    // Processes
    HexTo7segments::C4Hex7  PHexCountValue;
    HexTo7segments::C4Hex7  PHexLoadValue;
    LibMain::CCounter  PCounter;

    // Signals
    uint:4  signal0  = {Keys, PCounter.iCmd};
    uint:10 signal1  = {Switches, PCounter.iLoadVal};
    uint:10 signal2  = {PCounter.oCount, Leds};
    ushort  signal3  = {PCounter.oCountDsp, PHexCountValue.iValue};
    ushort  signal4  = {PCounter.oLoadDsp, PHexLoadValue.iValue};
    ubyte   signal5  = {PHexCountValue.oHex0, Hex0};
    ubyte   signal6  = {PHexCountValue.oHex1, Hex1};
    ubyte   signal7  = {PHexCountValue.oHex2, Hex2};
    ubyte   signal8  = {PHexLoadValue.oHex0, Hex3};
    ubyte   signal9  = {PHexLoadValue.oHex1, Hex4};
    ubyte   signal10 = {PHexLoadValue.oHex2, Hex5};
};
