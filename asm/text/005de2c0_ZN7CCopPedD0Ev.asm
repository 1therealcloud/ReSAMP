.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPeddlEPv:near
extern _ZN7CCopPedD2Ev:near
public _ZN7CCopPedD0Ev
public loc_5de2d8
.text segment byte public use32 'CODE'
_ZN7CCopPedD0Ev:
push esi
mov esi, ecx
call near ptr _ZN7CCopPedD2Ev
test byte ptr [esp + 8], 1
je short loc_5de2d8
push esi
call near ptr _ZN4CPeddlEPv
add esp, 4
loc_5de2d8:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
