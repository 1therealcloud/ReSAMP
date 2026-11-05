.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTimer__m_snTimeInMillisecondsNonClipped:byte
extern _Z18GetMillisecondTimev:near
extern _Z18GetPerformanceTimev:near
extern _ZN6CTimer11m_CodePauseE:byte
extern _ZN6CTimer11m_UserPauseE:byte
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer13ms_fTimeScaleE:byte
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CTimer15ms_fOldTimeStepE:byte
extern _ZN6CTimer17bSlowMotionActiveE:byte
extern _ZN6CTimer19ms_fSlowMotionScaleE:byte
extern _ZN6CTimer21bSkipProcessThisFrameE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CTimer30m_snPreviousTimeInMillisecondsE:byte
extern _ZN6CTimer31m_snPPreviousTimeInMillisecondsE:byte
extern _ZN6CTimer31m_snTimeInMillisecondsPauseModeE:byte
extern _ZN6CTimer32m_snPPPreviousTimeInMillisecondsE:byte
extern _ZN6CTimer33m_snPPPPreviousTimeInMillisecondsE:byte
extern _ZN6CTimer40m_snPreviousTimeInMillisecondsNonClippedE:byte
extern _ZN6CTimer8game_FPSE:byte
extern __imp__QueryPerformanceFrequency@4:byte
extern _enableTimedebug:byte
extern _renderStartTimeHigh:byte
extern _renderStartTimeLow:byte
extern _renderTimerPauseCount:byte
extern _timerFunction:byte
extern timerDef:byte
public _ZN6CTimer10InitialiseEv
public loc_56188f
public loc_56189e
.text segment byte public use32 'CODE'
_ZN6CTimer10InitialiseEv:
xor eax, eax
mov byte ptr ds:[_ZN6CTimer11m_UserPauseE], al
mov byte ptr ds:[_ZN6CTimer11m_CodePauseE], al
mov byte ptr ds:[_ZN6CTimer17bSlowMotionActiveE], al
mov byte ptr ds:[_ZN6CTimer21bSkipProcessThisFrameE], al
mov dword ptr ds:[_ZN6CTimer33m_snPPPPreviousTimeInMillisecondsE], eax
mov dword ptr ds:[_ZN6CTimer32m_snPPPreviousTimeInMillisecondsE], eax
mov dword ptr ds:[_ZN6CTimer31m_snPPreviousTimeInMillisecondsE], eax
mov dword ptr ds:[_ZN6CTimer30m_snPreviousTimeInMillisecondsE], eax
mov dword ptr ds:[_ZN6CTimer40m_snPreviousTimeInMillisecondsNonClippedE], eax
mov dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE], eax
mov dword ptr ds:[_ZN6CTimer14m_FrameCounterE], eax
mov dword ptr ds:[_renderTimerPauseCount], eax
mov byte ptr ds:[_enableTimedebug], al
mov dword ptr ds:[_ZN6CTimer8game_FPSE], eax
sub esp, 8
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
mov dword ptr ds:[CTimer__m_snTimeInMillisecondsNonClipped], 1
mov dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE], 1
mov dword ptr ds:[_ZN6CTimer13ms_fTimeScaleE], 03F800000h
mov dword ptr ds:[_ZN6CTimer12ms_fTimeStepE], 03F800000h
mov dword ptr ds:[_ZN6CTimer15ms_fOldTimeStepE], 03F800000h
mov dword ptr ds:[_ZN6CTimer19ms_fSlowMotionScaleE], 0BF800000h
call dword ptr ds:[__imp__QueryPerformanceFrequency@4]
test eax, eax
je short loc_56188f
mov eax, 010624DD3h
db 0F7h,064h,024h,00h ; mul dword ptr [esp]
shr edx, 6
mov ecx, offset _Z18GetPerformanceTimev
mov dword ptr ds:[timerDef], edx
jmp short loc_56189e
loc_56188f:
mov ecx, offset _Z18GetMillisecondTimev
mov dword ptr ds:[timerDef], 1
loc_56189e:
mov dword ptr ds:[_timerFunction], ecx
call ecx
mov dword ptr ds:[_renderStartTimeLow], eax
mov dword ptr ds:[_renderStartTimeHigh], edx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
