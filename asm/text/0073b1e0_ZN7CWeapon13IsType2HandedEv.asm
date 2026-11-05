.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CWeapon13IsType2HandedEv
public loc_73b208
.text segment byte public use32 'CODE'
_ZN7CWeapon13IsType2HandedEv:
mov eax, dword ptr [ecx]
cmp eax, 01Fh
je short loc_73b208
cmp eax, 01Eh
je short loc_73b208
cmp eax, 01Bh
je short loc_73b208
cmp eax, 019h
je short loc_73b208
cmp eax, 022h
je short loc_73b208
cmp eax, 025h
je short loc_73b208
cmp eax, 021h
je short loc_73b208
xor al, al
ret
loc_73b208:
mov al, 1
ret
db 090h,090h,090h,090h,090h
.text ends
end
