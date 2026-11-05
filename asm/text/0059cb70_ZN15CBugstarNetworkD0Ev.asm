.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV15CBugstarNetwork:byte
extern _ZdlPv:near
public _ZN15CBugstarNetworkD0Ev
public loc_59cb89
.text segment byte public use32 'CODE'
_ZN15CBugstarNetworkD0Ev:
test byte ptr [esp + 4], 1
push esi
mov esi, ecx
mov dword ptr [esi], offset _ZTV15CBugstarNetwork
je short loc_59cb89
push esi
call near ptr _ZdlPv
add esp, 4
loc_59cb89:
mov eax, esi
pop esi
ret 4
db 090h
.text ends
end
