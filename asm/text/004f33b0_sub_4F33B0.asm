.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4F33B0
public loc_4f33ba
.text segment byte public use32 'CODE'
_sub_4F33B0:
mov edx, dword ptr [ecx + 4]
test edx, edx
jne short loc_4f33ba
xor eax, eax
ret
loc_4f33ba:
mov eax, dword ptr [ecx + 0Ch]
sub eax, edx
sar eax, 2
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
