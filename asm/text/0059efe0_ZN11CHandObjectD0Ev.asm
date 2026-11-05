.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CHandObjectD2Ev:near
extern _ZN7CObjectdlEPv:near
public _ZN11CHandObjectD0Ev
public loc_59eff8
.text segment byte public use32 'CODE'
_ZN11CHandObjectD0Ev:
push esi
mov esi, ecx
call near ptr _ZN11CHandObjectD2Ev
test byte ptr [esp + 8], 1
je short loc_59eff8
push esi
call near ptr _ZN7CObjectdlEPv
add esp, 4
loc_59eff8:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
