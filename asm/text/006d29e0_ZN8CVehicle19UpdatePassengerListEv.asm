.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN8CVehicle19UpdatePassengerListEv
public loc_6d29f2
public loc_6d2a00
public loc_6d2a07
.text segment byte public use32 'CODE'
_ZN8CVehicle19UpdatePassengerListEv:
mov al, byte ptr [ecx + 0484h]
test al, al
jbe short loc_6d2a00
xor eax, eax
lea edx, [ecx + 0464h]
loc_6d29f2:
cmp dword ptr [edx], 0
jne short loc_6d2a07
inc eax
add edx, 4
cmp eax, 8
jl short loc_6d29f2
loc_6d2a00:
mov byte ptr [ecx + 0484h], 0
loc_6d2a07:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
