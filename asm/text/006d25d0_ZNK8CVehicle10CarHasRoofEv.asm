.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK8CVehicle10CarHasRoofEv
public loc_6d25f8
.text segment byte public use32 'CODE'
_ZNK8CVehicle10CarHasRoofEv:
mov eax, dword ptr [ecx + 0384h]
mov edx, dword ptr [eax + 0CCh]
test dh, 8
je short loc_6d25f8
mov al, byte ptr [ecx + 0438h]
test al, al
je short loc_6d25f8
mov al, byte ptr [ecx + 0439h]
test al, al
je short loc_6d25f8
xor al, al
ret
loc_6d25f8:
mov al, 1
ret
db 090h,090h,090h,090h,090h
.text ends
end
