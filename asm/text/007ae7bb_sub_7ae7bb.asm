.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_784bd1:near
extern sub_7851ab:near
extern sub_785202:near
extern sub_7854e4:near
extern sub_7ae6b5:near
public sub_7ae7bb
public loc_7ae7f3
public loc_7ae817
public loc_7ae832
public loc_7ae86a
public loc_7ae878
public loc_7ae88f
public loc_7ae89b
public loc_7ae8b2
public loc_7ae8c5
public loc_7ae915
public loc_7ae920
public loc_7ae937
public loc_7ae939
public loc_7ae947
public loc_7aea16
public loc_7aea22
public loc_7aea2c
public loc_7aea2f
public loc_7aea3f
public loc_7aea69
public loc_7aea7f
public loc_7aea83
public loc_7aea8c
public loc_7aea8f
.text segment byte public use32 'CODE'
sub_7ae7bb:
push ebp
mov ebp, esp
sub esp, 030h
mov eax, dword ptr [ebp + 018h]
push ebx
push esi
mov esi, dword ptr [eax]
push edi
xor eax, eax
lea edi, [ebp - 020h]
stosd
stosd
mov ebx, ecx
stosd
and esi, 0FFFFFFh
test byte ptr [ebx + 093h], 1
mov dword ptr [ebp - 8], ebx
mov dword ptr [ebp - 010h], esi
stosd
jne near ptr loc_7ae8b2
xor edi, edi
test esi, esi
jbe short loc_7ae817
loc_7ae7f3:
lea eax, [ebp + edi*4 - 030h]
push eax
lea eax, [ebp + edi*4 - 020h]
push eax
mov eax, dword ptr [ebp + 8]
push dword ptr [eax + edi*4]
mov ecx, ebx
call near ptr sub_7ae6b5
test eax, eax
jne near ptr loc_7aea8f
inc edi
cmp edi, esi
jb short loc_7ae7f3
loc_7ae817:
and dword ptr [ebp - 4], 0
test esi, esi
jbe short loc_7ae86a
mov eax, dword ptr [ebp + 010h]
mov ebx, dword ptr [ebx + 014h]
lea edx, [ebp - 030h]
lea ecx, [ebp - 020h]
sub edx, eax
sub ecx, eax
mov dword ptr [ebp - 0Ch], ecx
loc_7ae832:
mov edi, dword ptr [edx + eax*1]
mov ecx, dword ptr [eax]
mov edi, dword ptr [ebx + edi*4]
cmp dword ptr [edi + 024h], ecx
jne near ptr loc_7aea8c
mov ecx, dword ptr [ebx + ecx*4]
test byte ptr [ecx + 022h], 0Fh
jne near ptr loc_7aea8c
mov ecx, dword ptr [ebp - 020h]
mov edi, dword ptr [ebp - 0Ch]
cmp dword ptr [edi + eax*1], ecx
jne near ptr loc_7aea8c
inc dword ptr [ebp - 4]
add eax, 4
cmp dword ptr [ebp - 4], esi
jb short loc_7ae832
loc_7ae86a:
mov edx, dword ptr [ebp - 020h]
xor edi, edi
cmp dword ptr [edx + 0Ch], edi
jbe near ptr loc_7ae920
loc_7ae878:
xor ecx, ecx
test esi, esi
mov dword ptr [ebp - 4], 1
jbe near ptr loc_7aea8c
mov eax, dword ptr [edx + 010h]
mov eax, dword ptr [eax + edi*4]
loc_7ae88f:
mov ebx, dword ptr [ebp + 8]
cmp eax, dword ptr [ebx + ecx*4]
jne short loc_7ae89b
and dword ptr [ebp - 4], 0
loc_7ae89b:
inc ecx
cmp ecx, esi
jb short loc_7ae88f
cmp dword ptr [ebp - 4], 0
jne near ptr loc_7aea8c
inc edi
cmp edi, dword ptr [edx + 0Ch]
jb short loc_7ae878
jmp short loc_7ae920
loc_7ae8b2:
and dword ptr [ebp - 4], 0
test esi, esi
jbe short loc_7ae920
mov edx, dword ptr [ebp + 010h]
mov edi, dword ptr [ebp + 8]
mov ebx, dword ptr [ebx + 014h]
sub edi, edx
loc_7ae8c5:
mov eax, dword ptr [edi + edx*1]
mov ecx, dword ptr [ebx + eax*4]
mov eax, dword ptr [edx]
cmp dword ptr [ecx + 024h], eax
jne near ptr loc_7aea8c
mov ecx, dword ptr [ecx + 020h]
and ecx, 0F0000h
cmp ecx, 010000h
jne near ptr loc_7aea8c
mov eax, dword ptr [ebx + eax*4]
mov ecx, dword ptr [eax + 020h]
test ecx, 0F0000h
jne near ptr loc_7aea8c
test ch, 2
jne short loc_7ae915
mov eax, dword ptr [eax + 018h]
test al, 4
je near ptr loc_7aea8c
test al, 010h
je near ptr loc_7aea8c
loc_7ae915:
inc dword ptr [ebp - 4]
add edx, 4
cmp dword ptr [ebp - 4], esi
jb short loc_7ae8c5
loc_7ae920:
push 038h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7ae937
mov ecx, eax
call near ptr sub_7851ab
mov ebx, eax
jmp short loc_7ae939
loc_7ae937:
xor ebx, ebx
loc_7ae939:
test ebx, ebx
jne short loc_7ae947
mov eax, 08007000Eh
jmp near ptr loc_7aea8f
loc_7ae947:
push 0
push esi
lea eax, [esi + esi*2]
push eax
mov eax, esi
and eax, 0FFFFFFh
or eax, 0F1000000h
push eax
mov ecx, ebx
call near ptr sub_785202
test eax, eax
jl near ptr loc_7aea8f
push dword ptr [ebp + 018h]
mov ecx, ebx
call near ptr sub_7854e4
test eax, eax
jl near ptr loc_7aea8f
mov edi, dword ptr [ebx + 010h]
mov edx, dword ptr [ebp + 01Ch]
mov eax, esi
mov esi, dword ptr [edx + 010h]
shl eax, 2
mov ecx, eax
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov edi, dword ptr [ebx + 8]
mov esi, dword ptr [ebp + 010h]
mov ecx, eax
shr ecx, 2
rep movsd
mov ecx, edx
mov edx, dword ptr [ebp - 010h]
and ecx, 3
rep movsb
mov edi, dword ptr [ebx + 8]
mov esi, dword ptr [ebp + 0Ch]
shl edx, 3
add edi, edx
mov ecx, eax
mov dword ptr [ebp + 010h], edx
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov edi, dword ptr [ebx + 8]
mov esi, dword ptr [ebp + 014h]
add edi, eax
mov ecx, eax
shr ecx, 2
rep movsd
mov ecx, eax
mov eax, dword ptr [ebp - 8]
and ecx, 3
rep movsb
mov eax, dword ptr [eax + 014h]
mov ecx, dword ptr [ebx + 010h]
mov ecx, dword ptr [ecx]
mov edx, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ebx + 8]
mov esi, dword ptr [ecx]
mov edi, dword ptr [ebp + 010h]
mov ecx, dword ptr [edi + ecx*1]
mov esi, dword ptr [eax + esi*4]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [edx]
and dword ptr [ebp + 010h], 0
cmp ecx, dword ptr [esi]
jne short loc_7aea16
mov edi, dword ptr [edx + 8]
cmp edi, dword ptr [esi + 8]
je short loc_7aea2c
loc_7aea16:
cmp ecx, dword ptr [eax]
jne short loc_7aea22
mov edx, dword ptr [edx + 8]
cmp edx, dword ptr [eax + 8]
je short loc_7aea2c
loc_7aea22:
mov edi, dword ptr [ebp - 8]
cmp ecx, dword ptr [edi + 060h]
je short loc_7aea3f
jmp short loc_7aea2f
loc_7aea2c:
mov edi, dword ptr [ebp - 8]
loc_7aea2f:
test byte ptr [edi + 093h], 1
jne short loc_7aea3f
mov dword ptr [ebp + 010h], 1
loc_7aea3f:
mov eax, dword ptr [edi]
push 0
push ebx
mov ecx, edi
call dword ptr [eax + 024h]
test eax, eax
jne short loc_7aea83
cmp dword ptr [ebp + 010h], eax
jne short loc_7aea83
mov esi, dword ptr [ebp + 020h]
mov eax, dword ptr [edi + 018h]
shl esi, 2
mov ecx, dword ptr [esi + eax*1]
test ecx, ecx
je short loc_7aea69
push 1
call near ptr sub_784bd1
loc_7aea69:
mov eax, dword ptr [edi + 018h]
mov dword ptr [esi + eax*1], ebx
mov eax, dword ptr [ebp + 018h]
and dword ptr [eax], 0
mov eax, dword ptr [ebp - 020h]
test eax, eax
je short loc_7aea7f
and dword ptr [eax], 0
loc_7aea7f:
xor eax, eax
jmp short loc_7aea8f
loc_7aea83:
push 1
mov ecx, ebx
call near ptr sub_784bd1
loc_7aea8c:
xor eax, eax
inc eax
loc_7aea8f:
pop edi
pop esi
pop ebx
leave
ret 01Ch
.text ends
end
