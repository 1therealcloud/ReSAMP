.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CEventAreaCodesC2EP4CPed:near
extern _ZTV21CEventLeaderEntryExit:byte
public _ZN21CEventLeaderEntryExitC2Ev
.text segment byte public use32 'CODE'
_ZN21CEventLeaderEntryExitC2Ev:
mov eax, dword ptr [esp + 4]
push esi
push eax
mov esi, ecx
call near ptr _ZN15CEventAreaCodesC2EP4CPed
mov dword ptr [esi], offset _ZTV21CEventLeaderEntryExit
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
