.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad6GetPadEi:near
public _ZN10CPlayerPed16GetPadFromPlayerEv
public loc_609574
public loc_609583
.text segment byte public use32 'CODE'
_ZN10CPlayerPed16GetPadFromPlayerEv:
mov eax, dword ptr [ecx + 0598h]
test eax, eax
jne short loc_609574
push eax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
ret
loc_609574:
cmp eax, 1
jne short loc_609583
push eax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
ret
loc_609583:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
