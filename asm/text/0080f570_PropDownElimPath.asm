.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __PropDownElimPath
public loc_80f5a3
public loc_80f5b5
public loc_80f5e4
public loc_80f5fe
public loc_80f623
public loc_80f634
public loc_80f639
public loc_80f63e
public loc_80f644
public loc_80f660
public loc_80f67b
.text segment byte public use32 'CODE'
__PropDownElimPath:
push ecx
push ebx
mov ebx, dword ptr [esp + 010h]
push ebp
push esi
mov eax, dword ptr [ebx]
push edi
add eax, 020h
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [ebx + 01Ch]
mov ecx, dword ptr [eax + 8]
mov eax, dword ptr [ecx]
test eax, eax
je near ptr loc_80f67b
mov edi, dword ptr [ecx + 0Ch]
xor ecx, ecx
test eax, eax
jbe near ptr loc_80f67b
mov ebp, dword ptr [esp + 020h]
loc_80f5a3:
cmp dword ptr [edi], ebp
je short loc_80f5b5
add edi, 024h
inc ecx
cmp ecx, eax
jb short loc_80f5a3
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_80f5b5:
mov eax, dword ptr [edi + 8]
dec eax
mov dword ptr [edi + 8], eax
jne near ptr loc_80f67b
mov ecx, dword ptr [ebx + 01Ch]
mov eax, dword ptr [ecx + 8]
mov ecx, dword ptr [eax]
lea edx, [ecx + ecx*8]
mov ecx, dword ptr [eax + 0Ch]
lea ecx, [ecx + edx*4]
lea edx, [ecx - 024h]
cmp edi, edx
je short loc_80f5e4
lea esi, [ecx - 024h]
mov ecx, 9
rep movsd
loc_80f5e4:
mov edx, dword ptr [eax]
dec edx
mov dword ptr [eax], edx
mov ecx, dword ptr [ebx + 4]
xor eax, eax
test ecx, ecx
mov dword ptr [esp + 020h], eax
jbe near ptr loc_80f67b
mov dword ptr [esp + 01Ch], eax
loc_80f5fe:
mov ecx, dword ptr [ebx + 8]
mov edi, dword ptr [ecx + eax*4]
cmp edi, -1
je short loc_80f660
mov edx, dword ptr [ebx]
mov esi, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 01Ch]
mov edx, dword ptr [edx + 030h]
mov ecx, dword ptr [esi]
add edx, eax
xor eax, eax
test ecx, ecx
jbe short loc_80f639
mov esi, dword ptr [esi + 4]
loc_80f623:
cmp dword ptr [esi], ebp
je short loc_80f634
inc eax
add esi, 0Ch
cmp eax, ecx
jb short loc_80f623
mov eax, dword ptr [edx + 8]
jmp short loc_80f644
loc_80f634:
cmp eax, -1
jne short loc_80f63e
loc_80f639:
mov eax, dword ptr [edx + 8]
jmp short loc_80f644
loc_80f63e:
mov ecx, dword ptr [edx + 4]
mov eax, dword ptr [ecx + eax*4]
loc_80f644:
test eax, eax
jne short loc_80f660
mov eax, dword ptr [esp + 018h]
lea edx, [edi + edi*4]
push ebp
mov ecx, dword ptr [eax + 8]
lea edx, [ecx + edx*8]
push edx
push eax
call near ptr __PropDownElimPath
add esp, 0Ch
loc_80f660:
mov eax, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [ebx + 4]
inc eax
add edx, 0Ch
cmp eax, ecx
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 01Ch], edx
jb short loc_80f5fe
loc_80f67b:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
