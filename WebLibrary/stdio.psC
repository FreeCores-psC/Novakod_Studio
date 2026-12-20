library stdio
{
    // Global 1-byte lookahead buffer so delimiter characters aren't lost
    int:9 peek_buf = -1;

    function stream_getc(ubyte ch)
    {
        if (peek_buf != -1)
        {
            ch = (ubyte)peek_buf;
            peek_buf = (int:9)-1;
        }
        else
        {
            while (!istrig(stdin)) {}; // Wait for a char
            ch = stdin;                // Read the char
        };
    }

    function stream_ungetc(const ubyte ch)
    {
        peek_buf = (int:9)ch;
    }

    function skip_whitespace(ubyte c)
    {
        stream_getc(c);
        while (isspace(c))
        {
            stream_getc(c);
        };
    }

    // -------------------------------------------------------------------------
    // 1. scanf_c(ubyte ch) : %c - Reads 1 char, does not skip whitespace
    // -------------------------------------------------------------------------
    function scanf_c(ubyte ch)
    {
        stream_getc(ch);
    }

    // -------------------------------------------------------------------------
    // 2. scanf_nc(ubyte& str, const int n) : %nc - Reads exact n chars
    // -------------------------------------------------------------------------
    function scanf_nc(ubyte& str, const size_t n)
    {
        size_t idx = (size_t)0;
        ubyte ch = (ubyte)0;

        while (idx < n)
        {
            stream_getc(ch);
            str[idx] = ch;
            idx++;
        };
    }

    // -------------------------------------------------------------------------
    // 3. scanf_s(ubyte& str) : %s - Reads non-whitespace string + '\0'
    // -------------------------------------------------------------------------
    function scanf_s(ubyte& str)
    {
        ubyte ch = (ubyte)0;
        size_t idx = (size_t)0;

        skip_whitespace(ch);

        while (!isspace(ch))
        {
            str[idx] = ch;
            idx++;
            stream_getc(ch);
        };

        stream_ungetc(ch);
        ch = (ubyte)0;
        str[idx] = ch;
    }

    // -------------------------------------------------------------------------
    // 4. scanf_u(uint ui) : %u - Unsigned decimal integer
    // -------------------------------------------------------------------------
    function scanf_u(uint ui)
    {
        ubyte ch = (ubyte)0;
        uint val = (uint)0;
        uint digit = (uint)0;

        skip_whitespace(ch);
        if (ch == '+')
        {
            stream_getc(ch);
        };

        while (isdigit(ch))
        {
            digit = (uint)(ch - '0');
            val = (val * (uint)10) + digit;
            stream_getc(ch);
        };

        stream_ungetc(ch);
        ui = val;
    }

    // -------------------------------------------------------------------------
    // 5. scanf_d(int i) : %d - Signed decimal integer
    // -------------------------------------------------------------------------
    function scanf_d(int i)
    {
        ubyte ch = (ubyte)0;
        bool neg = false;
        uint val = (uint)0;
        uint digit = (uint)0;

        skip_whitespace(ch);
        if (ch == '-')
        {
            neg = true;
            stream_getc(ch);
        }
        else
        {
            if (ch == '+')
            {
                stream_getc(ch);
            };
        };

        while (isdigit(ch))
        {
            digit = (uint)(ch - '0');
            val = (val * (uint)10) + digit;
            stream_getc(ch);
        };

        stream_ungetc(ch);
        if (neg)
        {
            i = -(int)val;
        }
        else
        {
            i = (int)val;
        };
    }

    // -------------------------------------------------------------------------
    // 6. scanf_x(uint ui) : %x - Unsigned hex integer (optional 0x / 0X)
    // -------------------------------------------------------------------------
    function scanf_x(uint ui)
    {
        ubyte ch = (ubyte)0;
        ubyte low = (ubyte)0;
        uint val = (uint)0;
        uint digit = (uint)0;
        bool parsing = true;

        skip_whitespace(ch);

        if (ch == '0')
        {
            stream_getc(ch);
            if (tolower(ch) == 'x')
            {
                stream_getc(ch);
            };
        };

        while (parsing)
        {
            if (isdigit(ch))
            {
                digit = (uint)(ch - '0');
                val = (val << 4) | digit;
                stream_getc(ch);
            }
            else
            {
                low = tolower(ch);
                if ((low >= 'a') && (low <= 'f'))
                {
                    digit = (uint)(low - 'a') + (uint)10;
                    val = (val << 4) | digit;
                    stream_getc(ch);
                }
                else
                {
                    parsing = false;
                };
            };
        };

        stream_ungetc(ch);
        ui = val;
    }

    // -------------------------------------------------------------------------
    // 7. scanf_b(uint ui) : %b - Unsigned binary integer (optional 0b / 0B)
    // -------------------------------------------------------------------------
    function scanf_b(uint ui)
    {
        ubyte ch = (ubyte)0;
        uint val = (uint)0;
        uint digit = (uint)0;

        skip_whitespace(ch);

        if (ch == '0')
        {
            stream_getc(ch);
            if (tolower(ch) == 'b')
            {
                stream_getc(ch);
            };
        };

        while ((ch == '0') || (ch == '1'))
        {
            digit = (uint)(ch - '0');
            val = (val << 1) | digit;
            stream_getc(ch);
        };

        stream_ungetc(ch);
        ui = val;
    }

    // -------------------------------------------------------------------------
    // 8. scanf_f(float f) : %f - Floating-point (decimal & scientific notation)
    // -------------------------------------------------------------------------
    function scanf_f(float f)
    {
        ubyte ch = (ubyte)0;
        bool neg = false;
        float val = 0.0;
        float scale = 0.1;
        bool exp_neg = false;
        int exp_val = 0;
        float mult = 10.0;

        skip_whitespace(ch);

        if (ch == '-')
        {
            neg = true;
            stream_getc(ch);
        }
        else
        {
            if (ch == '+')
            {
                stream_getc(ch);
            };
        };

        // Integer part
        while (isdigit(ch))
        {
            val = (val * 10.0) + (float)(ch - '0');
            stream_getc(ch);
        };

        // Fractional part
        if (ch == '.')
        {
            stream_getc(ch);
            while (isdigit(ch))
            {
                val = val + ((float)(ch - '0') * scale);
                scale = scale * 0.1;
                stream_getc(ch);
            };
        };

        // Scientific notation exponent (e.g. e-5, E+3)
        if (tolower(ch) == 'e')
        {
            stream_getc(ch);
            if (ch == '-')
            {
                exp_neg = true;
                stream_getc(ch);
            }
            else
            {
                if (ch == '+')
                {
                    stream_getc(ch);
                };
            };

            while (isdigit(ch))
            {
                exp_val = (exp_val * 10) + (int)(ch - '0');
                stream_getc(ch);
            };

            if (exp_neg)
            {
                mult = 0.1;
            }
            else
            {
                mult = 10.0;
            };

            while (exp_val > 0)
            {
                val = val * mult;
                exp_val--;
            };
        };

        stream_ungetc(ch);
        if (neg)
        {
            f = -val;
        }
        else
        {
            f = val;
        };
    }

    // Helper: Advances ix past any leading whitespace without overrunning '\0'
    function sscanf_skip_ws(ubyte& buf, ubyte ix)
    {
        ubyte ch = buf[ix];
        while ((ch != (ubyte)0) && isspace(ch))
        {
            ix++;
            ch = buf[ix];
        };
    }

    // -------------------------------------------------------------------------
    // 1. sscanf_c(ubyte& buf, ubyte ch, ubyte ix) : %c - Reads 1 char
    // -------------------------------------------------------------------------
    function sscanf_c(ubyte& buf, ubyte ch, ubyte ix)
    {
        ch = buf[ix];
        if (ch != (ubyte)0)
        {
            ix++;
        };
    }

    // -------------------------------------------------------------------------
    // 2. sscanf_nc(ubyte& buf, ubyte& str, const int n, ubyte ix) : %nc - Reads n chars
    // -------------------------------------------------------------------------
    function sscanf_nc(ubyte& buf, ubyte& str, const int n, ubyte ix)
    {
        size_t j = (size_t)0;
        ubyte ch = (ubyte)0;
        bool done = false;

        while ((j < (size_t)n) && (!done))
        {
            ch = buf[ix];
            if (ch == (ubyte)0)
            {
                done = true;
            }
            else
            {
                str[j] = ch;
                j++;
                ix++;
            };
        };
    }

    // -------------------------------------------------------------------------
    // 3. sscanf_s(ubyte& buf, ubyte& str, ubyte ix) : %s - Reads word + '\0'
    // -------------------------------------------------------------------------
    function sscanf_s(ubyte& buf, ubyte& str, ubyte ix)
    {
        ubyte ch = (ubyte)0;
        size_t j = (size_t)0;

        sscanf_skip_ws(buf, ix);
        ch = buf[ix];

        while ((ch != (ubyte)0) && (!isspace(ch)))
        {
            str[j] = ch;
            j++;
            ix++;
            ch = buf[ix];
        };

        ch = (ubyte)0;
        str[j] = ch;
    }

    // -------------------------------------------------------------------------
    // 4. sscanf_u(ubyte& buf, uint ui, ubyte ix) : %u - Unsigned decimal integer
    // -------------------------------------------------------------------------
    function sscanf_u(ubyte& buf, uint ui, ubyte ix)
    {
        ubyte ch = (ubyte)0;
        uint val = (uint)0;
        uint digit = (uint)0;

        sscanf_skip_ws(buf, ix);
        ch = buf[ix];

        if (ch == '+')
        {
            ix++;
            ch = buf[ix];
        };

        while (isdigit(ch))
        {
            digit = (uint)(ch - '0');
            val = (val * (uint)10) + digit;
            ix++;
            ch = buf[ix];
        };

        ui = val;
    }

    // -------------------------------------------------------------------------
    // 5. sscanf_d(ubyte& buf, int i, ubyte ix) : %d - Signed decimal integer
    // -------------------------------------------------------------------------
    function sscanf_d(ubyte& buf, int i, ubyte ix)
    {
        ubyte ch = (ubyte)0;
        bool neg = false;
        uint val = (uint)0;
        uint digit = (uint)0;

        sscanf_skip_ws(buf, ix);
        ch = buf[ix];

        if (ch == '-')
        {
            neg = true;
            ix++;
            ch = buf[ix];
        }
        else
        {
            if (ch == '+')
            {
                ix++;
                ch = buf[ix];
            };
        };

        while (isdigit(ch))
        {
            digit = (uint)(ch - '0');
            val = (val * (uint)10) + digit;
            ix++;
            ch = buf[ix];
        };

        if (neg)
        {
            i = -(int)val;
        }
        else
        {
            i = (int)val;
        };
    }

    // -------------------------------------------------------------------------
    // 6. sscanf_x(ubyte& buf, uint ui, ubyte ix) : %x - Unsigned hex (optional 0x)
    // -------------------------------------------------------------------------
    function sscanf_x(ubyte& buf, uint ui, ubyte ix)
    {
        ubyte ch = (ubyte)0;
        ubyte low = (ubyte)0;
        uint val = (uint)0;
        uint digit = (uint)0;
        bool parsing = true;

        sscanf_skip_ws(buf, ix);
        ch = buf[ix];

        if (ch == '0')
        {
            ix++;
            ch = buf[ix];
            if (tolower(ch) == 'x')
            {
                ix++;
                ch = buf[ix];
            };
        };

        while (parsing)
        {
            if (isdigit(ch))
            {
                digit = (uint)(ch - '0');
                val = (val << 4) | digit;
                ix++;
                ch = buf[ix];
            }
            else
            {
                low = tolower(ch);
                if ((low >= 'a') && (low <= 'f'))
                {
                    digit = (uint)(low - 'a') + (uint)10;
                    val = (val << 4) | digit;
                    ix++;
                    ch = buf[ix];
                }
                else
                {
                    parsing = false;
                };
            };
        };

        ui = val;
    }

    // -------------------------------------------------------------------------
    // 7. sscanf_b(ubyte& buf, uint ui, ubyte ix) : %b - Unsigned binary (optional 0b)
    // -------------------------------------------------------------------------
    function sscanf_b(ubyte& buf, uint ui, ubyte ix)
    {
        ubyte ch = (ubyte)0;
        uint val = (uint)0;
        uint digit = (uint)0;

        sscanf_skip_ws(buf, ix);
        ch = buf[ix];

        if (ch == '0')
        {
            ix++;
            ch = buf[ix];
            if (tolower(ch) == 'b')
            {
                ix++;
                ch = buf[ix];
            };
        };

        while ((ch == '0') || (ch == '1'))
        {
            digit = (uint)(ch - '0');
            val = (val << 1) | digit;
            ix++;
            ch = buf[ix];
        };

        ui = val;
    }

    // -------------------------------------------------------------------------
    // 8. sscanf_f(ubyte& buf, float f, ubyte ix) : %f - Float & scientific notation
    // -------------------------------------------------------------------------
    function sscanf_f(ubyte& buf, float f, ubyte ix)
    {
        ubyte ch = (ubyte)0;
        bool neg = false;
        float val = 0.0;
        float scale = 0.1;
        bool exp_neg = false;
        int exp_val = 0;
        float mult = 10.0;

        sscanf_skip_ws(buf, ix);
        ch = buf[ix];

        if (ch == '-')
        {
            neg = true;
            ix++;
            ch = buf[ix];
        }
        else
        {
            if (ch == '+')
            {
                ix++;
                ch = buf[ix];
            };
        };

        // Integer part
        while (isdigit(ch))
        {
            val = (val * 10.0) + (float)(ch - '0');
            ix++;
            ch = buf[ix];
        };

        // Fractional part
        if (ch == '.')
        {
            ix++;
            ch = buf[ix];
            while (isdigit(ch))
            {
                val = val + ((float)(ch - '0') * scale);
                scale = scale * 0.1;
                ix++;
                ch = buf[ix];
            };
        };

        // Scientific notation exponent (e.g. e-5, E+3)
        if (tolower(ch) == 'e')
        {
            ix++;
            ch = buf[ix];
            if (ch == '-')
            {
                exp_neg = true;
                ix++;
                ch = buf[ix];
            }
            else
            {
                if (ch == '+')
                {
                    ix++;
                    ch = buf[ix];
                };
            };

            while (isdigit(ch))
            {
                exp_val = (exp_val * 10) + (int)(ch - '0');
                ix++;
                ch = buf[ix];
            };

            if (exp_neg)
            {
                mult = 0.1;
            }
            else
            {
                mult = 10.0;
            };

            while (exp_val > 0)
            {
                val = val * mult;
                exp_val--;
            };
        };

        if (neg)
        {
            f = -val;
        }
        else
        {
            f = val;
        };
    }
}
