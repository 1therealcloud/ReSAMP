.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4ab7c0
public loc_4ab7e5
public loc_4ab806
public loc_4ab80a
public loc_4ab821
public loc_4ab83b
.text segment byte public use32 'CODE'
sub_4ab7c0:
sub esp, 0Ch
push ebp
mov ebp, ecx
mov ecx, dword ptr [ebp + 8]
xor eax, eax
cmp ecx, eax
mov dword ptr [esp + 8], eax
mov dword ptr [esp + 4], 0FFFFFFFFh
mov dword ptr [esp + 0Ch], eax
jle short loc_4ab83b
push ebx
push esi
push edi
lea ebx, [ebp + 0Ch]
loc_4ab7e5:
mov esi, dword ptr [ebx]
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 8]
mov edx, dword ptr [esi]
mov ecx, esi
mov edi, eax
call dword ptr [edx + 4]
cmp eax, 020h
mov eax, dword ptr [esp + 010h]
jne short loc_4ab806
cmp edi, eax
jle short loc_4ab821
jmp short loc_4ab80a
loc_4ab806:
cmp edi, eax
jl short loc_4ab821
loc_4ab80a:
mov ecx, dword ptr [ebx]
mov edx, dword ptr [ebp + 4]
mov eax, dword ptr [ecx]
push edx
call dword ptr [eax + 014h]
test al, al
je short loc_4ab821
mov dword ptr [esp + 010h], edi
mov dword ptr [esp + 014h], esi
loc_4ab821:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [ebp + 8]
inc eax
add ebx, 4
cmp eax, ecx
mov dword ptr [esp + 018h], eax
jl short loc_4ab7e5
mov eax, dword ptr [esp + 014h]
pop edi
pop esi
pop ebx
loc_4ab83b:
pop ebp
add esp, 0Ch
ret
.text ends
end
