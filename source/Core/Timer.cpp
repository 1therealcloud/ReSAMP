#include "Timer.h"

#include "../Maths/Maths.h"
#include "../platform/platform.h"
#include "../Renderer/specialfx.h"
#include "../skeleton/skeleton.h"

struct TimerDefinition
{
    uint64 (*GetTime)();
    uint32 millisecondRatio;
};

bool CTimer::bSkipProcessThisFrame;
bool CTimer::bSlowMotionActive;
uint32 CTimer::m_snTimeInMilliseconds;
uint32 CTimer::m_snTimeInMillisecondsNonClipped;
uint32 CTimer::m_snTimeInMillisecondsPauseMode;
uint32 CTimer::m_snPreviousTimeInMilliseconds;
uint32 CTimer::m_snPPreviousTimeInMilliseconds;
uint32 CTimer::m_snPPPreviousTimeInMilliseconds;
uint32 CTimer::m_snPPPPreviousTimeInMilliseconds;
uint32 CTimer::m_snPreviousTimeInMillisecondsNonClipped;
float CTimer::ms_fTimeScale;
float CTimer::ms_fSlowMotionScale;
float CTimer::ms_fTimeStep;
float CTimer::ms_fTimeStepNonClipped;
float CTimer::ms_fOldTimeStep;
float CTimer::game_FPS;
uint32 CTimer::m_FrameCounter;
bool CTimer::m_UserPause;
bool CTimer::m_CodePause;
uint32 CTimer::ms_nTimeStepMs;
uint32 CTimer::ms_nTimeStepMsNonClipped;
uint32 CTimer::ms_nTicks30;
uint32 CTimer::m_FrameCounter30;
uint32 CTimer::ms_nRealTicks30;
uint32 CTimer::m_RealFrameCounter30;
// deviation: fractional ms carried between frames, so the ms clocks keep the real rate at any frame rate as at 30 fps
static double gMsCarry;
static double gMsCarryNonClipped;
static double gMsCarryPauseMode;
static double gStepMsCarry;
static double gStepMsCarryNonClipped;
static double gTicks30Carry;
static double gRealTicks30Carry;
static uint32 TakeWholeMs(double& carry, double ms)
{
    carry += ms;
    uint32 whole = (uint32)carry;
    carry -= whole;
    return whole;
}
static uint32 gSuspendDepth;
static bool gTimerRunning;
static uint64 oldTimerValue;
static uint64 suspendTimerValue;
TimerDefinition timerDef;

uint64 GetMillisecondTime()
{
    return RsTimer();
}

uint64 GetPerformanceTime()
{
    return PlatGetPerformanceCounter();
}

void CTimer::Initialise()
{
    uint64 (*GetTime)();

    m_UserPause = false;
    m_CodePause = false;
    bSlowMotionActive = false;
    bSkipProcessThisFrame = false;
    m_snTimeInMillisecondsNonClipped = 1;
    m_snTimeInMillisecondsPauseMode = 1;
    m_snPreviousTimeInMilliseconds = m_snPPreviousTimeInMilliseconds = m_snPPPreviousTimeInMilliseconds = m_snPPPPreviousTimeInMilliseconds = 0;
    m_snPreviousTimeInMillisecondsNonClipped = 0;
    ms_fTimeStep = ms_fTimeScale = 1.0f;
    ms_fOldTimeStep = 1.0f;
    ms_fSlowMotionScale = -1.0f;
    m_snTimeInMilliseconds = 0;
    m_FrameCounter = 0;
    gSuspendDepth = 0;
    gTimerRunning = false;
    game_FPS = 0.0f;
    gMsCarry = gMsCarryNonClipped = gMsCarryPauseMode = gStepMsCarry = gStepMsCarryNonClipped = 0.0;
    gTicks30Carry = gRealTicks30Carry = 0.0;
    ms_nTimeStepMs = ms_nTimeStepMsNonClipped = 0;
    ms_nTicks30 = m_FrameCounter30 = ms_nRealTicks30 = m_RealFrameCounter30 = 0;

    // the performance counter where there is one, as the original's QueryPerformanceFrequency test: whole
    // milliseconds make the time step jump by 5% a frame
    uint32 frequency = (uint32)PlatGetPerformanceFrequency();
    if (frequency >= 1000)
    {
        GetTime = GetPerformanceTime;
        timerDef.millisecondRatio = frequency / 1000;
    }
    else
    {
        GetTime = GetMillisecondTime;
        timerDef.millisecondRatio = 1;
    }

    timerDef.GetTime = GetTime;
    oldTimerValue = GetTime();
}

void CTimer::Shutdown()
{
    gTimerRunning = false;
}

void CTimer::Update()
{
    if (!timerDef.GetTime)
        return;

    gTimerRunning = true;
    game_FPS = 1000.0f / (m_snTimeInMillisecondsNonClipped - m_snPreviousTimeInMillisecondsNonClipped);

    m_snPPPPreviousTimeInMilliseconds = m_snPPPreviousTimeInMilliseconds;
    m_snPPPreviousTimeInMilliseconds = m_snPPreviousTimeInMilliseconds;
    m_snPPreviousTimeInMilliseconds = m_snPreviousTimeInMilliseconds;
    m_snPreviousTimeInMilliseconds = m_snTimeInMilliseconds;
    m_snPreviousTimeInMillisecondsNonClipped = m_snTimeInMillisecondsNonClipped;

    uint64 time = timerDef.GetTime();

    float timeElapsed;

    timeElapsed = (time - oldTimerValue);

    if (!m_UserPause && !m_CodePause)
        timeElapsed *= ms_fTimeScale;

    oldTimerValue = time;
    // deviation: carry the fraction at any frame rate as at 30 fps
    m_snTimeInMillisecondsPauseMode += TakeWholeMs(gMsCarryPauseMode, (double)timeElapsed / timerDef.millisecondRatio);
    // deviation: real-time 30 Hz ticks, capped as the game step is, for presentation at any frame rate as at 30 fps
    double realMs = (double)timeElapsed / timerDef.millisecondRatio;
    ms_nRealTicks30 = TakeWholeMs(gRealTicks30Carry, MIN(realMs, 60.0) * 30.0 / 1000.0);
    m_RealFrameCounter30 += ms_nRealTicks30;

    if (m_UserPause || m_CodePause)
        timeElapsed = 0.0f;

    UpdateVariables(timeElapsed);

    m_FrameCounter++;
}

// (solo38, 2026-11-14) Matches now Maths.h has CMaths::Min/Max as the original's if and else: the if form leaves
// Min's result one merged value, so cl doesn't thread the 3.0f arm past SetTimeStep's test as it did with the ternary,
// where this was a draft 34 bytes off. No `(float)` on millisecondsElapsed's line (solo40's column diff: the original
// has 7 characters fewer ahead of the divide), but the brackets stay: without them the divide comes after the
// conversion (6 bytes).
// (solo11, 2026-11-14) Written as the original's DWARF and line table have it: one local, millisecondsElapsed (370),
// no clipped local (the clamp is part of 377's `+=`, its conversion at the right-hand side's first column), and
// `SetTimeStep(CMaths::Min(...))` on 394 (Min and SetTimeStep are its two inlined calls). The clamp as MIN(300, x) gives
// the original's `jbe` (MIN(x, 300) gives `jb`), so no local is needed for it.
void CTimer::UpdateVariables(float timeElapsed)
{
    float millisecondsElapsed = (timeElapsed / timerDef.millisecondRatio);

    // deviation: the clocks carry the fractional ms, so they advance at the real rate at any frame rate as at 30 fps
    m_snTimeInMillisecondsNonClipped += TakeWholeMs(gMsCarryNonClipped, millisecondsElapsed);
    ms_fTimeStepNonClipped = millisecondsElapsed / 20.0f;

    uint32 wholeMs = TakeWholeMs(gMsCarry, millisecondsElapsed);
    m_snTimeInMilliseconds += MIN(300, wholeMs);

    if (ms_fTimeStepNonClipped < 0.01f && !m_UserPause && !m_CodePause && !CSpecialFX::bSnapShotActive)
        ms_fTimeStepNonClipped = 0.01f;

    ms_fOldTimeStep = ms_fTimeStep;
    SetTimeStep(CMaths::Min(ms_fTimeStepNonClipped, 3.0f));

    // deviation: one whole-ms step per frame with the fraction carried, for GetTimeElapsedInMilliseconds at any
    // frame rate as at 30 fps
    ms_nTimeStepMs = TakeWholeMs(gStepMsCarry, (double)ms_fTimeStep / TIMER_STEPS_PER_SECOND * 1000.0);
    ms_nTimeStepMsNonClipped = TakeWholeMs(gStepMsCarryNonClipped, (double)ms_fTimeStepNonClipped / TIMER_STEPS_PER_SECOND * 1000.0);
    // deviation: game-time 30 Hz ticks for per-frame events at any frame rate as at 30 fps
    ms_nTicks30 = TakeWholeMs(gTicks30Carry, (double)ms_fTimeStep / TIMER_STEP_AT_30FPS);
    m_FrameCounter30 += ms_nTicks30;
}

void CTimer::Suspend()
{
    if (gTimerRunning)
    {
        gSuspendDepth++;
        if (gSuspendDepth <= 1)
            suspendTimerValue = timerDef.GetTime();
    }
}

void CTimer::Resume()
{
    if (!gTimerRunning)
        return;

    gSuspendDepth--;
    if (gSuspendDepth != 0)
        return;

    // (rvs) libGTASA's rows: the decrement on its own line (414:15), the depth test's return at the closing brace
    // (421:1), `time` (DWARF 419, a uint64) set at 419:16/25 and `+= time - suspendTimerValue` at 420:16/24/26, all at
    // depth 1. An r15c splice of this text into Android's file gives those columns (the first test's one to the right:
    // `if(`) and libGTASA's bytes. Was an RV note (rvn), whose trial declared `time` a uint32; as the DWARF's uint64 it
    // gives PC's bytes
    uint64 time = timerDef.GetTime();
    oldTimerValue += time - suspendTimerValue;
}

uint32 CTimer::GetCyclesPerMillisecond()
{
    return timerDef.millisecondRatio;
}

uint32 CTimer::GetCurrentTimeInCycles()
{
    // deviation: the original reads the performance counter directly; before Initialise sets timerDef.GetTime the
    // calls count milliseconds, as the ratio of one does then
    // deviation: saturate instead of wrapping, which a fast counter does after seconds and the frame limiter
    // would read as a frame that just began
    uint64 cycles = timerDef.GetTime ? timerDef.GetTime() - oldTimerValue : GetMillisecondTime() - oldTimerValue;
    return (uint32)MIN(cycles, (uint64)UINT32_MAX);
}

void CTimer::Stop()
{
    m_snPreviousTimeInMilliseconds = m_snPPreviousTimeInMilliseconds = m_snPPPreviousTimeInMilliseconds = m_snPPPPreviousTimeInMilliseconds = m_snTimeInMilliseconds;
    gTimerRunning = false;
    m_snPreviousTimeInMillisecondsNonClipped = m_snTimeInMillisecondsNonClipped;
}

bool CTimer::GetIsSlowMotionActive()
{
    if (ms_fTimeScale < 1.0f)
        return true;
    return false;
}

void CTimer::StartUserPause()
{
    m_UserPause = true;
}

void CTimer::EndUserPause()
{
    m_UserPause = false;
}
