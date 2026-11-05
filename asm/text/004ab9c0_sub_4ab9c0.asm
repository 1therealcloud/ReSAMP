.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CEventGroup3AddER6CEventb:near
public sub_4ab9c0
public loc_4ab9e3
public loc_4aba04
public loc_4aba11
.text segment byte public use32 'CODE'
sub_4ab9c0:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 047Ch]
push ebx
mov ebx, ecx
mov ecx, dword ptr [ebx + 8]
push ebp
xor ebp, ebp
test ecx, ecx
jle short loc_4aba11
push esi
add eax, 068h
push edi
mov dword ptr [esp + 014h], eax
lea edi, [ebx + 0Ch]
loc_4ab9e3:
mov ecx, dword ptr [edi]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
mov ecx, dword ptr [esp + 014h]
mov esi, eax
push 0
push esi
call near ptr _ZN11CEventGroup3AddER6CEventb
test esi, esi
je short loc_4aba04
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
loc_4aba04:
mov eax, dword ptr [ebx + 8]
inc ebp
add edi, 4
cmp ebp, eax
jl short loc_4ab9e3
pop edi
pop esi
loc_4aba11:
pop ebp
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
