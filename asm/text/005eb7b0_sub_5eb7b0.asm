.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5eb4c0:near
public sub_5eb7b0
public loc_5eb7c3
public loc_5eb7cb
public loc_5eb7d1
public loc_5eb7f5
public loc_5eb7fd
public loc_5eb806
.text segment byte public use32 'CODE'
sub_5eb7b0:
mov eax, dword ptr [esp + 010h]
push ebx
mov ebx, dword ptr [eax + 4]
test ebx, ebx
push ebp
push esi
push edi
jne short loc_5eb7c3
xor edi, edi
jmp short loc_5eb7cb
loc_5eb7c3:
mov edi, dword ptr [eax + 8]
sub edi, ebx
sar edi, 2
loc_5eb7cb:
xor ebp, ebp
test edi, edi
jle short loc_5eb7fd
loc_5eb7d1:
mov esi, dword ptr [ebx]
mov eax, dword ptr [esp + 018h]
cmp dword ptr [esi + 4], eax
jne short loc_5eb7f5
mov ecx, dword ptr [esp + 01Ch]
cmp dword ptr [esi + 8], ecx
jne short loc_5eb7f5
mov edx, dword ptr [esp + 014h]
push edx
mov ecx, esi
call near ptr sub_5eb4c0
test al, al
jne short loc_5eb806
loc_5eb7f5:
inc ebp
add ebx, 4
cmp ebp, edi
jl short loc_5eb7d1
loc_5eb7fd:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret 010h
loc_5eb806:
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
ret 010h
db 090h
.text ends
end
