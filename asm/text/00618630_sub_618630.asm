.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern dummy_616CB0:near
public _sub_618630
public loc_618645
public loc_618654
public loc_618663
.text segment byte public use32 'CODE'
_sub_618630:
mov edx, dword ptr [ecx + 0Ch]
push ebx
push esi
xor eax, eax
test edx, edx
push edi
jle short loc_618654
mov esi, dword ptr [ecx + 010h]
mov edi, dword ptr [esp + 010h]
mov ecx, esi
loc_618645:
mov ebx, dword ptr [ecx]
cmp dword ptr [ebx + 8], edi
je short loc_618663
inc eax
add ecx, 4
cmp eax, edx
jl short loc_618645
loc_618654:
xor eax, eax
mov ecx, eax
call near ptr dummy_616CB0
pop edi
pop esi
pop ebx
ret 4
loc_618663:
mov eax, dword ptr [esi + eax*4]
mov ecx, eax
call near ptr dummy_616CB0
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
