.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5eb4c0:near
public sub_5eb690
public loc_5eb6a3
public loc_5eb6ab
public loc_5eb6b5
public loc_5eb6d3
public loc_5eb6db
public loc_5eb6e4
.text segment byte public use32 'CODE'
sub_5eb690:
mov eax, dword ptr [esp + 010h]
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [eax + 4]
test edi, edi
jne short loc_5eb6a3
xor esi, esi
jmp short loc_5eb6ab
loc_5eb6a3:
mov esi, dword ptr [eax + 8]
sub esi, edi
sar esi, 2
loc_5eb6ab:
xor ebx, ebx
test esi, esi
jle short loc_5eb6db
mov ebp, dword ptr [esp + 018h]
loc_5eb6b5:
mov ecx, dword ptr [edi]
cmp dword ptr [ecx + 4], ebp
jne short loc_5eb6d3
mov eax, dword ptr [esp + 01Ch]
cmp dword ptr [ecx + 8], eax
jne short loc_5eb6d3
mov edx, dword ptr [esp + 014h]
push edx
call near ptr sub_5eb4c0
test al, al
jne short loc_5eb6e4
loc_5eb6d3:
inc ebx
add edi, 4
cmp ebx, esi
jl short loc_5eb6b5
loc_5eb6db:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret 010h
loc_5eb6e4:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret 010h
db 090h,090h,090h
.text ends
end
