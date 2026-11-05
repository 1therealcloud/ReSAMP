.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7a45c9
public loc_7a45ec
public loc_7a4646
public loc_7a465f
public loc_7a4682
public loc_7a46ec
public loc_7a4701
public loc_7a4713
public loc_7a4724
public loc_7a472b
public loc_7a4737
public loc_7a4740
public loc_7a474a
public loc_7a4765
public loc_7a4773
public loc_7a477a
public loc_7a4785
public loc_7a4790
public loc_7a47bc
public loc_7a47c3
public loc_7a47c6
public loc_7a47d7
.text segment byte public use32 'CODE'
sub_7a45c9:
push ebp
mov ebp, esp
sub esp, 020h
mov eax, dword ptr [ebp + 010h]
push ebx
mov ebx, ecx
mov ecx, dword ptr [ebp + 0Ch]
dec eax
cmp ecx, eax
mov dword ptr [ebp - 4], ebx
mov dword ptr [ebp + 0Ch], ecx
mov dword ptr [ebp - 020h], eax
jae near ptr loc_7a47d7
push esi
push edi
loc_7a45ec:
mov ecx, dword ptr [ebp + 0Ch]
mov edx, dword ptr [ebp + 8]
and dword ptr [ebp - 018h], 0
shl ecx, 2
lea eax, [ecx + edx*1]
mov esi, dword ptr [eax]
test esi, esi
lea ecx, [ecx + edx*1 + 4]
mov edi, dword ptr [ecx]
je near ptr loc_7a47c6
test edi, edi
je near ptr loc_7a47c6
and dword ptr [esi + 024h], 0
and dword ptr [edi + 024h], 0
mov edx, dword ptr [esi]
and dword ptr [ebp - 01Ch], 0
and edx, 0FFFFFFh
cmp edx, 1
jne short loc_7a4646
mov ebx, dword ptr [edi]
and ebx, 0FFFFFFh
cmp ebx, 4
mov ebx, dword ptr [ebp - 4]
jae short loc_7a4646
mov esi, dword ptr [ecx]
mov edi, dword ptr [eax]
mov dword ptr [ebp - 01Ch], edx
jmp short loc_7a465f
loc_7a4646:
cmp edx, 4
je near ptr loc_7a47c6
mov eax, dword ptr [edi]
and eax, 0FFFFFFh
cmp eax, 1
jne near ptr loc_7a47c6
loc_7a465f:
mov eax, dword ptr [ebx + 030h]
and eax, 0FFFFh
cmp eax, 0104h
je short loc_7a4682
mov eax, dword ptr [ebx]
push edi
push esi
mov ecx, ebx
call dword ptr [eax + 084h]
test eax, eax
jne near ptr loc_7a47c6
loc_7a4682:
mov eax, dword ptr [esi]
and eax, 0FF000000h
cmp eax, 0E1000000h
je near ptr loc_7a47c6
cmp eax, 0E0000000h
je near ptr loc_7a47c6
cmp eax, 044000000h
je near ptr loc_7a47c6
cmp eax, 048000000h
je near ptr loc_7a47c6
cmp eax, 040000000h
je near ptr loc_7a47c6
cmp eax, 04C000000h
je near ptr loc_7a47c6
test eax, eax
je near ptr loc_7a47c6
and dword ptr [ebp - 0Ch], 0
cmp dword ptr [esi + 0Ch], 0
jbe short loc_7a4740
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [ebx + 014h]
mov dword ptr [ebp - 8], ecx
mov ecx, dword ptr [esi + 0Ch]
mov dword ptr [ebp - 014h], ecx
loc_7a46ec:
mov ecx, dword ptr [ebp - 8]
mov edx, dword ptr [ecx]
mov ecx, dword ptr [eax + edx*4]
cmp dword ptr [ecx + 0Ch], 3
jne short loc_7a4701
mov dword ptr [ebp - 018h], 1
loc_7a4701:
cmp dword ptr [edi + 4], 0
jbe short loc_7a4737
mov ecx, dword ptr [edi + 8]
mov dword ptr [ebp + 010h], ecx
mov ecx, dword ptr [edi + 4]
mov dword ptr [ebp - 010h], ecx
loc_7a4713:
mov ecx, dword ptr [ebp + 010h]
mov ecx, dword ptr [ecx]
mov ebx, dword ptr [eax + ecx*4]
cmp dword ptr [ebx + 024h], edx
je short loc_7a4724
cmp ecx, edx
jne short loc_7a472b
loc_7a4724:
mov dword ptr [ebp - 0Ch], 1
loc_7a472b:
add dword ptr [ebp + 010h], 4
dec dword ptr [ebp - 010h]
jne short loc_7a4713
mov ebx, dword ptr [ebp - 4]
loc_7a4737:
add dword ptr [ebp - 8], 4
dec dword ptr [ebp - 014h]
jne short loc_7a46ec
loc_7a4740:
and dword ptr [ebp + 010h], 0
cmp dword ptr [edi + 0Ch], 0
jbe short loc_7a4790
loc_7a474a:
cmp dword ptr [esi + 4], 0
jbe short loc_7a4785
mov eax, dword ptr [edi + 010h]
mov edx, dword ptr [ebx + 014h]
mov ecx, dword ptr [ebp + 010h]
mov ebx, dword ptr [esi + 4]
mov ecx, dword ptr [eax + ecx*4]
mov eax, dword ptr [esi + 8]
mov dword ptr [ebp - 014h], ebx
loc_7a4765:
mov ebx, dword ptr [eax]
mov ebx, dword ptr [edx + ebx*4]
cmp dword ptr [ebx + 024h], ecx
je short loc_7a4773
cmp dword ptr [eax], ecx
jne short loc_7a477a
loc_7a4773:
mov dword ptr [ebp - 0Ch], 1
loc_7a477a:
add eax, 4
dec dword ptr [ebp - 014h]
jne short loc_7a4765
mov ebx, dword ptr [ebp - 4]
loc_7a4785:
inc dword ptr [ebp + 010h]
mov eax, dword ptr [ebp + 010h]
cmp eax, dword ptr [edi + 0Ch]
jb short loc_7a474a
loc_7a4790:
cmp dword ptr [ebp - 0Ch], 0
jne short loc_7a47c6
cmp dword ptr [ebp - 018h], 0
jne short loc_7a47c6
mov eax, dword ptr [edi + 010h]
mov eax, dword ptr [eax]
mov ecx, dword ptr [ebx + 014h]
mov eax, dword ptr [ecx + eax*4]
cmp dword ptr [eax + 0Ch], 3
jne short loc_7a47c6
cmp dword ptr [ebp - 01Ch], 0
je short loc_7a47bc
mov dword ptr [esi + 024h], 1
jmp short loc_7a47c3
loc_7a47bc:
mov dword ptr [edi + 024h], 1
loc_7a47c3:
inc dword ptr [ebp + 0Ch]
loc_7a47c6:
inc dword ptr [ebp + 0Ch]
mov eax, dword ptr [ebp + 0Ch]
cmp eax, dword ptr [ebp - 020h]
jb near ptr loc_7a45ec
pop edi
pop esi
loc_7a47d7:
xor eax, eax
pop ebx
leave
ret 0Ch
.text ends
end
