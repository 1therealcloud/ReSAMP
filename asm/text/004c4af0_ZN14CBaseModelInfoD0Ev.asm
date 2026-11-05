.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV14CBaseModelInfo:byte
extern _ZdlPv:near
public _ZN14CBaseModelInfoD0Ev
public loc_4c4b09
.text segment byte public use32 'CODE'
_ZN14CBaseModelInfoD0Ev:
test byte ptr [esp + 4], 1
push esi
mov esi, ecx
mov dword ptr [esi], offset _ZTV14CBaseModelInfo
je short loc_4c4b09
push esi
call near ptr _ZdlPv
add esp, 4
loc_4c4b09:
mov eax, esi
pop esi
ret 4
db 090h
.text ends
end
