.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_79d629
public loc_79d6b6
public loc_79d6da
public loc_79d6e8
public loc_79d718
public loc_79d725
public loc_79d726
public loc_79d73c
public loc_79d744
public loc_79d745
.text segment byte public use32 'CODE'
sub_79d629:
push ebp
mov ebp, esp
sub esp, 014h
mov edx, dword ptr [ecx + 098h]
mov eax, dword ptr [edx]
push esi
mov esi, eax
and esi, 0FF000000h
cmp esi, 010000000h
jne near ptr loc_79d745
mov esi, dword ptr [ecx + 030h]
and esi, 0FFFFh
cmp esi, 0104h
jae near ptr loc_79d745
mov esi, dword ptr [edx + 8]
mov esi, dword ptr [esi]
mov edx, dword ptr [edx + 010h]
mov edx, dword ptr [edx]
and eax, 0FFFFFFh
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ecx + 014h]
mov esi, dword ptr [eax + esi*4]
mov eax, dword ptr [eax + edx*4]
push edi
xor edi, edi
cmp dword ptr [esi + 020h], edi
jne near ptr loc_79d744
test byte ptr [eax + 021h], 2
je near ptr loc_79d744
cmp byte ptr [esi + 050h], 3
jne near ptr loc_79d744
mov eax, dword ptr [eax]
cmp eax, dword ptr [ecx + 060h]
jne near ptr loc_79d744
xor eax, eax
cmp dword ptr [ebp - 0Ch], edi
mov dword ptr [ebp - 8], eax
jbe near ptr loc_79d73c
push ebx
loc_79d6b6:
mov edx, dword ptr [ecx + 098h]
mov edx, dword ptr [edx + 8]
shl eax, 2
mov dword ptr [ebp - 010h], eax
mov eax, dword ptr [eax + edx*1]
mov edx, dword ptr [ecx + 014h]
mov eax, dword ptr [edx + eax*4]
or byte ptr [eax + 021h], 2
mov edx, dword ptr [ecx + 094h]
jmp short loc_79d726
loc_79d6da:
mov eax, dword ptr [ecx + 018h]
mov eax, dword ptr [eax + edx*4]
cmp dword ptr [eax + 4], edi
mov dword ptr [ebp - 4], edi
jbe short loc_79d725
loc_79d6e8:
mov ebx, dword ptr [ebp - 4]
mov edi, dword ptr [eax + 8]
mov esi, dword ptr [ecx + 098h]
lea edi, [edi + ebx*4]
mov ebx, dword ptr [esi + 010h]
mov esi, dword ptr [ebp - 010h]
mov dword ptr [ebp - 014h], edi
mov edi, dword ptr [edi]
cmp edi, dword ptr [esi + ebx*1]
jne short loc_79d718
mov edi, dword ptr [ecx + 098h]
mov edi, dword ptr [edi + 8]
mov esi, dword ptr [esi + edi*1]
mov edi, dword ptr [ebp - 014h]
mov dword ptr [edi], esi
loc_79d718:
inc dword ptr [ebp - 4]
mov esi, dword ptr [ebp - 4]
cmp esi, dword ptr [eax + 4]
jb short loc_79d6e8
xor edi, edi
loc_79d725:
inc edx
loc_79d726:
cmp edx, dword ptr [ecx + 0Ch]
jb short loc_79d6da
mov eax, dword ptr [ebp - 8]
inc eax
cmp eax, dword ptr [ebp - 0Ch]
mov dword ptr [ebp - 8], eax
jb near ptr loc_79d6b6
pop ebx
loc_79d73c:
mov eax, dword ptr [ecx + 098h]
mov dword ptr [eax], edi
loc_79d744:
pop edi
loc_79d745:
xor eax, eax
pop esi
leave
ret
.text ends
end
