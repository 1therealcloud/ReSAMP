.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5eb5b0
public loc_5eb5c3
public loc_5eb5c6
public loc_5eb5d6
.text segment byte public use32 'CODE'
sub_5eb5b0:
mov edx, dword ptr [ecx + 020h]
test edx, edx
je short loc_5eb5c3
mov eax, dword ptr [ecx + 024h]
sub eax, edx
sar eax, 2
test eax, eax
jne short loc_5eb5c6
loc_5eb5c3:
xor eax, eax
ret
loc_5eb5c6:
mov edx, dword ptr [ecx + 020h]
test edx, edx
jne short loc_5eb5d6
xor eax, eax
mov ecx, edx
mov eax, dword ptr [ecx + eax*4 - 4]
ret
loc_5eb5d6:
mov eax, dword ptr [ecx + 024h]
mov ecx, dword ptr [ecx + 020h]
sub eax, edx
sar eax, 2
mov eax, dword ptr [ecx + eax*4 - 4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
