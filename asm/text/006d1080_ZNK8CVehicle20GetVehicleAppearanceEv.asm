.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK8CVehicle20GetVehicleAppearanceEv
public loc_6d10ab
public loc_6d10b1
public loc_6d10b7
public loc_6d10c5
public loc_6d10c8
public loc_6d10ce
.text segment byte public use32 'CODE'
_ZNK8CVehicle20GetVehicleAppearanceEv:
mov eax, dword ptr [ecx + 0384h]
mov eax, dword ptr [eax + 0CCh]
and eax, 0F000000h
cmp eax, 02000000h
ja short loc_6d10b7
je short loc_6d10b1
test eax, eax
je short loc_6d10ab
cmp eax, 01000000h
jne short loc_6d10c5
mov eax, 2
ret
loc_6d10ab:
mov eax, 1
ret
loc_6d10b1:
mov eax, 3
ret
loc_6d10b7:
cmp eax, 04000000h
je short loc_6d10ce
cmp eax, 08000000h
je short loc_6d10c8
loc_6d10c5:
xor eax, eax
ret
loc_6d10c8:
mov eax, 4
ret
loc_6d10ce:
mov eax, 5
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
