.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7ae601
public loc_7ae635
public loc_7ae666
public loc_7ae690
public loc_7ae6ab
public loc_7ae6b0
.text segment byte public use32 'CODE'
sub_7ae601:
push ebp
mov ebp, esp
sub esp, 018h
push ebx
mov ebx, dword ptr [ecx + 098h]
mov eax, dword ptr [ebx]
and eax, 0FFFFFFh
push esi
push edi
mov dword ptr [ebp - 018h], ecx
mov dword ptr [ebp - 0Ch], 0
jbe short loc_7ae690
mov edx, dword ptr [ebx + 8]
mov edi, dword ptr [ecx + 014h]
lea ecx, [edx + eax*4]
mov dword ptr [ebp - 8], ecx
lea ecx, [edx + eax*8]
mov dword ptr [ebp - 4], ecx
loc_7ae635:
mov esi, dword ptr [edx]
mov ecx, dword ptr [edi + esi*4]
mov dword ptr [ebp - 014h], ecx
mov ecx, dword ptr [ebp - 4]
mov ecx, dword ptr [ecx]
mov ecx, dword ptr [edi + ecx*4]
mov dword ptr [ebp - 010h], ecx
mov ecx, dword ptr [ebp - 8]
cmp esi, dword ptr [ecx]
jne short loc_7ae6b0
mov ecx, dword ptr [ebp - 010h]
mov ecx, dword ptr [ecx + 024h]
cmp ecx, esi
je short loc_7ae666
cmp ecx, -1
je short loc_7ae6b0
mov esi, dword ptr [ebp - 014h]
cmp ecx, dword ptr [esi + 024h]
jne short loc_7ae6b0
loc_7ae666:
mov ecx, dword ptr [ebp - 010h]
mov ecx, dword ptr [ecx + 020h]
mov esi, dword ptr [ebp - 014h]
xor ecx, 080000h
cmp ecx, dword ptr [esi + 020h]
jne short loc_7ae6b0
inc dword ptr [ebp - 0Ch]
add dword ptr [ebp - 4], 4
add dword ptr [ebp - 8], 4
add edx, 4
cmp dword ptr [ebp - 0Ch], eax
jb short loc_7ae635
mov ecx, dword ptr [ebp - 018h]
loc_7ae690:
mov edx, eax
and edx, 0FFFFFFh
or edx, 0F0000000h
mov dword ptr [ebx], edx
mov ecx, dword ptr [ecx + 098h]
mov dword ptr [ecx + 4], eax
xor eax, eax
loc_7ae6ab:
pop edi
pop esi
pop ebx
leave
ret
loc_7ae6b0:
xor eax, eax
inc eax
jmp short loc_7ae6ab
.text ends
end
