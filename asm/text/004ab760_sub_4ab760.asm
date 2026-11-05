.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4ab760
public loc_4ab772
public loc_4ab79b
public loc_4ab7a9
public loc_4ab7b6
.text segment byte public use32 'CODE'
sub_4ab760:
push ebx
push ebp
mov ebp, ecx
mov eax, dword ptr [ebp + 8]
xor ebx, ebx
test eax, eax
jle short loc_4ab7b6
push esi
push edi
lea edi, [ebp + 0Ch]
loc_4ab772:
mov esi, dword ptr [edi]
test esi, esi
je short loc_4ab7a9
mov ecx, dword ptr [ebp + 4]
mov eax, dword ptr [esi]
push ecx
mov ecx, esi
call dword ptr [eax + 038h]
test al, al
je short loc_4ab79b
mov al, byte ptr [esp + 014h]
test al, al
je short loc_4ab7a9
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 4]
cmp eax, 020h
je short loc_4ab7a9
loc_4ab79b:
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
mov dword ptr [edi], 0
loc_4ab7a9:
mov eax, dword ptr [ebp + 8]
inc ebx
add edi, 4
cmp ebx, eax
jl short loc_4ab772
pop edi
pop esi
loc_4ab7b6:
pop ebp
pop ebx
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
