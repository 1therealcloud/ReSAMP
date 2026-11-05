.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _enableTimedebug:byte
extern _renderTimerPauseCount:byte
extern _renderTimerPauseTimeHigh:byte
extern _renderTimerPauseTimeLow:byte
extern _timerFunction:byte
public _ZN6CTimer7SuspendEv
public loc_5619fa
.text segment byte public use32 'CODE'
_ZN6CTimer7SuspendEv:
mov al, byte ptr ds:[_enableTimedebug]
test al, al
je short loc_5619fa
mov eax, dword ptr ds:[_renderTimerPauseCount]
inc eax
cmp eax, 1
mov dword ptr ds:[_renderTimerPauseCount], eax
ja short loc_5619fa
call dword ptr ds:[_timerFunction]
mov dword ptr ds:[_renderTimerPauseTimeLow], eax
mov dword ptr ds:[_renderTimerPauseTimeHigh], edx
loc_5619fa:
ret
db 090h,090h,090h,090h,090h
.text ends
end
