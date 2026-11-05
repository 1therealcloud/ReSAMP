.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_timeBeginPeriod:byte
extern __imp_timeEndPeriod:byte
extern __imp_timeGetDevCaps:byte
extern __imp_timeGetTime:byte
public _Z7psTimerv
.text segment byte public use32 'CODE'
_Z7psTimerv:
sub esp, 8
push esi
push 8
lea eax, [esp + 8]
push eax
call dword ptr ds:[__imp_timeGetDevCaps]
mov ecx, dword ptr [esp + 4]
push ecx
call dword ptr ds:[__imp_timeBeginPeriod]
call dword ptr ds:[__imp_timeGetTime]
mov edx, dword ptr [esp + 4]
push edx
mov esi, eax
call dword ptr ds:[__imp_timeEndPeriod]
mov eax, esi
pop esi
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
