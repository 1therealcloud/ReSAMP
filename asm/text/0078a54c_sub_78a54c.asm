.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?IsBinary@CInstruction@D3DXShader@@QAEHXZ:near
extern ?IsUnary@CInstruction@D3DXShader@@QAEHXZ:near
extern sub_785609:near
extern sub_7898e8:near
extern sub_789901:near
public sub_78a54c
public loc_78a56e
public loc_78a591
public loc_78a5d6
public loc_78a60e
public loc_78a675
public loc_78a69a
public loc_78a69d
public loc_78a6b2
public loc_78a6d4
public loc_78a70b
public loc_78a73e
public loc_78a745
public loc_78a754
public loc_78a769
public loc_78a780
public loc_78a794
public loc_78a7a1
public loc_78a7bb
public loc_78a7c0
public loc_78a7c7
.text segment byte public use32 'CODE'
sub_78a54c:
push ebp
mov ebp, esp
sub esp, 038h
push esi
xor esi, esi
mov dword ptr [ebp - 024h], ecx
mov dword ptr [ebp - 028h], esi
call near ptr sub_7898e8
cmp dword ptr [ecx + 0Ch], esi
mov dword ptr [ebp - 020h], esi
jbe near ptr loc_78a7bb
push ebx
push edi
loc_78a56e:
mov eax, dword ptr [ecx + 018h]
mov ecx, dword ptr [ebp - 020h]
mov esi, dword ptr [eax + ecx*4]
mov ecx, esi
call near ptr ?IsUnary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
jne short loc_78a591
mov ecx, esi
call near ptr ?IsBinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je near ptr loc_78a7a1
loc_78a591:
mov edi, dword ptr [esi]
and edi, 0FFFFFFh
mov ecx, esi
mov dword ptr [ebp - 01Ch], edi
call near ptr ?IsBinary@CInstruction@D3DXShader@@QAEHXZ
mov ebx, eax
neg ebx
sbb ebx, ebx
and ebx, edi
mov ecx, esi
mov dword ptr [ebp - 014h], ebx
mov dword ptr [ebp - 0Ch], edi
call near ptr sub_785609
mov dword ptr [ebp - 034h], eax
xor eax, eax
inc eax
cmp edi, eax
mov dword ptr [ebp - 4], eax
jbe near ptr loc_78a7a1
push 4
lea eax, [ebx*4 + 4]
pop edi
mov dword ptr [ebp - 018h], eax
loc_78a5d6:
mov edx, dword ptr [ebp - 024h]
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [edi + eax*1]
mov ecx, dword ptr [edx + 014h]
mov eax, dword ptr [ecx + eax*4]
mov edx, dword ptr [edx + 010h]
mov dword ptr [ebp - 038h], eax
mov eax, dword ptr [eax]
mov eax, dword ptr [edx + eax*4]
test byte ptr [eax + 4], 010h
jne near ptr loc_78a6d4
and dword ptr [ebp - 8], 0
test edi, edi
jbe near ptr loc_78a6d4
mov eax, ebx
shl eax, 2
mov dword ptr [ebp - 010h], eax
loc_78a60e:
mov edx, dword ptr [ebp - 8]
mov eax, dword ptr [esi + 010h]
shl edx, 2
mov eax, dword ptr [edx + eax*1]
cmp eax, -1
mov dword ptr [ebp - 02Ch], edx
je short loc_78a69d
mov eax, dword ptr [ecx + eax*4]
mov edx, dword ptr [eax]
mov eax, dword ptr [ebp - 024h]
mov eax, dword ptr [eax + 010h]
mov eax, dword ptr [eax + edx*4]
test byte ptr [eax + 4], 010h
jne short loc_78a69d
mov edx, dword ptr [esi + 8]
mov ebx, dword ptr [ebp - 02Ch]
mov ebx, dword ptr [edx + ebx*1]
mov eax, dword ptr [edi + edx*1]
mov eax, dword ptr [ecx + eax*4]
mov ebx, dword ptr [ecx + ebx*4]
mov eax, dword ptr [eax + 01Ch]
mov ebx, dword ptr [ebx + 01Ch]
cmp eax, ebx
mov dword ptr [ebp - 030h], eax
mov dword ptr [ebp - 02Ch], ebx
jne short loc_78a675
mov eax, dword ptr [ebp - 018h]
mov eax, dword ptr [eax + edx*1]
mov ebx, dword ptr [ebp - 010h]
mov eax, dword ptr [ecx + eax*4]
mov ebx, dword ptr [ebx + edx*1]
mov ebx, dword ptr [ecx + ebx*4]
mov eax, dword ptr [eax + 01Ch]
cmp eax, dword ptr [ebx + 01Ch]
je short loc_78a6b2
mov eax, dword ptr [ebp - 030h]
loc_78a675:
cmp dword ptr [ebp - 034h], 0
je short loc_78a69a
mov ebx, dword ptr [ebp - 010h]
mov ebx, dword ptr [ebx + edx*1]
mov ebx, dword ptr [ecx + ebx*4]
cmp eax, dword ptr [ebx + 01Ch]
jne short loc_78a69a
mov eax, dword ptr [ebp - 018h]
mov eax, dword ptr [eax + edx*1]
mov eax, dword ptr [ecx + eax*4]
mov edx, dword ptr [ebp - 02Ch]
cmp dword ptr [eax + 01Ch], edx
je short loc_78a6b2
loc_78a69a:
mov ebx, dword ptr [ebp - 014h]
loc_78a69d:
inc dword ptr [ebp - 8]
mov eax, dword ptr [ebp - 4]
add dword ptr [ebp - 010h], 4
cmp dword ptr [ebp - 8], eax
jb near ptr loc_78a60e
jmp short loc_78a6d4
loc_78a6b2:
mov eax, dword ptr [esi + 010h]
mov edx, dword ptr [ebp - 8]
mov eax, dword ptr [eax + edx*4]
mov eax, dword ptr [ecx + eax*4]
mov eax, dword ptr [eax + 01Ch]
mov ecx, dword ptr [ebp - 038h]
mov ebx, dword ptr [ebp - 014h]
mov dword ptr [ecx + 01Ch], eax
mov eax, dword ptr [esi + 010h]
or dword ptr [edi + eax*1], 0FFFFFFFFh
dec dword ptr [ebp - 0Ch]
loc_78a6d4:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
add dword ptr [ebp - 018h], 4
add edi, 4
cmp eax, dword ptr [ebp - 01Ch]
jb near ptr loc_78a5d6
mov edi, dword ptr [ebp - 0Ch]
cmp edi, dword ptr [ebp - 01Ch]
jae near ptr loc_78a7a1
xor edx, edx
cmp dword ptr [ebp - 01Ch], edx
mov dword ptr [ebp - 4], edx
jbe short loc_78a754
mov eax, ebx
shl eax, 2
mov dword ptr [ebp - 018h], eax
mov dword ptr [ebp - 014h], eax
loc_78a70b:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [ebp - 4]
mov ecx, dword ptr [eax + ecx*4]
cmp ecx, -1
je short loc_78a745
test ebx, ebx
mov dword ptr [edx + eax*1], ecx
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [ebp - 4]
mov ecx, dword ptr [eax + ecx*4]
mov dword ptr [edx + eax*1], ecx
je short loc_78a73e
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [ebp - 014h]
mov edi, dword ptr [ebp - 018h]
mov ecx, dword ptr [ecx + eax*1]
mov dword ptr [edi + eax*1], ecx
mov edi, dword ptr [ebp - 0Ch]
loc_78a73e:
add edx, 4
add dword ptr [ebp - 018h], 4
loc_78a745:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 01Ch]
add dword ptr [ebp - 014h], 4
cmp dword ptr [ebp - 4], eax
jb short loc_78a70b
loc_78a754:
test ebx, ebx
je short loc_78a780
test edi, edi
jbe short loc_78a780
mov ecx, edi
mov edx, ebx
shl ecx, 2
shl edx, 2
mov dword ptr [ebp - 01Ch], edi
loc_78a769:
mov eax, dword ptr [esi + 8]
mov edi, dword ptr [edx + eax*1]
mov dword ptr [ecx + eax*1], edi
add edx, 4
add ecx, 4
dec dword ptr [ebp - 01Ch]
jne short loc_78a769
mov edi, dword ptr [ebp - 0Ch]
loc_78a780:
mov eax, dword ptr [esi]
xor eax, edi
and eax, 0FFFFFFh
xor dword ptr [esi], eax
test ebx, ebx
lea eax, [edi + edi*1]
jne short loc_78a794
mov eax, edi
loc_78a794:
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 0Ch], edi
mov dword ptr [ebp - 028h], 1
loc_78a7a1:
inc dword ptr [ebp - 020h]
mov ecx, dword ptr [ebp - 024h]
mov eax, dword ptr [ebp - 020h]
cmp eax, dword ptr [ecx + 0Ch]
jb near ptr loc_78a56e
cmp dword ptr [ebp - 028h], 0
pop edi
pop ebx
jne short loc_78a7c0
loc_78a7bb:
xor eax, eax
inc eax
jmp short loc_78a7c7
loc_78a7c0:
call near ptr sub_789901
xor eax, eax
loc_78a7c7:
pop esi
leave
ret
.text ends
end
