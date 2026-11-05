.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_803790
public loc_8037ca
public loc_8037f3
public loc_8037f7
public loc_803828
.text segment byte public use32 'CODE'
sub_803790:
push ecx
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
push ebx
push esi
push edi
mov edi, dword ptr [eax + 018h]
test edi, edi
je short loc_8037ca
mov esi, dword ptr [edx + 018h]
test esi, esi
je short loc_8037ca
mov ecx, dword ptr [edx + 0Ch]
cmp ecx, 8
jg short loc_8037ca
mov ebx, 1
shl ebx, cl
shl ebx, 2
mov ecx, ebx
shr ecx, 2
rep movsd
mov ecx, ebx
and ecx, 3
rep movsb
loc_8037ca:
mov ecx, dword ptr [eax + 0Ch]
mov esi, dword ptr [eax + 8]
add ecx, 7
mov ebx, dword ptr [edx + 014h]
sar ecx, 3
imul ecx, dword ptr [eax + 4]
mov edx, dword ptr [eax + 014h]
mov dword ptr [esp + 0Ch], ecx
test esi, esi
mov dword ptr [esp + 014h], 0
jle short loc_803828
push ebp
jmp short loc_8037f7
loc_8037f3:
mov ecx, dword ptr [esp + 010h]
loc_8037f7:
mov ebp, ecx
mov esi, ebx
mov edi, edx
shr ecx, 2
rep movsd
mov ecx, ebp
and ecx, 3
rep movsb
mov ecx, dword ptr [eax + 010h]
mov esi, dword ptr [eax + 8]
add edx, ecx
mov ecx, dword ptr [esp + 01Ch]
mov ebp, dword ptr [ecx + 010h]
mov ecx, dword ptr [esp + 018h]
add ebx, ebp
inc ecx
cmp ecx, esi
mov dword ptr [esp + 018h], ecx
jl short loc_8037f3
pop ebp
loc_803828:
pop edi
pop esi
mov eax, 1
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
