.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5EA0E0
public loc_5ea0eb
public loc_5ea0f3
public loc_5ea101
.text segment byte public use32 'CODE'
_sub_5EA0E0:
mov eax, dword ptr [ecx + 020h]
test eax, eax
jne short loc_5ea0eb
xor edx, edx
jmp short loc_5ea0f3
loc_5ea0eb:
mov edx, dword ptr [ecx + 024h]
sub edx, eax
sar edx, 2
loc_5ea0f3:
push esi
mov esi, dword ptr [ecx + 010h]
test esi, esi
jne short loc_5ea101
xor eax, eax
mov eax, edx
pop esi
ret
loc_5ea101:
mov eax, dword ptr [ecx + 014h]
sub eax, esi
sar eax, 2
add eax, edx
pop esi
ret
db 090h,090h,090h
.text ends
end
