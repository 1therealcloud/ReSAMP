.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTaskComplexFollowPatrolRoute__m18
public loc_66baa2
public loc_66bab2
public loc_66bab5
.text segment byte public use32 'CODE'
CTaskComplexFollowPatrolRoute__m18:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 014h]
test edi, edi
mov esi, ecx
jne short loc_66baa2
mov eax, dword ptr [esi + 01Ch]
mov dword ptr [eax], edi
loc_66baa2:
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_66bab2
add eax, 030h
jmp short loc_66bab5
loc_66bab2:
lea eax, [edx + 4]
loc_66bab5:
mov ebx, dword ptr [eax]
lea ecx, [esi + 024h]
mov dword ptr [ecx], ebx
mov ebx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], ebx
mov eax, dword ptr [eax + 8]
mov ebx, dword ptr [esp + 018h]
push ebx
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
push edx
call dword ptr [eax + 018h]
movzx ecx, al
mov eax, dword ptr [esi + 020h]
shl ecx, 1
xor ecx, eax
mov edi, eax
and ecx, 2
xor edi, ecx
mov dword ptr [esi + 020h], edi
mov eax, edi
pop edi
shr eax, 1
pop esi
and eax, 1
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
