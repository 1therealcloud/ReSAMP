.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?IsBinary@CInstruction@D3DXShader@@QAEHXZ:near
extern ?IsSpecial@CInstruction@D3DXShader@@QAEHXZ:near
extern ?IsTrinary@CInstruction@D3DXShader@@QAEHXZ:near
extern ?IsUnary@CInstruction@D3DXShader@@QAEHXZ:near
extern sub_785538:near
extern sub_78557b:near
extern sub_78558d:near
extern sub_78559f:near
public sub_785b11
public loc_785b27
public loc_785b47
public loc_785b55
public loc_785b85
public loc_785b9e
public loc_785bac
public loc_785bc3
public loc_785bc5
public loc_785bcd
public loc_785be4
public loc_785c0f
public loc_785c1b
public loc_785c32
public loc_785c34
public loc_785c3f
public loc_785c5a
public loc_785c92
public loc_785c9e
public loc_785cb6
public loc_785cb8
public loc_785cc7
public loc_785ce1
public loc_785ce9
public loc_785d04
public loc_785d51
public loc_785d5d
public loc_785d75
public loc_785d77
public loc_785d86
public loc_785da0
public loc_785db0
public loc_785dd1
public loc_785dd4
public loc_785ddc
public loc_785e03
public loc_785e11
public loc_785e1e
public loc_785e24
public loc_785e26
public loc_785e2d
public loc_785e37
public loc_785e3f
public loc_785e4e
public loc_785e61
public loc_785e6b
public loc_785e83
public loc_785e8f
public loc_785ea5
public loc_785eaf
public loc_785eb6
public loc_785edb
public loc_785ef2
public loc_785efe
public loc_785f04
.text segment byte public use32 'CODE'
sub_785b11:
push ebp
mov ebp, esp
sub esp, 0Ch
and dword ptr [ebp - 8], 0
push ebx
push esi
push edi
mov edi, ecx
xor ecx, ecx
cmp dword ptr [edi + 8], ecx
jbe short loc_785b47
loc_785b27:
mov eax, dword ptr [edi + 014h]
mov eax, dword ptr [eax + ecx*4]
mov esi, dword ptr [edi + 010h]
mov edx, dword ptr [eax]
mov edx, dword ptr [esi + edx*4]
mov edx, dword ptr [edx + 4]
shr edx, 4
and edx, 1
inc ecx
mov dword ptr [eax + 038h], edx
cmp ecx, dword ptr [edi + 8]
jb short loc_785b27
loc_785b47:
mov eax, dword ptr [edi + 0Ch]
test eax, eax
mov dword ptr [ebp - 0Ch], eax
jbe near ptr loc_785eaf
loc_785b55:
dec dword ptr [ebp - 0Ch]
mov eax, dword ptr [edi + 018h]
mov ecx, dword ptr [ebp - 0Ch]
mov esi, dword ptr [eax + ecx*4]
mov ecx, esi
call near ptr sub_785538
test eax, eax
jne near ptr loc_785ea5
mov ecx, esi
call near ptr sub_78557b
test eax, eax
je short loc_785bcd
xor edx, edx
cmp edx, dword ptr [esi + 0Ch]
mov dword ptr [ebp - 4], edx
jae short loc_785bac
loc_785b85:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [ebp - 4]
mov ecx, dword ptr [eax + ecx*4]
mov ebx, dword ptr [edi + 014h]
mov ebx, dword ptr [ebx + ecx*4]
cmp dword ptr [ebx + 038h], 0
je short loc_785b9e
mov dword ptr [eax + edx*4], ecx
inc edx
loc_785b9e:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [esi + 0Ch]
jb short loc_785b85
cmp edx, dword ptr [esi + 0Ch]
loc_785bac:
je near ptr loc_785e2d
test edx, edx
je short loc_785bc3
mov eax, dword ptr [esi]
xor eax, edx
and eax, 0FFFFFFh
xor eax, dword ptr [esi]
jmp short loc_785bc5
loc_785bc3:
xor eax, eax
loc_785bc5:
mov dword ptr [esi + 0Ch], edx
jmp near ptr loc_785e24
loc_785bcd:
mov ecx, esi
call near ptr ?IsUnary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je short loc_785c3f
xor ecx, ecx
xor eax, eax
cmp ecx, dword ptr [esi + 0Ch]
mov dword ptr [ebp - 4], eax
jae short loc_785c1b
loc_785be4:
mov edx, dword ptr [esi + 010h]
mov edx, dword ptr [edx + eax*4]
mov ebx, dword ptr [edi + 014h]
mov edx, dword ptr [ebx + edx*4]
cmp dword ptr [edx + 038h], 0
je short loc_785c0f
mov edx, dword ptr [esi + 8]
mov eax, dword ptr [edx + eax*4]
mov dword ptr [edx + ecx*4], eax
mov eax, dword ptr [esi + 010h]
mov edx, dword ptr [ebp - 4]
mov edx, dword ptr [eax + edx*4]
mov dword ptr [eax + ecx*4], edx
mov eax, dword ptr [ebp - 4]
inc ecx
loc_785c0f:
inc eax
cmp eax, dword ptr [esi + 0Ch]
mov dword ptr [ebp - 4], eax
jb short loc_785be4
cmp ecx, dword ptr [esi + 0Ch]
loc_785c1b:
je near ptr loc_785e2d
test ecx, ecx
je short loc_785c32
mov eax, dword ptr [esi]
xor eax, ecx
and eax, 0FFFFFFh
xor eax, dword ptr [esi]
jmp short loc_785c34
loc_785c32:
xor eax, eax
loc_785c34:
mov dword ptr [esi + 0Ch], ecx
mov dword ptr [esi + 4], ecx
jmp near ptr loc_785e24
loc_785c3f:
mov ecx, esi
call near ptr ?IsBinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je near ptr loc_785ce9
xor eax, eax
xor ecx, ecx
cmp eax, dword ptr [esi + 0Ch]
mov dword ptr [ebp - 4], ecx
jae short loc_785c9e
loc_785c5a:
mov edx, dword ptr [esi + 010h]
mov edx, dword ptr [edx + ecx*4]
mov ebx, dword ptr [edi + 014h]
mov edx, dword ptr [ebx + edx*4]
cmp dword ptr [edx + 038h], 0
je short loc_785c92
mov edx, dword ptr [esi + 8]
mov ebx, dword ptr [edx + ecx*4]
mov dword ptr [edx + eax*4], ebx
mov edx, dword ptr [esi + 0Ch]
mov ebx, dword ptr [esi + 8]
add ecx, edx
mov ecx, dword ptr [ebx + ecx*4]
add edx, eax
mov dword ptr [ebx + edx*4], ecx
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [ebp - 4]
mov ebx, dword ptr [edx + ecx*4]
mov dword ptr [edx + eax*4], ebx
inc eax
loc_785c92:
inc ecx
cmp ecx, dword ptr [esi + 0Ch]
mov dword ptr [ebp - 4], ecx
jb short loc_785c5a
cmp eax, dword ptr [esi + 0Ch]
loc_785c9e:
je near ptr loc_785e2d
test eax, eax
je short loc_785cb6
mov ecx, dword ptr [esi]
xor ecx, eax
and ecx, 0FFFFFFh
xor ecx, dword ptr [esi]
jmp short loc_785cb8
loc_785cb6:
xor ecx, ecx
loc_785cb8:
and dword ptr [ebp - 4], 0
test eax, eax
mov dword ptr [esi], ecx
jbe short loc_785ce1
mov edx, eax
shl edx, 2
loc_785cc7:
mov ebx, dword ptr [esi + 0Ch]
add ebx, dword ptr [ebp - 4]
mov ecx, dword ptr [esi + 8]
mov ebx, dword ptr [ecx + ebx*4]
inc dword ptr [ebp - 4]
mov dword ptr [ecx + edx*1], ebx
add edx, 4
cmp dword ptr [ebp - 4], eax
jb short loc_785cc7
loc_785ce1:
lea ecx, [eax + eax*1]
jmp near ptr loc_785dd4
loc_785ce9:
mov ecx, esi
call near ptr ?IsTrinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je near ptr loc_785ddc
xor eax, eax
xor ecx, ecx
cmp eax, dword ptr [esi + 0Ch]
mov dword ptr [ebp - 4], ecx
jae short loc_785d5d
loc_785d04:
mov edx, dword ptr [esi + 010h]
mov edx, dword ptr [edx + ecx*4]
mov ebx, dword ptr [edi + 014h]
mov edx, dword ptr [ebx + edx*4]
cmp dword ptr [edx + 038h], 0
je short loc_785d51
mov edx, dword ptr [esi + 8]
mov ebx, dword ptr [edx + ecx*4]
mov dword ptr [edx + eax*4], ebx
mov edx, dword ptr [esi + 0Ch]
mov ebx, dword ptr [esi + 8]
add ecx, edx
mov ecx, dword ptr [ebx + ecx*4]
add edx, eax
mov dword ptr [ebx + edx*4], ecx
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [esi + 8]
mov ebx, dword ptr [ebp - 4]
shl ecx, 1
add ebx, ecx
mov ebx, dword ptr [edx + ebx*4]
add ecx, eax
mov dword ptr [edx + ecx*4], ebx
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [ebp - 4]
mov ebx, dword ptr [edx + ecx*4]
mov dword ptr [edx + eax*4], ebx
inc eax
loc_785d51:
inc ecx
cmp ecx, dword ptr [esi + 0Ch]
mov dword ptr [ebp - 4], ecx
jb short loc_785d04
cmp eax, dword ptr [esi + 0Ch]
loc_785d5d:
je near ptr loc_785e2d
test eax, eax
je short loc_785d75
mov ecx, dword ptr [esi]
xor ecx, eax
and ecx, 0FFFFFFh
xor ecx, dword ptr [esi]
jmp short loc_785d77
loc_785d75:
xor ecx, ecx
loc_785d77:
and dword ptr [ebp - 4], 0
test eax, eax
mov dword ptr [esi], ecx
jbe short loc_785da0
mov edx, eax
shl edx, 2
loc_785d86:
mov ebx, dword ptr [esi + 0Ch]
add ebx, dword ptr [ebp - 4]
mov ecx, dword ptr [esi + 8]
mov ebx, dword ptr [ecx + ebx*4]
inc dword ptr [ebp - 4]
mov dword ptr [ecx + edx*1], ebx
add edx, 4
cmp dword ptr [ebp - 4], eax
jb short loc_785d86
loc_785da0:
and dword ptr [ebp - 4], 0
test eax, eax
jbe short loc_785dd1
mov ecx, eax
shl ecx, 3
mov dword ptr [ebp - 8], ecx
loc_785db0:
mov ebx, dword ptr [ebp - 4]
mov edx, dword ptr [esi + 0Ch]
mov ecx, dword ptr [esi + 8]
inc dword ptr [ebp - 4]
lea edx, [ebx + edx*2]
mov ebx, dword ptr [ebp - 8]
mov edx, dword ptr [ecx + edx*4]
add dword ptr [ebp - 8], 4
cmp dword ptr [ebp - 4], eax
mov dword ptr [ecx + ebx*1], edx
jb short loc_785db0
loc_785dd1:
lea ecx, [eax + eax*2]
loc_785dd4:
mov dword ptr [esi + 4], ecx
mov dword ptr [esi + 0Ch], eax
jmp short loc_785e26
loc_785ddc:
mov ecx, esi
call near ptr sub_78558d
test eax, eax
jne short loc_785e2d
mov ecx, esi
call near ptr sub_78559f
test eax, eax
jne short loc_785e2d
cmp dword ptr [esi + 0Ch], eax
mov dword ptr [ebp - 4], eax
jbe short loc_785e1e
mov ecx, dword ptr [edi + 014h]
mov eax, dword ptr [esi + 010h]
mov edx, dword ptr [esi + 0Ch]
loc_785e03:
mov ebx, dword ptr [eax]
mov ebx, dword ptr [ecx + ebx*4]
cmp dword ptr [ebx + 038h], 0
je short loc_785e11
inc dword ptr [ebp - 4]
loc_785e11:
add eax, 4
dec edx
jne short loc_785e03
xor eax, eax
cmp dword ptr [ebp - 4], eax
jne short loc_785e2d
loc_785e1e:
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 0Ch], eax
loc_785e24:
mov dword ptr [esi], eax
loc_785e26:
mov dword ptr [ebp - 8], 1
loc_785e2d:
xor ebx, ebx
cmp dword ptr [esi + 0Ch], ebx
jbe short loc_785e61
mov ecx, dword ptr [edi + 014h]
loc_785e37:
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax + ebx*4]
jmp short loc_785e4e
loc_785e3f:
mov ecx, dword ptr [ecx + edx*4]
mov dword ptr [ecx + 038h], 1
mov ecx, dword ptr [edi + 014h]
mov eax, dword ptr [eax]
loc_785e4e:
mov eax, dword ptr [ecx + eax*4]
add eax, 4
mov edx, dword ptr [eax]
cmp edx, -1
jne short loc_785e3f
inc ebx
cmp ebx, dword ptr [esi + 0Ch]
jb short loc_785e37
loc_785e61:
xor ebx, ebx
cmp dword ptr [esi + 4], ebx
jbe short loc_785ea5
mov eax, dword ptr [edi + 014h]
loc_785e6b:
mov ecx, dword ptr [esi + 8]
mov ecx, dword ptr [ecx + ebx*4]
mov eax, dword ptr [eax + ecx*4]
mov dword ptr [eax + 038h], 1
mov ecx, dword ptr [esi + 8]
mov ecx, dword ptr [ecx + ebx*4]
jmp short loc_785e8f
loc_785e83:
mov eax, dword ptr [eax + edx*4]
mov dword ptr [eax + 038h], 1
mov ecx, dword ptr [ecx]
loc_785e8f:
mov eax, dword ptr [edi + 014h]
mov ecx, dword ptr [eax + ecx*4]
add ecx, 4
mov edx, dword ptr [ecx]
cmp edx, -1
jne short loc_785e83
inc ebx
cmp ebx, dword ptr [esi + 4]
jb short loc_785e6b
loc_785ea5:
cmp dword ptr [ebp - 0Ch], 0
ja near ptr loc_785b55
loc_785eaf:
xor ebx, ebx
cmp dword ptr [edi + 8], ebx
jbe short loc_785f04
loc_785eb6:
mov eax, dword ptr [edi + 014h]
mov esi, dword ptr [eax + ebx*4]
cmp dword ptr [esi + 038h], 0
jne short loc_785efe
mov eax, dword ptr [esi]
cmp dword ptr [edi + 04Ch], eax
je short loc_785efe
cmp dword ptr [esi + 4], -1
jne short loc_785edb
mov ecx, dword ptr [edi + 010h]
mov eax, dword ptr [ecx + eax*4]
test byte ptr [eax + 5], 2
jne short loc_785efe
loc_785edb:
mov eax, dword ptr [esi + 02Ch]
cmp eax, -1
je short loc_785ef2
mov ecx, dword ptr [edi + 018h]
mov ecx, dword ptr [ecx + eax*4]
call near ptr ?IsSpecial@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
jne short loc_785efe
loc_785ef2:
mov eax, dword ptr [edi + 04Ch]
mov dword ptr [esi], eax
mov dword ptr [ebp - 8], 1
loc_785efe:
inc ebx
cmp ebx, dword ptr [edi + 8]
jb short loc_785eb6
loc_785f04:
xor eax, eax
cmp dword ptr [ebp - 8], eax
pop edi
pop esi
sete al
pop ebx
leave
ret
.text ends
end
