.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d5600
public loc_7d560f
.text segment byte public use32 'CODE'
sub_7d5600:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7d560f
mov eax, dword ptr [eax + 01C8h]
ret
loc_7d560f:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
