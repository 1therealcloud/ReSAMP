.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7ae51f
public loc_7ae54e
public loc_7ae5a8
public loc_7ae5f2
public loc_7ae5f4
public loc_7ae5fc
.text segment byte public use32 'CODE'
sub_7ae51f:
sub esp, 0Ch
mov edx, dword ptr [ecx + 098h]
mov eax, dword ptr [edx]
and eax, 0FFFFFFh
push ebx
push ebp
push esi
push edi
mov dword ptr [esp + 018h], 0
jbe short loc_7ae5a8
mov esi, dword ptr [edx + 8]
mov ebx, dword ptr [ecx + 014h]
mov dword ptr [esp + 010h], esi
lea esi, [esi + eax*4]
mov dword ptr [esp + 014h], esi
loc_7ae54e:
mov esi, dword ptr [esp + 010h]
mov esi, dword ptr [esi]
mov edi, dword ptr [esp + 014h]
mov esi, dword ptr [ebx + esi*4]
mov edi, dword ptr [edi]
mov edi, dword ptr [ebx + edi*4]
mov ebp, dword ptr [esi]
cmp ebp, dword ptr [edi]
jne near ptr loc_7ae5fc
mov ebp, dword ptr [esi + 4]
cmp ebp, dword ptr [edi + 4]
jne near ptr loc_7ae5fc
mov ebp, dword ptr [esi + 8]
cmp ebp, dword ptr [edi + 8]
jne short loc_7ae5fc
mov ebp, dword ptr [esi + 0Ch]
cmp ebp, dword ptr [edi + 0Ch]
jne short loc_7ae5fc
mov edi, dword ptr [edi + 020h]
xor edi, dword ptr [esi + 020h]
cmp edi, 080000h
jne short loc_7ae5fc
inc dword ptr [esp + 018h]
add dword ptr [esp + 010h], 4
add dword ptr [esp + 014h], 4
cmp dword ptr [esp + 018h], eax
jb short loc_7ae54e
loc_7ae5a8:
mov esi, eax
and esi, 0FFFFFFh
or esi, 0F0000000h
test eax, eax
mov dword ptr [edx], esi
mov edx, dword ptr [ecx + 098h]
mov dword ptr [edx + 4], eax
je short loc_7ae5f2
mov edx, dword ptr [ecx + 098h]
mov edi, dword ptr [edx + 8]
mov edx, dword ptr [edi]
mov ecx, dword ptr [ecx + 014h]
mov ecx, dword ptr [ecx + edx*4]
test byte ptr [ecx + 022h], 8
je short loc_7ae5f2
mov ecx, eax
shl ecx, 2
lea esi, [ecx + edi*1]
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
loc_7ae5f2:
xor eax, eax
loc_7ae5f4:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
loc_7ae5fc:
xor eax, eax
inc eax
jmp short loc_7ae5f4
.text ends
end
