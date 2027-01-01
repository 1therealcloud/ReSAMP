#include "DxtToEtc.h"

#include "../../Core/Maths/Maths.h"

#include <limits.h>
#include <string.h>

// etc's pixels go by columns
#define ETC_PIXEL(x, y) ((x) * 4 + (y))

// a dxt block has four colours at most, so the search goes over them and not over the pixels
struct SBlock
{
    int32 colours[4][3];
    uint8 indices[16];            // by rows
    uint8 alphas[16];
};

static const int32 s_modifiers[8][2] = {{2, 8}, {5, 17}, {9, 29}, {13, 42}, {18, 60}, {24, 80}, {33, 106}, {47, 183}};
static const int32 s_distances[8] = {3, 6, 11, 16, 23, 32, 41, 64};
static const int8 s_alphaModifiers[16][8] = {
    {-3, -6, -9, -15, 2, 5, 8, 14}, {-3, -7, -10, -13, 2, 6, 9, 12}, {-2, -5, -8, -13, 1, 4, 7, 12}, {-2, -4, -6, -13, 1, 3, 5, 12},
    {-3, -6, -8, -12, 2, 5, 7, 11}, {-3, -7, -9, -11, 2, 6, 8, 10},  {-4, -7, -8, -11, 3, 6, 7, 10}, {-3, -5, -8, -11, 2, 4, 7, 10},
    {-2, -6, -8, -10, 1, 5, 7, 9},  {-2, -5, -8, -10, 1, 4, 7, 9},   {-2, -4, -8, -10, 1, 3, 7, 9},  {-2, -5, -7, -10, 1, 4, 6, 9},
    {-3, -4, -7, -10, 2, 3, 6, 9},  {-1, -2, -3, -10, 0, 1, 2, 9},   {-4, -6, -8, -9, 3, 5, 7, 8},   {-3, -5, -7, -9, 2, 4, 6, 8},
};
// one that changes nothing
#define ALPHA_FLAT_TABLE 13
#define ALPHA_FLAT_INDEX 4

static int32 Clamp255(int32 value)
{
    return value < 0 ? 0 : value > 255 ? 255 : value;
}

static void ReadDxtColours(SBlock& block, const uint8* pSrc, bool bFourColours)
{
    const uint32 a = pSrc[0] | pSrc[1] << 8, b = pSrc[2] | pSrc[3] << 8;
    for (int32 i = 0; i < 2; i++)
    {
        const uint32 colour = i ? b : a;
        block.colours[i][0] = (colour >> 11) * 255 / 31;
        block.colours[i][1] = (colour >> 5 & 63) * 255 / 63;
        block.colours[i][2] = (colour & 31) * 255 / 31;
    }
    bFourColours = bFourColours || a > b;
    for (int32 i = 0; i < 3; i++)
    {
        const int32 first = block.colours[0][i], second = block.colours[1][i];
        block.colours[2][i] = bFourColours ? (2 * first + second) / 3 : (first + second) / 2;
        block.colours[3][i] = bFourColours ? (first + 2 * second) / 3 : 0;
    }
    for (int32 i = 0; i < 16; i++)
        block.indices[i] = pSrc[4 + i / 4] >> i % 4 * 2 & 3;
    // the fourth is the transparent one otherwise
    for (int32 i = 0; i < 16; i++)
        block.alphas[i] = !bFourColours && block.indices[i] == 3 ? 0 : 255;
}

static void ReadDxtBlock(SBlock& block, const uint8* pSrc, int32 dxt)
{
    if (dxt == 1)
    {
        ReadDxtColours(block, pSrc, false);
        return;
    }
    ReadDxtColours(block, pSrc + 8, true);
    if (dxt == 3)
    {
        for (int32 i = 0; i < 16; i++)
            block.alphas[i] = (pSrc[i / 2] >> i % 2 * 4 & 15) * 17;
        return;
    }
    const uint32 a = pSrc[0], b = pSrc[1];
    uint32 alphas[8] = {a, b, 0, 0, 0, 0, 0, 255};
    const uint32 steps = a > b ? 7 : 5;
    for (uint32 i = 1; i < steps; i++)
        alphas[i + 1] = ((steps - i) * a + i * b) / steps;
    uint64 indices = 0;
    for (int32 i = 0; i < 6; i++)
        indices |= (uint64)pSrc[2 + i] << i * 8;
    for (int32 i = 0; i < 16; i++)
        block.alphas[i] = (uint8)alphas[indices >> i * 3 & 7];
}

// upside down, the first rows alone if the picture has no more
static void FlipBlock(SBlock& block, uint32 rows)
{
    const SBlock source = block;
    for (uint32 y = 0; y < rows; y++)
    {
        memcpy(block.indices + y * 4, source.indices + (rows - 1 - y) * 4, 4);
        memcpy(block.alphas + y * 4, source.alphas + (rows - 1 - y) * 4, 4);
    }
}

static int32 GetError(const int32* pColour, int32 r, int32 g, int32 b)
{
    r -= pColour[0];
    g -= pColour[1];
    b -= pColour[2];
    // green is seen the best, blue the least
    return 3 * r * r + 6 * g * g + b * b;
}

// the closest of four colours for each of the block's. the error of all its pixels
static int32 MatchColours(const SBlock& block, const int32* pCounts, const int32 (*pPaints)[3], uint8* pChoice)
{
    int32 total = 0;
    for (int32 i = 0; i < 4; i++)
    {
        if (!pCounts[i])
            continue;
        int32 best = INT_MAX;
        for (int32 j = 0; j < 4; j++)
        {
            const int32 error = GetError(block.colours[i], pPaints[j][0], pPaints[j][1], pPaints[j][2]);
            if (error < best)
            {
                best = error;
                pChoice[i] = (uint8)j;
            }
        }
        total += best * pCounts[i];
    }
    return total;
}

static void GetPaints(int32 (*pPaints)[3], const int32* pBase, int32 table)
{
    for (int32 j = 0; j < 4; j++)
    {
        const int32 modifier = (j & 2 ? -1 : 1) * s_modifiers[table][j & 1];
        for (int32 i = 0; i < 3; i++)
            pPaints[j][i] = Clamp255(pBase[i] + modifier);
    }
}

struct SHalf
{
    int32 table;
    uint8 choice[4];
    int32 error;
};

static SHalf MatchHalf(const SBlock& block, const int32* pCounts, const int32* pBase)
{
    SHalf best = {0, {0, 0, 0, 0}, INT_MAX};
    for (int32 table = 0; table < 8; table++)
    {
        int32 paints[4][3];
        SHalf half = {table, {0, 0, 0, 0}, 0};
        GetPaints(paints, pBase, table);
        half.error = MatchColours(block, pCounts, paints, half.choice);
        if (half.error < best.error)
            best = half;
    }
    return best;
}

static void WriteIndex(uint8* pDst, int32 pixel, int32 index)
{
    pDst[5 - pixel / 8] |= (index >> 1) << pixel % 8;
    pDst[7 - pixel / 8] |= (index & 1) << pixel % 8;
}

// etc1's: two halves, each has a base colour and four shades of it
static int32 EncodeHalves(uint8* pDst, const SBlock& block)
{
    int32 best = INT_MAX;
    for (int32 flip = 0; flip < 2; flip++)
    {
        int32 counts[2][4] = {};
        for (int32 i = 0; i < 16; i++)
            counts[flip ? i / 8 : i % 4 / 2][block.indices[i]]++;

        int32 average[2][3];
        for (int32 half = 0; half < 2; half++)
        {
            for (int32 i = 0; i < 3; i++)
            {
                int32 sum = 0;
                for (int32 j = 0; j < 4; j++)
                    sum += counts[half][j] * block.colours[j][i];
                average[half][i] = (sum + 4) / 8;
            }
        }

        // 5 bits each and the second close to the first, or 4 bits each
        int32 quantised[2][3], bases[2][3];
        bool bClose = true;
        for (int32 i = 0; i < 3; i++)
        {
            for (int32 half = 0; half < 2; half++)
            {
                quantised[half][i] = (average[half][i] * 31 + 127) / 255;
                bases[half][i] = quantised[half][i] << 3 | quantised[half][i] >> 2;
            }
            const int32 difference = quantised[1][i] - quantised[0][i];
            bClose = bClose && difference >= -4 && difference <= 3;
        }
        if (!bClose)
        {
            for (int32 i = 0; i < 6; i++)
            {
                quantised[i / 3][i % 3] = (average[i / 3][i % 3] * 15 + 127) / 255;
                bases[i / 3][i % 3] = quantised[i / 3][i % 3] * 17;
            }
        }

        const SHalf halves[2] = {MatchHalf(block, counts[0], bases[0]), MatchHalf(block, counts[1], bases[1])};
        if (halves[0].error + halves[1].error >= best)
            continue;
        best = halves[0].error + halves[1].error;

        for (int32 i = 0; i < 3; i++)
            pDst[i] = (uint8)(bClose ? quantised[0][i] << 3 | ((quantised[1][i] - quantised[0][i]) & 7) : quantised[0][i] << 4 | quantised[1][i]);
        pDst[3] = (uint8)(halves[0].table << 5 | halves[1].table << 2 | (bClose ? 2 : 0) | flip);
        memset(pDst + 4, 0, 4);
        for (int32 i = 0; i < 16; i++)
            WriteIndex(pDst, ETC_PIXEL(i % 4, i / 4), halves[flip ? i / 8 : i % 4 / 2].choice[block.indices[i]]);
    }
    return best;
}

// etc2's for two different colours in a block, where the shades of one don't do: written signs, edges.
// "h" has two shades of both, "t" one of the first and three of the second
static int32 EncodeTwoColours(uint8* pDst, const SBlock& block, int32 best)
{
    int32 counts[4] = {};
    for (int32 i = 0; i < 16; i++)
        counts[block.indices[i]]++;

    // the dxt colours in the order they are on their line: 0 2 3 1. it's split in two
    static const int32 s_line[4] = {0, 2, 3, 1};
    for (int32 split = 1; split < 4; split++)
    {
        int32 bases[2][3], quantised[2][3], numPixels[2] = {};
        for (int32 i = 0; i < 4; i++)
            numPixels[i >= split] += counts[s_line[i]];
        if (!numPixels[0] || !numPixels[1])
            continue;
        for (int32 side = 0; side < 2; side++)
        {
            for (int32 i = 0; i < 3; i++)
            {
                int32 sum = 0;
                for (int32 j = side ? split : 0; j < (side ? 4 : split); j++)
                    sum += counts[s_line[j]] * block.colours[s_line[j]][i];
                const int32 average = (sum + numPixels[side] / 2) / numPixels[side];
                quantised[side][i] = (average * 15 + 127) / 255;
                bases[side][i] = quantised[side][i] * 17;
            }
        }

        // 0 for h, 1 and 2 for t with either as the single one
        for (int32 mode = 0; mode < 3; mode++)
        {
            for (int32 distance = 0; distance < 8; distance++)
            {
                const int32 shift = s_distances[distance];
                const int32 single = mode == 2;
                int32 paints[4][3];
                for (int32 i = 0; i < 3; i++)
                {
                    if (mode == 0)
                    {
                        paints[0][i] = Clamp255(bases[0][i] + shift);
                        paints[1][i] = Clamp255(bases[0][i] - shift);
                        paints[2][i] = Clamp255(bases[1][i] + shift);
                        paints[3][i] = Clamp255(bases[1][i] - shift);
                    }
                    else
                    {
                        paints[0][i] = bases[single][i];
                        paints[1][i] = Clamp255(bases[!single][i] + shift);
                        paints[2][i] = bases[!single][i];
                        paints[3][i] = Clamp255(bases[!single][i] - shift);
                    }
                }
                uint8 choice[4] = {};
                const int32 error = MatchColours(block, counts, paints, choice);
                if (error >= best)
                    continue;

                const int32 *pFirst = quantised[mode == 0 ? 0 : single], *pSecond = quantised[mode == 0 ? 1 : !single];
                if (mode == 0)
                {
                    // the distance's last bit is which colour is the greater
                    const int32 a = pFirst[0] << 8 | pFirst[1] << 4 | pFirst[2], b = pSecond[0] << 8 | pSecond[1] << 4 | pSecond[2];
                    const bool bSwap = (a >= b) != (distance & 1);
                    if (bSwap && a == b)
                        continue;
                    if (bSwap)
                    {
                        const int32* pOther = pFirst;
                        pFirst = pSecond;
                        pSecond = pOther;
                        for (uint8& index : choice)
                            index ^= 2;
                    }
                }
                best = error;

                // the modes are the values etc1's differences can't have: of the red for t, of the green for h. the bits that
                // aren't used make them so
                if (mode == 0)
                {
                    const int32 high = (pFirst[1] & 1) << 1 | pFirst[2] >> 3, low = pFirst[2] >> 1 & 3;
                    pDst[0] = (uint8)((pFirst[1] & 8 ? 0x80 : 0) | pFirst[0] << 3 | pFirst[1] >> 1);
                    pDst[1] = (uint8)((high + low >= 4 ? 0xE0 : 0x04) | high << 3 | low);
                    pDst[2] = (uint8)((pFirst[2] & 1) << 7 | pSecond[0] << 3 | pSecond[1] >> 1);
                    pDst[3] = (uint8)((pSecond[1] & 1) << 7 | pSecond[2] << 3 | (distance >> 2) << 2 | 2 | (distance >> 1 & 1));
                }
                else
                {
                    const int32 high = pFirst[0] >> 2, low = pFirst[0] & 3;
                    pDst[0] = (uint8)((high + low >= 4 ? 0xE0 : 0x04) | high << 3 | low);
                    pDst[1] = (uint8)(pFirst[1] << 4 | pFirst[2]);
                    pDst[2] = (uint8)(pSecond[0] << 4 | pSecond[1]);
                    pDst[3] = (uint8)(pSecond[2] << 4 | (distance >> 1) << 2 | 2 | (distance & 1));
                }
                memset(pDst + 4, 0, 4);
                for (int32 i = 0; i < 16; i++)
                    WriteIndex(pDst, ETC_PIXEL(i % 4, i / 4), choice[block.indices[i]]);
            }
        }
    }
    return best;
}

// 8 values around a base one
static void EncodeAlpha(uint8* pDst, const uint8* pAlphas)
{
    int32 low = 255, high = 0;
    for (int32 i = 0; i < 16; i++)
    {
        low = MIN(low, (int32)pAlphas[i]);
        high = MAX(high, (int32)pAlphas[i]);
    }

    int32 bestBase = low, bestTable = ALPHA_FLAT_TABLE, bestMultiplier = 1, best = low == high ? 0 : INT_MAX;
    uint8 bestIndices[16];
    memset(bestIndices, ALPHA_FLAT_INDEX, sizeof(bestIndices));
    for (int32 table = 0; table < 16 && best; table++)
    {
        const int8* pModifiers = s_alphaModifiers[table];
        const int32 range = pModifiers[7] - pModifiers[3];
        const int32 multiplier = MIN((high - low + range - 1) / range, 15);
        // the ends are met from both sides: what's over 255 or under 0 is cut
        const int32 base = Clamp255(low - pModifiers[3] * multiplier - (range * multiplier - (high - low)) / 2);
        int32 values[8];
        for (int32 i = 0; i < 8; i++)
            values[i] = Clamp255(base + pModifiers[i] * multiplier);

        uint8 indices[16];
        int32 error = 0;
        for (int32 i = 0; i < 16 && error < best; i++)
        {
            if (i && pAlphas[i] == pAlphas[i - 1])
            {
                indices[i] = indices[i - 1];
                error += (values[indices[i]] - pAlphas[i]) * (values[indices[i]] - pAlphas[i]);
                continue;
            }
            int32 closest = INT_MAX;
            for (int32 j = 0; j < 8; j++)
            {
                const int32 difference = (values[j] - pAlphas[i]) * (values[j] - pAlphas[i]);
                if (difference < closest)
                {
                    closest = difference;
                    indices[i] = (uint8)j;
                }
            }
            error += closest;
        }
        if (error < best)
        {
            best = error;
            bestBase = base;
            bestTable = table;
            bestMultiplier = multiplier;
            memcpy(bestIndices, indices, sizeof(bestIndices));
        }
    }

    uint64 bits = 0;
    for (int32 i = 0; i < 16; i++)
        bits |= (uint64)bestIndices[i] << (45 - ETC_PIXEL(i % 4, i / 4) * 3);
    pDst[0] = (uint8)bestBase;
    pDst[1] = (uint8)(bestMultiplier << 4 | bestTable);
    for (int32 i = 0; i < 6; i++)
        pDst[2 + i] = (uint8)(bits >> (40 - i * 8));
}

bool CanConvertDxtToEtc(uint32 height)
{
    return height < 4 || height % 4 == 0;
}

void ConvertDxtToEtc(uint8* pDst, const uint8* pSrc, int32 dxt, bool bAlpha, uint32 width, uint32 height)
{
    // the error of a pixel this close isn't seen, the other modes aren't tried for it
    constexpr int32 GOOD_ERROR = 16 * 10 * 3 * 3;
    const uint32 across = (width + 3) / 4, down = (height + 3) / 4;
    const uint32 srcSize = dxt == 1 ? 8 : 16, dstSize = bAlpha ? 16 : 8;
    for (uint32 y = 0; y < down; y++)
    {
        const uint8* pSrcBlock = pSrc + (size_t)(down - 1 - y) * across * srcSize;
        // apart from the destination: that's the memory the gpu copies from, it may be slow to read
        uint8 result[16];
        for (uint32 x = 0; x < across; x++, pSrcBlock += srcSize, pDst += dstSize)
        {
            // flat areas are many blocks of the same
            if (x && memcmp(pSrcBlock, pSrcBlock - srcSize, srcSize) == 0)
            {
                memcpy(pDst, result, dstSize);
                continue;
            }
            SBlock block;
            ReadDxtBlock(block, pSrcBlock, dxt);
            FlipBlock(block, MIN(height, 4u));
            if (bAlpha)
                EncodeAlpha(result, block.alphas);
            uint8* pColour = result + dstSize - 8;
            const int32 error = EncodeHalves(pColour, block);
            if (error > GOOD_ERROR)
                EncodeTwoColours(pColour, block, error);
            memcpy(pDst, result, dstSize);
        }
    }
}
