.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern _Znwj:near
extern aCanReadFromTex:byte
extern aCannotPerformD:byte
extern aProgramTooBig:byte
extern aTextureLoadsOr:byte
extern sub_784bd1:near
extern sub_7899a1:near
extern sub_79f990:near
extern sub_79fb55:near
public sub_7a0301
public loc_7a0366
public loc_7a03f9
public loc_7a043c
public loc_7a045b
public loc_7a046d
public loc_7a047d
public loc_7a047f
public loc_7a0496
public loc_7a049b
public loc_7a04a3
public loc_7a04aa
public loc_7a04b6
public loc_7a04f2
public loc_7a04f6
public loc_7a04f9
public loc_7a0515
public loc_7a051c
public loc_7a052b
public loc_7a0581
public loc_7a0593
public loc_7a05c8
public loc_7a05d2
public loc_7a0620
public loc_7a0678
public loc_7a068e
public loc_7a06e1
public loc_7a0701
public loc_7a0710
public loc_7a071f
public loc_7a0730
public loc_7a0780
public loc_7a0789
public loc_7a079a
public loc_7a07a0
public loc_7a07ab
public loc_7a07bc
public loc_7a07c1
public loc_7a07ca
public loc_7a07d6
public loc_7a07e7
public loc_7a07ec
public loc_7a07f5
public loc_7a07f7
public loc_7a07fc
public loc_7a0808
public loc_7a0818
public loc_7a0822
.text segment byte public use32 'CODE'
sub_7a0301:
push ebp
mov ebp, esp
sub esp, 074h
and dword ptr [ebp - 8], 0
and dword ptr [ebp - 0Ch], 0
push ebx
push esi
push edi
mov esi, ecx
push 6
pop edx
xor eax, eax
mov ecx, edx
lea edi, [ebp - 05Ch]
rep stosd
mov ecx, edx
lea edi, [ebp - 074h]
rep stosd
mov ecx, edx
lea edi, [ebp - 044h]
rep stosd
or eax, 0FFFFFFFFh
mov ecx, edx
lea edi, [esi + 01C8h]
rep stosd
xor ebx, ebx
mov ecx, edx
lea edi, [esi + 01E0h]
rep stosd
cmp dword ptr [esi + 0Ch], ebx
mov dword ptr [ebp - 014h], 1
mov dword ptr [ebp - 020h], ebx
mov dword ptr [ebp - 4], ebx
jbe near ptr loc_7a0515
mov eax, dword ptr [esi + 018h]
xor edi, edi
mov dword ptr [ebp - 01Ch], eax
inc edi
loc_7a0366:
mov eax, dword ptr [ebp - 01Ch]
mov eax, dword ptr [eax]
mov ecx, dword ptr [eax]
mov edx, ecx
and edx, 0FF000000h
cmp edx, 040000000h
je near ptr loc_7a049b
cmp edx, 044000000h
je near ptr loc_7a049b
cmp edx, 048000000h
je near ptr loc_7a049b
cmp edx, 04C000000h
je near ptr loc_7a049b
cmp edx, 034000000h
je near ptr loc_7a04a3
cmp edx, 0EE000000h
je near ptr loc_7a049b
cmp edx, 0EF000000h
je near ptr loc_7a049b
mov edx, ecx
and edx, 0FFFFFFh
mov dword ptr [ebp - 028h], edx
je near ptr loc_7a04f9
cmp ecx, ebx
je near ptr loc_7a04f9
mov ecx, dword ptr [eax + 4]
cmp ecx, ebx
mov dword ptr [ebp - 010h], ebx
mov dword ptr [ebp - 02Ch], ecx
jbe near ptr loc_7a0496
mov eax, dword ptr [eax + 8]
mov dword ptr [ebp - 018h], eax
loc_7a03f9:
mov eax, dword ptr [ebp - 018h]
mov ecx, dword ptr [eax]
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [esi + 058h]
cmp dword ptr [eax], ecx
jne short loc_7a047f
cmp byte ptr [eax + 050h], 3
movzx ecx, byte ptr [eax + 051h]
jne short loc_7a047f
shl ecx, 2
lea eax, [ebp + ecx*1 - 05Ch]
cmp dword ptr [eax], ebx
je short loc_7a043c
mov ebx, dword ptr [esi + 030h]
and ebx, 0FFFFh
cmp ebx, 0104h
je short loc_7a043c
cmp dword ptr [ebp + ecx*1 - 044h], 0
jne short loc_7a043c
and dword ptr [ebp - 014h], 0
loc_7a043c:
mov ebx, dword ptr [ebp - 010h]
mov dword ptr [eax], edi
lea eax, [ebx + edx*1]
cmp ebx, eax
mov dword ptr [ebp + ecx*1 - 074h], edi
jae short loc_7a047d
sub eax, dword ptr [ebp - 010h]
mov ebx, dword ptr [ebp - 018h]
lea ecx, [ebp + ecx*1 - 044h]
mov edi, dword ptr [ecx]
mov dword ptr [ebp - 024h], eax
loc_7a045b:
mov edx, dword ptr [ebx]
mov eax, dword ptr [esi + 014h]
mov edx, dword ptr [eax + edx*4]
mov edx, dword ptr [edx + 0Ch]
inc edx
cmp edx, edi
jbe short loc_7a046d
mov edi, edx
loc_7a046d:
add ebx, 4
dec dword ptr [ebp - 024h]
jne short loc_7a045b
mov edx, dword ptr [ebp - 028h]
mov dword ptr [ecx], edi
xor edi, edi
inc edi
loc_7a047d:
xor ebx, ebx
loc_7a047f:
add dword ptr [ebp - 010h], edx
mov eax, edx
shl eax, 2
add dword ptr [ebp - 018h], eax
mov eax, dword ptr [ebp - 02Ch]
cmp dword ptr [ebp - 010h], eax
jb near ptr loc_7a03f9
loc_7a0496:
inc dword ptr [ebp - 020h]
jmp short loc_7a04f9
loc_7a049b:
cmp edx, 034000000h
jne short loc_7a04aa
loc_7a04a3:
mov eax, dword ptr [eax + 8]
mov eax, dword ptr [eax]
jmp short loc_7a04b6
loc_7a04aa:
mov eax, dword ptr [eax + 8]
and ecx, 0FFFFFFh
mov eax, dword ptr [eax + ecx*4]
loc_7a04b6:
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [eax]
cmp ecx, dword ptr [esi + 058h]
jne short loc_7a04f6
cmp dword ptr [eax + 020h], ebx
jne short loc_7a04f6
cmp byte ptr [eax + 050h], 3
movzx ecx, byte ptr [eax + 051h]
jne near ptr loc_7a0581
lea eax, [ebp + ecx*4 - 05Ch]
cmp dword ptr [eax], ebx
je short loc_7a04f2
mov ecx, dword ptr [esi + 030h]
and ecx, 0FFFFh
cmp ecx, 0104h
je short loc_7a04f2
mov dword ptr [ebp - 014h], ebx
loc_7a04f2:
mov dword ptr [eax], edi
jmp short loc_7a04f9
loc_7a04f6:
mov dword ptr [ebp - 014h], ebx
loc_7a04f9:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
add dword ptr [ebp - 01Ch], 4
cmp eax, dword ptr [esi + 0Ch]
jb near ptr loc_7a0366
cmp dword ptr [ebp - 020h], 010h
jbe short loc_7a0515
mov dword ptr [ebp - 014h], ebx
loc_7a0515:
xor eax, eax
cmp dword ptr [esi + 8], ebx
jbe short loc_7a052b
loc_7a051c:
mov ecx, dword ptr [esi + 014h]
mov ecx, dword ptr [ecx + eax*4]
inc eax
mov dword ptr [ecx + 028h], ebx
cmp eax, dword ptr [esi + 8]
jb short loc_7a051c
loc_7a052b:
cmp dword ptr [ebp - 014h], ebx
je short loc_7a0593
push 0800h
mov dword ptr [esi + 0140h], ebx
call near ptr _Znwj
mov edi, eax
cmp edi, ebx
pop ecx
mov dword ptr [esi + 0144h], edi
je short loc_7a05c8
xor eax, eax
push eax
push eax
mov ebx, 0200h
mov ecx, ebx
rep stosd
push dword ptr [esi + 0Ch]
lea eax, [esi + 0138h]
push dword ptr [esi + 018h]
mov ecx, esi
push eax
push dword ptr [esi + 0144h]
call near ptr sub_79fb55
test eax, eax
jge near ptr loc_7a0780
jmp near ptr loc_7a07f7
loc_7a0581:
push offset aTextureLoadsOr
push 011A1h
push dword ptr [eax + 044h]
jmp near ptr loc_7a0808
loc_7a0593:
mov edi, 0800h
push edi
call near ptr _Znwj
cmp eax, ebx
pop ecx
mov dword ptr [esi + 0140h], eax
je short loc_7a05c8
push edi
call near ptr _Znwj
cmp eax, ebx
pop ecx
mov dword ptr [esi + 0144h], eax
je short loc_7a05c8
push edi
call near ptr _Znwj
cmp eax, ebx
pop ecx
mov dword ptr [ebp - 8], eax
jne short loc_7a05d2
loc_7a05c8:
mov eax, 08007000Eh
jmp near ptr loc_7a07f7
loc_7a05d2:
push edi
call near ptr _Znwj
mov edi, dword ptr [esi + 0140h]
mov ebx, 0200h
mov dword ptr [ebp - 0Ch], eax
xor eax, eax
pop ecx
mov ecx, ebx
rep stosd
mov edi, dword ptr [esi + 0144h]
mov ecx, ebx
rep stosd
mov edi, dword ptr [ebp - 8]
mov ecx, ebx
rep stosd
mov edi, dword ptr [ebp - 0Ch]
mov ecx, ebx
rep stosd
cmp dword ptr [esi + 0Ch], eax
mov dword ptr [esi + 0134h], eax
mov dword ptr [esi + 0138h], eax
mov dword ptr [ebp - 018h], eax
mov dword ptr [ebp - 4], eax
jbe near ptr loc_7a0710
loc_7a0620:
cmp dword ptr [ebp - 4], ebx
jae near ptr loc_7a07fc
mov ecx, dword ptr [ebp - 4]
mov eax, dword ptr [esi + 018h]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [eax]
mov edx, ecx
and edx, 0FF000000h
cmp edx, 040000000h
je short loc_7a0678
cmp edx, 044000000h
je short loc_7a0678
cmp edx, 048000000h
je short loc_7a0678
cmp edx, 04C000000h
je short loc_7a0678
cmp edx, 034000000h
je short loc_7a0678
cmp edx, 0EF000000h
je short loc_7a0678
cmp edx, 0EE000000h
jne near ptr loc_7a0701
loc_7a0678:
and ecx, 0FFFFFFh
cmp edx, 034000000h
mov dword ptr [ebp - 024h], ecx
jne short loc_7a068e
xor ecx, ecx
mov dword ptr [ebp - 024h], ecx
loc_7a068e:
mov edx, dword ptr [eax + 8]
mov edi, dword ptr [esi + 014h]
lea edx, [edx + ecx*4]
mov ecx, dword ptr [edx]
mov ecx, dword ptr [edi + ecx*4]
mov edi, dword ptr [ecx]
cmp edi, dword ptr [esi + 060h]
je short loc_7a06e1
cmp dword ptr [ecx + 020h], 0
jne short loc_7a06e1
cmp edi, dword ptr [esi + 058h]
jne short loc_7a0701
cmp byte ptr [ecx + 050h], 3
jne near ptr loc_7a0818
movzx eax, byte ptr [ecx + 051h]
cmp dword ptr [ebp + eax*4 - 074h], 0
je short loc_7a0701
mov eax, dword ptr [esi + 030h]
and eax, 0FFFFh
cmp eax, 0104h
je short loc_7a0701
push offset aCanReadFromTex
push 011A8h
jmp near ptr loc_7a0822
loc_7a06e1:
mov eax, dword ptr [eax + 4]
sub eax, dword ptr [ebp - 024h]
lea ecx, [ebp - 018h]
push ecx
push dword ptr [ebp - 8]
mov ecx, esi
push eax
push edx
call near ptr sub_79f990
mov edi, eax
test edi, edi
jl near ptr loc_7a07a0
loc_7a0701:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [esi + 0Ch]
jb near ptr loc_7a0620
loc_7a0710:
xor edx, edx
cmp dword ptr [ebp - 018h], edx
jbe short loc_7a0730
mov eax, dword ptr [ebp - 8]
mov ecx, dword ptr [ebp - 0Ch]
sub ecx, eax
loc_7a071f:
mov edi, dword ptr [eax]
mov dword ptr [ecx + eax*1], edi
and dword ptr [eax], 0
inc edx
add eax, 4
cmp edx, dword ptr [ebp - 018h]
jb short loc_7a071f
loc_7a0730:
push 0
push 0
push dword ptr [esi + 0Ch]
lea eax, [esi + 0138h]
push dword ptr [esi + 018h]
mov ecx, esi
push eax
push dword ptr [esi + 0144h]
call near ptr sub_79fb55
mov edi, eax
test edi, edi
jl short loc_7a07a0
push dword ptr [esi + 088h]
lea eax, [esi + 0134h]
push dword ptr [esi + 0144h]
mov ecx, esi
push dword ptr [ebp - 018h]
push dword ptr [ebp - 0Ch]
push eax
push dword ptr [esi + 0140h]
call near ptr sub_79fb55
mov edi, eax
test edi, edi
jl short loc_7a07a0
loc_7a0780:
xor edi, edi
xor ecx, ecx
cmp dword ptr [esi + 8], edi
jbe short loc_7a07a0
loc_7a0789:
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ecx*4]
cmp dword ptr [eax + 028h], 1
jne short loc_7a079a
mov edx, dword ptr [esi + 04Ch]
mov dword ptr [eax], edx
loc_7a079a:
inc ecx
cmp ecx, dword ptr [esi + 8]
jb short loc_7a0789
loc_7a07a0:
xor esi, esi
cmp dword ptr [ebp - 8], esi
je short loc_7a07ca
cmp edi, esi
jge short loc_7a07c1
loc_7a07ab:
mov eax, dword ptr [ebp - 8]
mov ecx, dword ptr [eax + esi*4]
test ecx, ecx
je short loc_7a07bc
push 1
call near ptr sub_784bd1
loc_7a07bc:
inc esi
cmp esi, ebx
jb short loc_7a07ab
loc_7a07c1:
push dword ptr [ebp - 8]
call near ptr _ZdlPv
pop ecx
loc_7a07ca:
cmp dword ptr [ebp - 0Ch], 0
je short loc_7a07f5
test edi, edi
jge short loc_7a07ec
xor esi, esi
loc_7a07d6:
mov eax, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [eax + esi*4]
test ecx, ecx
je short loc_7a07e7
push 1
call near ptr sub_784bd1
loc_7a07e7:
inc esi
cmp esi, ebx
jb short loc_7a07d6
loc_7a07ec:
push dword ptr [ebp - 0Ch]
call near ptr _ZdlPv
pop ecx
loc_7a07f5:
mov eax, edi
loc_7a07f7:
pop edi
pop esi
pop ebx
leave
ret
loc_7a07fc:
push offset aProgramTooBig
push 011A2h
push 0
loc_7a0808:
push esi
call near ptr sub_7899a1
add esp, 010h
mov eax, 080004005h
jmp short loc_7a07f7
loc_7a0818:
push offset aCannotPerformD
push 011A1h
loc_7a0822:
push 0
push esi
call near ptr sub_7899a1
add esp, 010h
mov edi, 080004005h
jmp near ptr loc_7a07a0
.text ends
end
