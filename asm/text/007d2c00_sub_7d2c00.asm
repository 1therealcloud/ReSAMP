.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d2c00
public loc_7d2c14
.text segment byte public use32 'CODE'
sub_7d2c00:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 014Ch]
test eax, eax
je short loc_7d2c14
mov dword ptr [esp + 4], ecx
jmp eax
loc_7d2c14:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
