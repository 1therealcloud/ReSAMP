// floats four and eight at a time, for the insides of maths functions and long loops. Vec4 is sse2 or 64-bit arm's
// neon where the build has them, plain floats elsewhere. Vec8 is avx2, only in functions marked SIMD_AVX2 that are called after CCpuInfo::HasAVX2
#pragma once

#include "../Platform/common.h"
#include "../_types.h"

// msvc doesn't define __SSE2__, its 32-bit builds have it by default
#if defined(ARCH_X64) || defined(__SSE2__) || (defined(_M_IX86_FP) && _M_IX86_FP >= 2)
#define SIMD_SSE2
#include <immintrin.h>
#elif defined(ARCH_ARM64)
#define SIMD_NEON
#include <arm_neon.h>
#endif

#include <string.h>

// inlined and optimised in a debug build too, where the calls would make it slower than plain floats. On msvc the files
// that use this need /Ob1 there (source/CMakeLists.txt), and their functions go between SIMD_BEGIN and SIMD_END
#if defined(COMPILER_MSVC)
#define SIMD_INLINE __forceinline
#else
#define SIMD_INLINE inline __attribute__((always_inline))
#endif
#if defined(COMPILER_MSVC) && defined(_DEBUG)
#define SIMD_BEGIN __pragma(runtime_checks("", off)) __pragma(optimize("gt", on))
#define SIMD_END __pragma(optimize("", on)) __pragma(runtime_checks("", restore))
#else
#define SIMD_BEGIN
#define SIMD_END
#endif

SIMD_BEGIN

#ifdef SIMD_SSE2
// msvc takes any instruction set's intrinsics anywhere, gcc and clang only in a function marked for it
#if defined(COMPILER_MSVC)
#define SIMD_AVX2
#else
#define SIMD_AVX2 __attribute__((target("avx2")))
#endif

struct Vec4
{
    __m128 v;

    SIMD_INLINE Vec4() {}
    SIMD_INLINE Vec4(__m128 value) : v(value) {}

    SIMD_INLINE static Vec4 Splat(float f)
    {
        return _mm_set1_ps(f);
    }
    SIMD_INLINE static Vec4 Set(float x, float y, float z, float w)
    {
        return _mm_setr_ps(x, y, z, w);
    }
    // reads 16 bytes, w is 0: a matrix's column, whose pad may hold rw's flags
    SIMD_INLINE static Vec4 LoadColumn(const float* p)
    {
        return _mm_and_ps(_mm_loadu_ps(p), _mm_castsi128_ps(_mm_setr_epi32(-1, -1, -1, 0)));
    }
    SIMD_INLINE static Vec4 LoadBytes(const uint8* p)
    {
        int32 bytes;
        memcpy(&bytes, p, sizeof(bytes));
        const __m128i zero = _mm_setzero_si128();
        return _mm_cvtepi32_ps(_mm_unpacklo_epi16(_mm_unpacklo_epi8(_mm_cvtsi32_si128(bytes), zero), zero));
    }
    SIMD_INLINE void Store3(float* p) const
    {
        _mm_store_sd((double*)p, _mm_castps_pd(v));
        _mm_store_ss(p + 2, _mm_movehl_ps(v, v));
    }
    SIMD_INLINE void Store4(float* p) const
    {
        _mm_storeu_ps(p, v);
    }
    // the fractions cut off, for values of 0 to 255
    SIMD_INLINE void StoreBytes(uint8* p) const
    {
        __m128i i = _mm_cvttps_epi32(v);
        i = _mm_packs_epi32(i, i);
        const int32 bytes = _mm_cvtsi128_si32(_mm_packus_epi16(i, i));
        memcpy(p, &bytes, sizeof(bytes));
    }
    // of the 3x3 part, w stays 0
    SIMD_INLINE static void Transpose3(Vec4& a, Vec4& b, Vec4& c)
    {
        __m128 d = _mm_setzero_ps();
        _MM_TRANSPOSE4_PS(a.v, b.v, c.v, d);
    }
};

SIMD_INLINE Vec4 operator+(const Vec4& a, const Vec4& b)
{
    return _mm_add_ps(a.v, b.v);
}
SIMD_INLINE Vec4 operator*(const Vec4& a, const Vec4& b)
{
    return _mm_mul_ps(a.v, b.v);
}

struct Vec8
{
    __m256 v;

    SIMD_AVX2 SIMD_INLINE Vec8() {}
    SIMD_AVX2 SIMD_INLINE Vec8(__m256 value) : v(value) {}

    // the same four in both halves
    SIMD_AVX2 SIMD_INLINE static Vec8 Twice(const Vec4& half)
    {
        return _mm256_insertf128_ps(_mm256_castps128_ps256(half.v), half.v, 1);
    }
    SIMD_AVX2 SIMD_INLINE static Vec8 LoadBytes(const uint8* p)
    {
        return _mm256_cvtepi32_ps(_mm256_cvtepu8_epi32(_mm_loadl_epi64((const __m128i*)p)));
    }
    // the fractions cut off, for values of 0 to 255
    SIMD_AVX2 SIMD_INLINE void StoreBytes(uint8* p) const
    {
        const __m256i i = _mm256_cvttps_epi32(v);
        const __m128i words = _mm_packs_epi32(_mm256_castsi256_si128(i), _mm256_extracti128_si256(i, 1));
        _mm_storel_epi64((__m128i*)p, _mm_packus_epi16(words, words));
    }
    // at an avx2 function's end, the sse code after it is slow on some processors otherwise
    SIMD_AVX2 SIMD_INLINE static void End()
    {
        _mm256_zeroupper();
    }
};

SIMD_AVX2 SIMD_INLINE Vec8 operator+(const Vec8& a, const Vec8& b)
{
    return _mm256_add_ps(a.v, b.v);
}
SIMD_AVX2 SIMD_INLINE Vec8 operator*(const Vec8& a, const Vec8& b)
{
    return _mm256_mul_ps(a.v, b.v);
}
#elif defined(SIMD_NEON)
struct Vec4
{
    float32x4_t v;

    SIMD_INLINE Vec4() {}
    SIMD_INLINE Vec4(float32x4_t value) : v(value) {}

    SIMD_INLINE static Vec4 Splat(float f)
    {
        return vdupq_n_f32(f);
    }
    SIMD_INLINE static Vec4 Set(float x, float y, float z, float w)
    {
        const float values[4] = {x, y, z, w};
        return vld1q_f32(values);
    }
    SIMD_INLINE static Vec4 LoadColumn(const float* p)
    {
        return vsetq_lane_f32(0.0f, vld1q_f32(p), 3);
    }
    SIMD_INLINE static Vec4 LoadBytes(const uint8* p)
    {
        uint32 bytes;
        memcpy(&bytes, p, sizeof(bytes));
        return vcvtq_f32_u32(vmovl_u16(vget_low_u16(vmovl_u8(vreinterpret_u8_u32(vdup_n_u32(bytes))))));
    }
    SIMD_INLINE void Store3(float* p) const
    {
        vst1_f32(p, vget_low_f32(v));
        vst1q_lane_f32(p + 2, v, 2);
    }
    SIMD_INLINE void Store4(float* p) const
    {
        vst1q_f32(p, v);
    }
    SIMD_INLINE void StoreBytes(uint8* p) const
    {
        const uint16x4_t words = vqmovn_u32(vcvtq_u32_f32(v));
        const uint32 bytes = vget_lane_u32(vreinterpret_u32_u8(vqmovn_u16(vcombine_u16(words, words))), 0);
        memcpy(p, &bytes, sizeof(bytes));
    }
    SIMD_INLINE static void Transpose3(Vec4& a, Vec4& b, Vec4& c)
    {
        const float32x4_t zero = vdupq_n_f32(0.0f);
        const float32x4_t abEven = vtrn1q_f32(a.v, b.v);
        const float32x4_t abOdd = vtrn2q_f32(a.v, b.v);
        const float32x4_t cEven = vtrn1q_f32(c.v, zero);
        const float32x4_t cOdd = vtrn2q_f32(c.v, zero);
        a.v = vcombine_f32(vget_low_f32(abEven), vget_low_f32(cEven));
        b.v = vcombine_f32(vget_low_f32(abOdd), vget_low_f32(cOdd));
        c.v = vcombine_f32(vget_high_f32(abEven), vget_high_f32(cEven));
    }
};

// not vfmaq_f32: it rounds once, the results would differ from sse2's
SIMD_INLINE Vec4 operator+(const Vec4& a, const Vec4& b)
{
    return vaddq_f32(a.v, b.v);
}
SIMD_INLINE Vec4 operator*(const Vec4& a, const Vec4& b)
{
    return vmulq_f32(a.v, b.v);
}
#else
struct Vec4
{
    float v[4];

    SIMD_INLINE static Vec4 Splat(float f)
    {
        return Set(f, f, f, f);
    }
    SIMD_INLINE static Vec4 Set(float x, float y, float z, float w)
    {
        Vec4 r;
        r.v[0] = x;
        r.v[1] = y;
        r.v[2] = z;
        r.v[3] = w;
        return r;
    }
    SIMD_INLINE static Vec4 LoadColumn(const float* p)
    {
        return Set(p[0], p[1], p[2], 0.0f);
    }
    SIMD_INLINE static Vec4 LoadBytes(const uint8* p)
    {
        return Set(p[0], p[1], p[2], p[3]);
    }
    SIMD_INLINE void Store3(float* p) const
    {
        memcpy(p, v, 3 * sizeof(float));
    }
    SIMD_INLINE void Store4(float* p) const
    {
        memcpy(p, v, sizeof(v));
    }
    SIMD_INLINE void StoreBytes(uint8* p) const
    {
        for (int32 i = 0; i < 4; i++)
            p[i] = (uint8)v[i];
    }
    SIMD_INLINE static void Transpose3(Vec4& a, Vec4& b, Vec4& c)
    {
        const Vec4 x = Set(a.v[0], b.v[0], c.v[0], 0.0f);
        const Vec4 y = Set(a.v[1], b.v[1], c.v[1], 0.0f);
        const Vec4 z = Set(a.v[2], b.v[2], c.v[2], 0.0f);
        a = x;
        b = y;
        c = z;
    }
};

SIMD_INLINE Vec4 operator+(const Vec4& a, const Vec4& b)
{
    return Vec4::Set(a.v[0] + b.v[0], a.v[1] + b.v[1], a.v[2] + b.v[2], a.v[3] + b.v[3]);
}
SIMD_INLINE Vec4 operator*(const Vec4& a, const Vec4& b)
{
    return Vec4::Set(a.v[0] * b.v[0], a.v[1] * b.v[1], a.v[2] * b.v[2], a.v[3] * b.v[3]);
}
#endif

SIMD_END
