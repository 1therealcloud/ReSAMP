.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV14FxInterpInfo_c:byte
extern _ZdlPv:near
public _ZN14FxInterpInfo_cD0Ev
public loc_4a8d29
.text segment byte public use32 'CODE'
_ZN14FxInterpInfo_cD0Ev:
test byte ptr [esp + 4], 1
push esi
mov esi, ecx
mov dword ptr [esi], offset _ZTV14FxInterpInfo_c
je short loc_4a8d29
push esi
call near ptr _ZdlPv
add esp, 4
loc_4a8d29:
mov eax, esi
pop esi
ret 4
db 090h
.text ends
end
