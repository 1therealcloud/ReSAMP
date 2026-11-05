.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5EA0C0
public loc_5ea0ca
.text segment byte public use32 'CODE'
_sub_5EA0C0:
mov edx, dword ptr [ecx + 020h]
test edx, edx
jne short loc_5ea0ca
xor eax, eax
ret
loc_5ea0ca:
mov eax, dword ptr [ecx + 024h]
sub eax, edx
sar eax, 2
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
