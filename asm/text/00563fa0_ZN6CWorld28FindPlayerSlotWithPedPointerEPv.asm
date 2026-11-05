.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld11ms_aSectorsE:byte
extern _ZN6CWorld7PlayersE:byte
public _ZN6CWorld28FindPlayerSlotWithPedPointerEPv
public loc_563fb0
public loc_563fc6
.text segment byte public use32 'CODE'
_ZN6CWorld28FindPlayerSlotWithPedPointerEPv:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov ecx, offset _ZN6CWorld7PlayersE
jmp short loc_563fb0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_563fb0:
cmp dword ptr [ecx], edx
je short loc_563fc6
add ecx, 0190h
inc eax
cmp ecx, offset _ZN6CWorld11ms_aSectorsE
jl short loc_563fb0
or eax, 0FFFFFFFFh
loc_563fc6:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
