.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z:near
extern _Znwj:near
extern aInvalidSubscri:byte
extern aSwizzle:byte
extern sub_78283c:near
extern sub_783021:near
extern sub_783256:near
extern sub_7921dc:near
extern sub_79280e:near
extern sub_7931f4:near
public sub_79476f
public loc_7947d3
public loc_7947d6
public loc_7947f5
public loc_794811
public loc_79482f
public loc_794833
public loc_794838
public loc_79484c
public loc_794859
public loc_794875
public loc_79487e
public loc_794880
public loc_794887
public loc_79489d
public loc_7948b8
public loc_7948ba
public loc_7948c5
public loc_7948ea
public loc_794933
public loc_794939
public loc_794949
public loc_794952
public loc_794971
public loc_794974
public loc_79499b
public loc_794a29
public loc_794a81
public loc_794a9a
public loc_794a9e
public loc_794aa3
public loc_794ab8
public loc_794abc
public loc_794abe
public loc_794abf
public loc_794ac8
public loc_794b03
public loc_794b05
public loc_794b2f
public loc_794b31
public loc_794b58
public loc_794b71
public loc_794b7b
public loc_794b8e
public loc_794b9f
public loc_794ba2
public loc_794ba4
public loc_794ba8
public loc_794bda
public loc_794bdc
public loc_794be2
.text segment byte public use32 'CODE'
sub_79476f:
push ebp
mov ebp, esp
sub esp, 034h
mov eax, dword ptr [ebp + 0Ch]
push ebx
push esi
xor esi, esi
cmp eax, esi
push edi
mov dword ptr [ebp - 01Ch], ecx
je near ptr loc_79487e
cmp dword ptr [eax + 4], 2
jne near ptr loc_79487e
mov ecx, dword ptr [ebp + 8]
cmp ecx, esi
je near ptr loc_79487e
cmp dword ptr [ecx + 4], 0Ch
jne near ptr loc_79487e
mov edi, dword ptr [ecx + 010h]
lea ebx, [eax + 010h]
push 050h
mov dword ptr [ebp - 030h], edi
mov dword ptr [ebp - 024h], ebx
call near ptr _Znwj
cmp eax, esi
pop ecx
je short loc_7947d3
push ebx
push 1
push esi
push esi
push 017h
push esi
mov ecx, eax
call near ptr sub_783021
mov dword ptr [ebp - 8], eax
jmp short loc_7947d6
loc_7947d3:
mov dword ptr [ebp - 8], esi
loc_7947d6:
cmp dword ptr [ebp - 8], esi
je near ptr loc_79487e
cmp edi, esi
je short loc_794859
mov eax, dword ptr [edi + 4]
cmp eax, 1
jne near ptr loc_7948c5
mov dword ptr [ebp - 018h], esi
mov dword ptr [ebp + 0Ch], edi
loc_7947f5:
mov eax, dword ptr [ebp + 0Ch]
mov eax, dword ptr [eax + 8]
cmp eax, esi
je short loc_79484c
cmp dword ptr [eax + 4], 5
jne short loc_79484c
mov edi, dword ptr [eax + 018h]
mov eax, dword ptr [eax + 014h]
mov esi, dword ptr [eax + 018h]
mov eax, dword ptr [ebx + 8]
loc_794811:
mov dl, byte ptr [eax]
mov cl, dl
cmp dl, byte ptr [esi]
jne short loc_794833
test cl, cl
je short loc_79482f
mov dl, byte ptr [eax + 1]
mov cl, dl
cmp dl, byte ptr [esi + 1]
jne short loc_794833
inc eax
inc eax
inc esi
inc esi
test cl, cl
jne short loc_794811
loc_79482f:
xor eax, eax
jmp short loc_794838
loc_794833:
sbb eax, eax
sbb eax, -1
loc_794838:
test eax, eax
je short loc_794887
push dword ptr [edi + 020h]
mov ecx, dword ptr [ebp - 01Ch]
call near ptr sub_79280e
add dword ptr [ebp - 018h], eax
xor esi, esi
loc_79484c:
mov eax, dword ptr [ebp + 0Ch]
mov eax, dword ptr [eax + 0Ch]
cmp eax, esi
mov dword ptr [ebp + 0Ch], eax
jne short loc_7947f5
loc_794859:
mov eax, dword ptr [ebp - 024h]
push dword ptr [eax + 8]
push offset aInvalidSubscri
push 0BCAh
push eax
push dword ptr [ebp - 01Ch]
call near ptr sub_7921dc
add esp, 014h
loc_794875:
mov ecx, dword ptr [ebp - 8]
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_79487e:
xor eax, eax
loc_794880:
pop edi
pop esi
pop ebx
leave
ret 8
loc_794887:
mov ecx, dword ptr [edi + 020h]
test ecx, ecx
je short loc_79489d
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov ecx, dword ptr [ebp - 8]
mov dword ptr [ecx + 010h], eax
je short loc_794875
loc_79489d:
push 040h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7948b8
push ebx
push dword ptr [ebp - 018h]
mov ecx, eax
push 2
call near ptr sub_783256
jmp short loc_7948ba
loc_7948b8:
xor eax, eax
loc_7948ba:
mov ecx, dword ptr [ebp - 8]
mov dword ptr [ecx + 024h], eax
jmp near ptr loc_794be2
loc_7948c5:
cmp eax, 8
jne short loc_794859
mov eax, dword ptr [edi + 018h]
mov esi, dword ptr [edi + 020h]
mov ebx, dword ptr [ebx + 8]
mov dword ptr [ebp - 028h], eax
mov eax, dword ptr [edi + 01Ch]
mov dword ptr [ebp - 020h], eax
and esi, 0200h
mov eax, ebx
mov dword ptr [ebp - 034h], esi
lea ecx, [eax + 1]
loc_7948ea:
mov dl, byte ptr [eax]
inc eax
test dl, dl
jne short loc_7948ea
sub eax, ecx
lea ecx, [eax + ebx*1]
mov al, byte ptr [ebx]
cmp al, 05Fh
mov dword ptr [ebp - 018h], ecx
je short loc_794952
cmp al, 060h
jle near ptr loc_794859
cmp al, 062h
jle short loc_794939
cmp al, 067h
je short loc_794939
cmp al, 072h
je short loc_794939
cmp al, 076h
jle near ptr loc_794859
cmp al, 07Ah
jg near ptr loc_794859
mov eax, dword ptr [edi + 010h]
test eax, eax
je short loc_794933
cmp eax, 1
jne near ptr loc_794859
loc_794933:
and dword ptr [ebp - 010h], 0
jmp short loc_794974
loc_794939:
mov eax, dword ptr [edi + 010h]
test eax, eax
je short loc_794949
cmp eax, 1
jne near ptr loc_794859
loc_794949:
mov dword ptr [ebp - 010h], 1
jmp short loc_794974
loc_794952:
push 2
pop edx
cmp dword ptr [edi + 010h], edx
jne near ptr loc_794859
lea eax, [ebx + 1]
cmp eax, ecx
jae short loc_794971
cmp byte ptr [eax], 06Dh
mov dword ptr [ebp - 010h], 3
je short loc_794974
loc_794971:
mov dword ptr [ebp - 010h], edx
loc_794974:
mov eax, dword ptr [ebp - 8]
and dword ptr [ebp - 0Ch], 0
add eax, 024h
cmp ebx, ecx
mov dword ptr [ebp - 014h], eax
jae near ptr loc_794b71
mov edi, dword ptr [ebp + 8]
mov esi, dword ptr [ebp + 8]
lea eax, [ebx + 2]
mov dword ptr [ebp + 0Ch], eax
lea eax, [ebx + 3]
mov dword ptr [ebp - 4], eax
loc_79499b:
cmp dword ptr [ebp - 0Ch], 4
jae near ptr loc_794b58
mov eax, dword ptr [ebp - 010h]
sub eax, 0
je near ptr loc_794aa3
dec eax
je near ptr loc_794a81
dec eax
je short loc_794a29
dec eax
jne near ptr loc_794ac8
mov eax, dword ptr [ebp - 018h]
cmp dword ptr [ebp - 4], eax
jae near ptr loc_794859
cmp byte ptr [ebx], 05Fh
jne near ptr loc_794859
cmp byte ptr [ebx + 1], 06Dh
jne near ptr loc_794859
mov eax, dword ptr [ebp + 0Ch]
mov cl, byte ptr [eax]
cmp cl, 030h
jl near ptr loc_794859
cmp cl, 039h
jg near ptr loc_794859
mov eax, dword ptr [ebp - 4]
mov al, byte ptr [eax]
cmp al, 030h
jl near ptr loc_794859
cmp al, 039h
jg near ptr loc_794859
add dword ptr [ebp - 4], 4
movsx esi, cl
movsx edi, al
sub esi, 030h
sub edi, 030h
add ebx, 4
add dword ptr [ebp + 0Ch], 4
jmp near ptr loc_794ac8
loc_794a29:
mov eax, dword ptr [ebp - 018h]
cmp dword ptr [ebp + 0Ch], eax
jae near ptr loc_794859
cmp byte ptr [ebx], 05Fh
jne near ptr loc_794859
mov cl, byte ptr [ebx + 1]
cmp cl, 031h
jl near ptr loc_794859
cmp cl, 039h
jg near ptr loc_794859
mov eax, dword ptr [ebp + 0Ch]
mov al, byte ptr [eax]
cmp al, 031h
jl near ptr loc_794859
cmp al, 039h
jg near ptr loc_794859
add dword ptr [ebp - 4], 3
movsx esi, cl
movsx edi, al
sub esi, 031h
sub edi, 031h
add ebx, 3
add dword ptr [ebp + 0Ch], 3
jmp short loc_794ac8
loc_794a81:
movsx eax, byte ptr [ebx]
sub eax, 061h
je short loc_794abc
dec eax
je short loc_794ab8
sub eax, 5
je short loc_794a9e
sub eax, 0Bh
jne near ptr loc_794859
loc_794a9a:
xor edi, edi
jmp short loc_794abf
loc_794a9e:
xor edi, edi
inc edi
jmp short loc_794abf
loc_794aa3:
movsx eax, byte ptr [ebx]
sub eax, 077h
je short loc_794abc
dec eax
je short loc_794a9a
dec eax
je short loc_794a9e
dec eax
jne near ptr loc_794859
loc_794ab8:
push 2
jmp short loc_794abe
loc_794abc:
push 3
loc_794abe:
pop edi
loc_794abf:
xor esi, esi
inc ebx
inc dword ptr [ebp - 4]
inc dword ptr [ebp + 0Ch]
loc_794ac8:
cmp esi, dword ptr [ebp - 028h]
jae near ptr loc_794859
cmp edi, dword ptr [ebp - 020h]
jae near ptr loc_794859
mov eax, esi
imul eax, dword ptr [ebp - 020h]
add eax, edi
push 014h
mov dword ptr [ebp - 02Ch], eax
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_794b03
push offset aSwizzle
push 0
push 0
mov ecx, eax
call near ptr ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z
jmp short loc_794b05
loc_794b03:
xor eax, eax
loc_794b05:
test eax, eax
mov ecx, dword ptr [ebp - 014h]
mov dword ptr [ecx], eax
je near ptr loc_794875
push 040h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_794b2f
push dword ptr [ebp - 024h]
mov ecx, eax
push dword ptr [ebp - 02Ch]
push 2
call near ptr sub_783256
jmp short loc_794b31
loc_794b2f:
xor eax, eax
loc_794b31:
test eax, eax
mov ecx, dword ptr [ebp - 014h]
mov ecx, dword ptr [ecx]
mov dword ptr [ecx + 8], eax
je near ptr loc_794875
mov eax, dword ptr [ebp - 014h]
mov eax, dword ptr [eax]
add eax, 0Ch
inc dword ptr [ebp - 0Ch]
cmp ebx, dword ptr [ebp - 018h]
mov dword ptr [ebp - 014h], eax
jb near ptr loc_79499b
loc_794b58:
cmp ebx, dword ptr [ebp - 018h]
jb near ptr loc_794859
cmp dword ptr [ebp - 0Ch], 4
ja near ptr loc_794859
mov edi, dword ptr [ebp - 030h]
mov esi, dword ptr [ebp - 034h]
loc_794b71:
mov eax, dword ptr [ebp - 8]
add eax, 024h
mov eax, dword ptr [eax]
jmp short loc_794ba4
loc_794b7b:
test esi, esi
jne short loc_794ba8
mov edx, dword ptr [eax + 0Ch]
mov ecx, edx
test ecx, ecx
je short loc_794ba2
mov eax, dword ptr [eax + 8]
mov eax, dword ptr [eax + 018h]
loc_794b8e:
mov ebx, dword ptr [ecx + 8]
cmp eax, dword ptr [ebx + 018h]
je short loc_794b9f
mov ecx, dword ptr [ecx + 0Ch]
test ecx, ecx
jne short loc_794b8e
jmp short loc_794ba2
loc_794b9f:
xor esi, esi
inc esi
loc_794ba2:
mov eax, edx
loc_794ba4:
test eax, eax
jne short loc_794b7b
loc_794ba8:
push 024h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_794bda
neg esi
sbb esi, esi
xor ecx, ecx
and esi, 0200h
cmp dword ptr [ebp - 0Ch], 1
push esi
push dword ptr [ebp - 0Ch]
setne cl
push 1
push dword ptr [edi + 014h]
push ecx
mov ecx, eax
call near ptr sub_78283c
jmp short loc_794bdc
loc_794bda:
xor eax, eax
loc_794bdc:
mov ecx, dword ptr [ebp - 8]
mov dword ptr [ecx + 010h], eax
loc_794be2:
test eax, eax
je near ptr loc_794875
mov ecx, dword ptr [ebp + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov esi, dword ptr [ebp - 8]
mov dword ptr [esi + 020h], eax
je near ptr loc_794859
mov ecx, dword ptr [ebp - 01Ch]
push esi
call near ptr sub_7931f4
mov eax, esi
jmp near ptr loc_794880
.text ends
end
