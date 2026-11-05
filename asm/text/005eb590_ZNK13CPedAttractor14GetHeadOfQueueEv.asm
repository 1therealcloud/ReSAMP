.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK13CPedAttractor14GetHeadOfQueueEv
public loc_5eb5a3
public loc_5eb5a6
.text segment byte public use32 'CODE'
_ZNK13CPedAttractor14GetHeadOfQueueEv:
mov edx, dword ptr [ecx + 020h]
test edx, edx
je short loc_5eb5a3
mov eax, dword ptr [ecx + 024h]
sub eax, edx
sar eax, 2
test eax, eax
jne short loc_5eb5a6
loc_5eb5a3:
xor eax, eax
ret
loc_5eb5a6:
mov eax, dword ptr [ecx + 020h]
mov eax, dword ptr [eax]
ret
db 090h,090h,090h,090h
.text ends
end
