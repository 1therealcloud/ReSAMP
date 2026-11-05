.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22GetCurrentTimeInCyclesEv:near
public _ZN12CLoadMonitor8EndTimerE9ELoadType
.text segment byte public use32 'CODE'
_ZN12CLoadMonitor8EndTimerE9ELoadType:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, ecx
call near ptr _ZN6CTimer22GetCurrentTimeInCyclesEv
mov edx, dword ptr [esi + edi*4 + 02Ch]
mov ecx, dword ptr [esi + edi*4 + 03Ch]
sub eax, edx
add ecx, eax
mov dword ptr [esi + edi*4 + 03Ch], ecx
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
