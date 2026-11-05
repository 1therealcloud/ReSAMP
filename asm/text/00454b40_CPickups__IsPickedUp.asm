.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CPickups17aPickUpsCollectedE:byte
public CPickups__IsPickedUp
public loc_454b46
public loc_454b58
.text segment byte public use32 'CODE'
CPickups__IsPickedUp:
mov ecx, dword ptr [esp + 4]
xor eax, eax
loc_454b46:
cmp dword ptr [eax*4 + _ZN8CPickups17aPickUpsCollectedE], ecx
je short loc_454b58
inc eax
cmp eax, 014h
jb short loc_454b46
xor al, al
ret
loc_454b58:
mov dword ptr [eax*4 + _ZN8CPickups17aPickUpsCollectedE], 0
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
