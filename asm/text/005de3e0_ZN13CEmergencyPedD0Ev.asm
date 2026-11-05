.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CEmergencyPedD2Ev:near
extern _ZN4CPeddlEPv:near
public _ZN13CEmergencyPedD0Ev
public loc_5de3f8
.text segment byte public use32 'CODE'
_ZN13CEmergencyPedD0Ev:
push esi
mov esi, ecx
call near ptr _ZN13CEmergencyPedD2Ev
test byte ptr [esp + 8], 1
je short loc_5de3f8
push esi
call near ptr _ZN4CPeddlEPv
add esp, 4
loc_5de3f8:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
