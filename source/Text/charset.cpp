#include "charset.h"

#include "../platform/platform.h"

#include <SDL3/SDL.h>
#include <iconv.h>
#include <mutex>

#include <errno.h>
#include <string.h>

bool CharsetExists(const char* charset)
{
    iconv_t cd = iconv_open("UTF-8", charset);
    if (cd == (iconv_t)-1)
        return false;
    iconv_close(cd);
    return true;
}

// empty for the system's
static char s_serverCharset[64];

const char* GetServerCharset()
{
    return s_serverCharset[0] ? s_serverCharset : GetSystemCharset();
}

bool SetServerCharset(const char* charset)
{
    if (!charset || !*charset)
    {
        s_serverCharset[0] = '\0';
        return true;
    }
    if (strlen(charset) >= sizeof(s_serverCharset) || !CharsetExists(charset))
        return false;
    StrCopy(s_serverCharset, charset);
    return true;
}

// one iconv descriptor per direction, opened on first use
struct Converter
{
    char from[64];
    char to[64];
    iconv_t cd;
};

static Converter s_converters[8];
static int s_converterCount;
static std::mutex s_converterMutex;

static iconv_t GetConverter(const char* from, const char* to)
{
    for (int i = 0; i < s_converterCount; i++)
    {
        if (strcmp(s_converters[i].from, from) == 0 && strcmp(s_converters[i].to, to) == 0)
            return s_converters[i].cd;
    }
    iconv_t cd = iconv_open(to, from);
    if (s_converterCount < (int)(sizeof(s_converters) / sizeof(s_converters[0])) && strlen(from) < 64 && strlen(to) < 64)
    {
        Converter& converter = s_converters[s_converterCount++];
        StrCopy(converter.from, from);
        StrCopy(converter.to, to);
        converter.cd = cd;
    }
    return cd;
}

// the length of the character at text, for skipping one the converter refuses
static size_t InputCharLength(bool utf8, const char* text, size_t left)
{
    size_t length = 1;
    if (utf8)
    {
        unsigned char lead = (unsigned char)text[0];
        if (lead >= 0xF0)
            length = 4;
        else if (lead >= 0xE0)
            length = 3;
        else if (lead >= 0xC0)
            length = 2;
        // a broken sequence ends at the first byte that doesn't continue it
        for (size_t i = 1; i < length; i++)
        {
            if (i >= left || ((unsigned char)text[i] & 0xC0) != 0x80)
                return i;
        }
    }
    return length < left ? length : left;
}

size_t ConvertCharset(const char* fromCharset, const char* toCharset, const char* text, char* out, size_t outSize)
{
    if (outSize == 0)
        return 0;
    out[0] = '\0';
    if (!text || !*text)
        return 0;

    std::lock_guard<std::mutex> lock(s_converterMutex);
    iconv_t cd = GetConverter(fromCharset, toCharset);
    bool utf8 = SDL_strcasecmp(fromCharset, "UTF-8") == 0;
    char* input = (char*)text;
    size_t inputLeft = strlen(text);
    char* output = out;
    size_t outputLeft = outSize - 1;

    if (cd == (iconv_t)-1)
    {
        // no such charset: ascii passes, the rest is unknown
        while (inputLeft && outputLeft)
        {
            size_t length = InputCharLength(utf8, input, inputLeft);
            *output++ = (unsigned char)*input < 0x80 ? *input : '?';
            outputLeft--;
            input += length;
            inputLeft -= length;
        }
        *output = '\0';
        return (size_t)(output - out);
    }

    iconv(cd, NULL, NULL, NULL, NULL);
    while (inputLeft)
    {
        if (iconv(cd, &input, &inputLeft, &output, &outputLeft) != (size_t)-1)
            break;
        // E2BIG: out is full, iconv stopped on a whole character
        if (errno != EILSEQ && errno != EINVAL)
            break;
        // characters the other side can't represent become '?' (sa-mp passed the bytes through)
        size_t length = InputCharLength(utf8, input, inputLeft);
        input += length;
        inputLeft -= length;
        if (!outputLeft)
            break;
        *output++ = '?';
        outputLeft--;
    }
    // stateful charsets return to their initial state
    iconv(cd, NULL, NULL, &output, &outputLeft);
    *output = '\0';
    return (size_t)(output - out);
}

size_t ServerToUtf8(const char* text, char* out, size_t outSize)
{
    return ConvertCharset(GetServerCharset(), "UTF-8", text, out, outSize);
}

size_t Utf8ToServer(const char* text, char* out, size_t outSize)
{
    return ConvertCharset("UTF-8", GetServerCharset(), text, out, outSize);
}

size_t Utf8Length(const char* text)
{
    size_t length = 0;
    size_t left = text ? strlen(text) : 0;

    while (left > 0)
    {
        size_t step = InputCharLength(true, text, left);
        text += step;
        left -= step;
        length++;
    }
    return length;
}

size_t Utf8Copy(char* out, size_t outSize, const char* text, size_t maxChars)
{
    size_t length = 0;
    size_t left = text ? strlen(text) : 0;

    if (outSize == 0)
        return 0;
    while (left > 0 && maxChars > 0)
    {
        size_t step = InputCharLength(true, text, left);
        if (length + step + 1 > outSize)
            break;
        memcpy(out + length, text, step);
        length += step;
        text += step;
        left -= step;
        maxChars--;
    }
    out[length] = '\0';
    return length;
}
