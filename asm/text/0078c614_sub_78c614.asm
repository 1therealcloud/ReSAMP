.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?IsMOV@CInstruction@D3DXShader@@QAEHXZ:near
extern __ftol:near
extern aArrayIndexOutO:byte
extern sub_78937f:near
extern sub_7898e8:near
extern sub_789901:near
extern sub_7899a1:near
extern unk_859060:byte
public sub_78c614
public loc_78c638
public loc_78c63a
public loc_78c673
public loc_78c6aa
public loc_78c6b9
public loc_78c6bf
public loc_78c6da
public loc_78c6e0
public loc_78c721
public loc_78c747
public loc_78c755
public loc_78c76c
public loc_78c772
public loc_78c7b8
public loc_78c7f8
public loc_78c7fb
public loc_78c808
public loc_78c846
public loc_78c853
public loc_78c87b
public loc_78c889
public loc_78c89c
public loc_78c8b0
public loc_78c8b8
public loc_78c8bf
public loc_78c8d0
public loc_78c8d6
public loc_78c8db
public loc_78c8e2
public loc_78c8f7
public loc_78c8fc
public loc_78c909
public loc_78c90b
.text segment byte public use32 'CODE'
sub_78c614:
push ebp
mov ebp, esp
sub esp, 02Ch
push ebx
xor eax, eax
push esi
mov esi, ecx
cmp dword ptr [esi + 8], eax
push edi
mov dword ptr [ebp - 010h], eax
mov dword ptr [ebp - 014h], eax
mov dword ptr [ebp - 018h], eax
mov dword ptr [ebp - 8], eax
jbe near ptr loc_78c8f7
jmp short loc_78c63a
loc_78c638:
xor eax, eax
loc_78c63a:
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [ebp - 8]
mov ebx, dword ptr [ecx + edx*4]
mov ecx, dword ptr [esi + 04Ch]
cmp ecx, dword ptr [ebx]
mov dword ptr [ebp - 01Ch], ebx
je near ptr loc_78c8e2
add ebx, 4
cmp dword ptr [ebx], -1
mov dword ptr [ebp - 020h], ebx
je near ptr loc_78c8e2
cmp dword ptr [ebp - 018h], eax
jne short loc_78c673
mov ecx, esi
call near ptr sub_78937f
mov dword ptr [ebp - 018h], 1
loc_78c673:
mov eax, dword ptr [ebx]
mov ecx, dword ptr [esi + 014h]
mov edi, dword ptr [ecx + eax*4]
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [edi + 02Ch]
cmp eax, -1
je short loc_78c6bf
mov ecx, dword ptr [esi + 018h]
mov ecx, dword ptr [ecx + eax*4]
call near ptr ?IsMOV@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je short loc_78c6bf
mov ecx, dword ptr [esi + 018h]
mov eax, dword ptr [edi + 02Ch]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [eax + 0Ch]
xor edx, edx
test ecx, ecx
jbe short loc_78c6b9
mov edi, dword ptr [eax + 010h]
loc_78c6aa:
mov ebx, dword ptr [ebp - 0Ch]
cmp dword ptr [edi], ebx
je short loc_78c6b9
inc edx
add edi, 4
cmp edx, ecx
jb short loc_78c6aa
loc_78c6b9:
mov eax, dword ptr [eax + 8]
lea ebx, [eax + edx*4]
loc_78c6bf:
test byte ptr [esi + 092h], 080h
mov edi, dword ptr [esi + 014h]
mov dword ptr [ebp - 4], ebx
mov ebx, dword ptr [ebx]
mov eax, dword ptr [edi + ebx*4]
mov dword ptr [ebp - 024h], ebx
je short loc_78c6da
fldz
jmp short loc_78c6e0
loc_78c6da:
fld qword ptr ds:[unk_859060]
loc_78c6e0:
mov ecx, dword ptr [esi + 010h]
fstp qword ptr [ebp - 02Ch]
mov edx, dword ptr [eax]
mov ecx, dword ptr [ecx + edx*4]
mov ecx, dword ptr [ecx + 4]
test cl, cl
jns near ptr loc_78c7b8
cmp dword ptr [eax + 4], -1
jne near ptr loc_78c7b8
fld qword ptr [ebp - 02Ch]
fadd qword ptr [eax + 010h]
call near ptr __ftol
mov edx, dword ptr [esi + 8]
and dword ptr [ebp - 4], 0
mov ebx, eax
mov eax, dword ptr [ebp - 01Ch]
add ebx, dword ptr [eax + 8]
test edx, edx
jbe short loc_78c772
mov dword ptr [ebp - 0Ch], edi
loc_78c721:
mov ecx, dword ptr [ebp - 4]
cmp ecx, dword ptr [ebp - 8]
je short loc_78c747
mov ecx, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ecx]
mov edi, dword ptr [ecx]
cmp edi, dword ptr [eax]
jne short loc_78c747
cmp dword ptr [ecx + 4], -1
jne short loc_78c747
cmp dword ptr [ecx + 8], ebx
jne short loc_78c747
mov ecx, dword ptr [ecx + 0Ch]
cmp ecx, dword ptr [eax + 0Ch]
je short loc_78c755
loc_78c747:
inc dword ptr [ebp - 4]
add dword ptr [ebp - 0Ch], 4
cmp dword ptr [ebp - 4], edx
jb short loc_78c721
jmp short loc_78c772
loc_78c755:
cmp dword ptr [ebp - 014h], 0
jne short loc_78c76c
mov ecx, esi
call near ptr sub_7898e8
mov eax, dword ptr [ebp - 01Ch]
mov dword ptr [ebp - 014h], 1
loc_78c76c:
mov ecx, dword ptr [ebp - 4]
mov dword ptr [eax + 01Ch], ecx
loc_78c772:
mov ecx, dword ptr [ebp - 4]
cmp ecx, dword ptr [esi + 8]
jne near ptr loc_78c8db
mov ecx, dword ptr [ebp - 020h]
or dword ptr [ecx], 0FFFFFFFFh
mov ecx, dword ptr [eax]
mov dword ptr [eax + 8], ebx
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [edx + ecx*4]
cmp ebx, dword ptr [ecx + 8]
jb near ptr loc_78c8db
push offset aArrayIndexOutO
push 0FA7h
push dword ptr [eax + 044h]
push esi
call near ptr sub_7899a1
add esp, 010h
mov eax, 080004005h
jmp near ptr loc_78c90b
loc_78c7b8:
test cl, 2
je near ptr loc_78c8e2
mov eax, dword ptr [eax + 02Ch]
cmp eax, -1
je near ptr loc_78c8e2
mov ecx, dword ptr [esi + 018h]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [eax]
and ecx, 0FF000000h
cmp ecx, 024000000h
jne near ptr loc_78c8e2
mov ecx, dword ptr [eax + 0Ch]
xor edx, edx
test ecx, ecx
mov dword ptr [ebp - 01Ch], ecx
jbe short loc_78c808
mov ecx, dword ptr [eax + 010h]
jmp short loc_78c7fb
loc_78c7f8:
mov ebx, dword ptr [ebp - 024h]
loc_78c7fb:
cmp dword ptr [ecx], ebx
je short loc_78c808
inc edx
add ecx, 4
cmp edx, dword ptr [ebp - 01Ch]
jb short loc_78c7f8
loc_78c808:
mov eax, dword ptr [eax + 8]
mov ecx, dword ptr [eax + edx*4]
mov ebx, dword ptr [ebp - 01Ch]
add ebx, edx
mov ebx, dword ptr [eax + ebx*4]
mov eax, dword ptr [edi + ebx*4]
mov dword ptr [ebp - 024h], ecx
mov ecx, dword ptr [edi + ecx*4]
mov edx, dword ptr [ecx]
mov edi, dword ptr [esi + 010h]
mov edx, dword ptr [edi + edx*4]
test byte ptr [edx + 4], 080h
je short loc_78c853
cmp dword ptr [ecx + 4], -1
jne short loc_78c853
mov edx, dword ptr [ecx + 018h]
test dl, 4
je short loc_78c853
test dl, 2
jne short loc_78c846
test byte ptr [eax + 018h], 2
je short loc_78c853
loc_78c846:
fld qword ptr [ebp - 02Ch]
fadd qword ptr [ecx + 010h]
call near ptr __ftol
jmp short loc_78c889
loc_78c853:
mov edx, dword ptr [eax]
mov edx, dword ptr [edi + edx*4]
test byte ptr [edx + 4], 080h
je near ptr loc_78c8e2
cmp dword ptr [eax + 4], -1
jne short loc_78c8e2
mov edx, dword ptr [eax + 018h]
test dl, 4
je short loc_78c8e2
test byte ptr [ecx + 018h], 2
jne short loc_78c87b
test dl, 2
je short loc_78c8e2
loc_78c87b:
fld qword ptr [ebp - 02Ch]
fadd qword ptr [eax + 010h]
call near ptr __ftol
mov ebx, dword ptr [ebp - 024h]
loc_78c889:
mov ecx, dword ptr [ebp - 4]
mov ecx, dword ptr [ecx]
mov edx, dword ptr [ebp - 020h]
cmp ecx, dword ptr [edx]
jne short loc_78c8b8
xor edx, edx
cmp dword ptr [esi + 8], edx
jbe short loc_78c8db
loc_78c89c:
mov ecx, dword ptr [esi + 014h]
mov ecx, dword ptr [ecx + edx*4]
mov edi, dword ptr [ebp - 0Ch]
cmp edi, dword ptr [ecx + 4]
jne short loc_78c8b0
add dword ptr [ecx + 8], eax
mov dword ptr [ecx + 4], ebx
loc_78c8b0:
inc edx
cmp edx, dword ptr [esi + 8]
jb short loc_78c89c
jmp short loc_78c8db
loc_78c8b8:
xor edx, edx
cmp dword ptr [esi + 8], edx
jbe short loc_78c8d6
loc_78c8bf:
mov ecx, dword ptr [esi + 014h]
mov ecx, dword ptr [ecx + edx*4]
mov edi, dword ptr [ebp - 0Ch]
cmp edi, dword ptr [ecx + 4]
jne short loc_78c8d0
add dword ptr [ecx + 8], eax
loc_78c8d0:
inc edx
cmp edx, dword ptr [esi + 8]
jb short loc_78c8bf
loc_78c8d6:
mov eax, dword ptr [ebp - 4]
mov dword ptr [eax], ebx
loc_78c8db:
mov dword ptr [ebp - 010h], 1
loc_78c8e2:
inc dword ptr [ebp - 8]
mov eax, dword ptr [ebp - 8]
cmp eax, dword ptr [esi + 8]
jb near ptr loc_78c638
cmp dword ptr [ebp - 010h], 0
jne short loc_78c8fc
loc_78c8f7:
xor eax, eax
inc eax
jmp short loc_78c90b
loc_78c8fc:
cmp dword ptr [ebp - 014h], 0
je short loc_78c909
mov ecx, esi
call near ptr sub_789901
loc_78c909:
xor eax, eax
loc_78c90b:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
