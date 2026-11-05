.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5eb740
public loc_5eb74f
public loc_5eb757
public loc_5eb768
public loc_5eb774
public loc_5eb77c
public loc_5eb784
.text segment byte public use32 'CODE'
sub_5eb740:
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [eax + 4]
test edx, edx
jne short loc_5eb74f
xor ecx, ecx
jmp short loc_5eb757
loc_5eb74f:
mov ecx, dword ptr [eax + 8]
sub ecx, edx
sar ecx, 2
loc_5eb757:
push ebx
push esi
xor esi, esi
test ecx, ecx
push edi
jle short loc_5eb77c
mov ebx, dword ptr [esp + 014h]
mov edi, dword ptr [esp + 010h]
loc_5eb768:
mov eax, dword ptr [edx]
cmp dword ptr [eax + 4], edi
jne short loc_5eb774
cmp dword ptr [eax + 8], ebx
je short loc_5eb784
loc_5eb774:
inc esi
add edx, 4
cmp esi, ecx
jl short loc_5eb768
loc_5eb77c:
pop edi
pop esi
xor eax, eax
pop ebx
ret 0Ch
loc_5eb784:
mov edx, dword ptr [eax + 020h]
test edx, edx
je short loc_5eb77c
mov ecx, dword ptr [eax + 024h]
sub ecx, edx
sar ecx, 2
test ecx, ecx
je short loc_5eb77c
pop edi
pop esi
mov eax, edx
mov eax, dword ptr [eax]
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
