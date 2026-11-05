.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV17CBugstarInterface:byte
extern _ZdlPv:near
public _ZN17CBugstarInterfaceD0Ev
public loc_509189
.text segment byte public use32 'CODE'
_ZN17CBugstarInterfaceD0Ev:
test byte ptr [esp + 4], 1
push esi
mov esi, ecx
mov dword ptr [esi], offset _ZTV17CBugstarInterface
je short loc_509189
push esi
call near ptr _ZdlPv
add esp, 4
loc_509189:
mov eax, esi
pop esi
ret 4
db 090h
.text ends
end
