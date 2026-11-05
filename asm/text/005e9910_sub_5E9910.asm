.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5E9910
public loc_5e9918
.text segment byte public use32 'CODE'
_sub_5E9910:
mov eax, dword ptr [ecx + 4]
test eax, eax
jne short loc_5e9918
ret
loc_5e9918:
mov ecx, dword ptr [ecx + 0Ch]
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
