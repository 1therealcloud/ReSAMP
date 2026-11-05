.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK4CPed8IsPlayerEv
public loc_5df902
.text segment byte public use32 'CODE'
_ZNK4CPed8IsPlayerEv:
mov eax, dword ptr [ecx + 0598h]
test eax, eax
je short loc_5df902
cmp eax, 1
je short loc_5df902
xor al, al
ret
loc_5df902:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
