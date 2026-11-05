.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d4c00
public loc_7d4c14
.text segment byte public use32 'CODE'
sub_7d4c00:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7d4c14
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_7d4c14
mov eax, dword ptr [eax + 4]
ret
loc_7d4c14:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
