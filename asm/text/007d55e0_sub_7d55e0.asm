.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d55e0
public loc_7d55f0
.text segment byte public use32 'CODE'
sub_7d55e0:
mov ecx, dword ptr [esp + 4]
xor eax, eax
test ecx, ecx
je short loc_7d55f0
mov al, byte ptr [ecx + 01D8h]
loc_7d55f0:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
