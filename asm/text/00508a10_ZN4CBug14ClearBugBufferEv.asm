.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
public _ZN4CBug14ClearBugBufferEv
public loc_508a2f
.text segment byte public use32 'CODE'
_ZN4CBug14ClearBugBufferEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi]
test eax, eax
je short loc_508a2f
push eax
call near ptr _ZdlPv
add esp, 4
mov dword ptr [esi], 0
mov dword ptr [esi + 4], 0
loc_508a2f:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
