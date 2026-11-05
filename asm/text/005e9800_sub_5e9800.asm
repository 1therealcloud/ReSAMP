.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5e9800
public loc_5e9808
.text segment byte public use32 'CODE'
sub_5e9800:
mov eax, dword ptr [ecx + 4]
test eax, eax
jne short loc_5e9808
ret
loc_5e9808:
mov ecx, dword ptr [ecx + 8]
sub ecx, eax
mov eax, 066666667h
imul ecx
sar edx, 3
mov eax, edx
shr eax, 01Fh
add edx, eax
mov eax, edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
