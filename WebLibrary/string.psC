library string
{
    // On FPGA, use very small strings
    typedef uint:5 size_t;
    const   int cMaxIx = 31;

    enum errno_t
    {
        cNoError,
        cMissingEndOfString
    };

    extern errno_t errnum;

    // C syntax "size_t strlen( char* str );"
    function strlen( ubyte& str, size_t strLength )
    {
        errnum = cNoError;
        strLength = (size_t)0;
        // Single step char count loop
        while( strLength++, !(str[strLength] == 0) && (strLength < cMaxIx) ) {};
        if(strLength == cMaxIx)
            { errnum = cMissingEndOfString; };
    }

    // C syntax "char* strcpy( char* dest, char* src );"
    function strcpy(ubyte& dest, ubyte& src)
        size_t i
    {
        errnum = cNoError;
        i = (size_t)0;
        // Single step char copy loop
        while(i++, ((dest[i] = src[i]) != 0 ) && (i != cMaxIx)) {};
        if(i == cMaxIx)
            { errnum = cMissingEndOfString; };
    }

    // C syntax "char* strcat( char* dest, char* src );"
    function strcat(ubyte& dest, ubyte& src)
        size_t i,
        size_t destLength,
        define size_t destIx = destLength + i
	{
        errnum = cNoError;
        call strlen(dest, destLength);
        destLength--;

        if(errnum == cNoError)
        {
            i = (size_t)0;
            // Single step char concatenate loop
            while(i++, ((dest[destIx] = src[i]) != 0 ) && (i != cMaxIx)) {};
            if(destIx == cMaxIx)
                { errnum = cMissingEndOfString; }
        }
    }
};