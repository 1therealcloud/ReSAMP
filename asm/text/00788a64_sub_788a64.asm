.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern ?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z:near
extern ?Instance@CArgument@D3DXShader@@QAEJPAV12@@Z:near
extern sub_7854e4:near
public sub_788a64
public loc_788a7d
public loc_788a88
public loc_788aa0
public loc_788abb
public loc_788ae3
public loc_788b1e
public loc_788b20
public loc_788b4f
public loc_788b69
public loc_788b8e
public loc_788b91
public loc_788b9b
public loc_788bb1
public loc_788bc7
public loc_788bca
public loc_788bd1
public loc_788bd4
public loc_788be0
public loc_788bee
public loc_788c2a
public loc_788c2d
public loc_788c53
public loc_788c63
public loc_788c7f
public loc_788c89
public loc_788c94
public loc_788c9f
public loc_788cb3
public loc_788cba
public loc_788cbd
public loc_788ccd
public loc_788d04
public loc_788d07
public loc_788d12
public loc_788d1b
public loc_788d40
public loc_788d58
public loc_788d66
public loc_788d69
public loc_788d95
public loc_788db4
public loc_788de3
public loc_788dfc
public loc_788e17
public loc_788e30
public loc_788e51
public loc_788e54
public loc_788e76
public loc_788e7a
public loc_788e7d
public loc_788e8e
public loc_788ea7
public loc_788ed1
public loc_788f04
public loc_788f07
public loc_788f60
public loc_788f63
public loc_788f9c
public loc_788fb1
public loc_788fda
public loc_788fe5
public loc_788ff4
public loc_78904e
public loc_78911e
public loc_789138
public loc_789144
public loc_78915a
public loc_789168
public loc_789176
public loc_789179
public loc_78917b
.text segment byte public use32 'CODE'
sub_788a64:
push ebp
mov ebp, esp
sub esp, 044h
push esi
xor esi, esi
cmp dword ptr [ebp + 0Ch], esi
mov dword ptr [ebp - 8], ecx
jne short loc_788a7d
xor eax, eax
inc eax
jmp near ptr loc_78917b
loc_788a7d:
push 4
pop eax
cmp dword ptr [ebp + 0Ch], eax
jbe short loc_788a88
mov dword ptr [ebp + 0Ch], eax
loc_788a88:
mov ecx, dword ptr [ebp + 0Ch]
push ebx
push edi
xor eax, eax
cmp dword ptr [ebp + 0Ch], esi
lea edi, [ebp - 034h]
rep stosd
mov dword ptr [ebp - 4], esi
ja near ptr loc_788b20
loc_788aa0:
xor eax, eax
inc eax
cmp dword ptr [ebp + 0Ch], eax
mov dword ptr [ebp - 4], eax
jbe short loc_788ae3
mov eax, dword ptr [ebp - 8]
mov ecx, dword ptr [eax + 014h]
mov edi, dword ptr [ebp + 8]
mov eax, dword ptr [edi]
mov edx, dword ptr [ecx + eax*4]
mov esi, dword ptr [edx]
loc_788abb:
mov eax, dword ptr [ebp - 4]
mov eax, dword ptr [edi + eax*4]
mov eax, dword ptr [ecx + eax*4]
cmp dword ptr [eax], esi
jne short loc_788ae3
mov ebx, dword ptr [eax + 4]
cmp ebx, dword ptr [edx + 4]
jne short loc_788ae3
mov eax, dword ptr [eax + 8]
cmp eax, dword ptr [edx + 8]
jne short loc_788ae3
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [ebp + 0Ch]
jb short loc_788abb
loc_788ae3:
mov eax, dword ptr [ebp + 0Ch]
cmp dword ptr [ebp - 4], eax
je near ptr loc_789176
xor edx, edx
cmp dword ptr [ebp + 010h], edx
je near ptr loc_788cb3
cmp eax, edx
mov dword ptr [ebp - 014h], edx
mov dword ptr [ebp - 4], edx
jbe near ptr loc_788d1b
mov eax, dword ptr [ebp - 8]
mov esi, dword ptr [eax + 014h]
mov eax, dword ptr [ebp + 8]
lea ecx, [ebp - 044h]
sub eax, ecx
mov dword ptr [ebp + 01Ch], eax
jmp near ptr loc_788cbd
loc_788b1e:
xor esi, esi
loc_788b20:
mov ecx, dword ptr [ebp - 4]
shl ecx, 2
lea edx, [ebp + ecx*1 - 034h]
cmp dword ptr [edx], esi
mov dword ptr [ebp - 018h], edx
jne near ptr loc_788c9f
mov eax, dword ptr [ebp + 8]
or dword ptr [ebp - 010h], 0FFFFFFFFh
add ecx, eax
mov edi, dword ptr [ecx]
cmp edi, -1
mov dword ptr [ebp - 01Ch], esi
mov dword ptr [ebp - 020h], ecx
je near ptr loc_788cb3
loc_788b4f:
mov eax, dword ptr [ebp - 8]
mov eax, dword ptr [eax + 014h]
mov ebx, dword ptr [eax + edi*4]
mov eax, dword ptr [ebx + 02Ch]
cmp eax, -1
je short loc_788b69
cmp dword ptr [ebp + 01Ch], eax
jbe near ptr loc_788bee
loc_788b69:
mov eax, dword ptr [ebp - 4]
inc eax
cmp eax, dword ptr [ebp + 0Ch]
mov dword ptr [ebp - 014h], 1
jae short loc_788be0
mov edx, dword ptr [ebp + 8]
lea esi, [ebp - 034h]
sub esi, edx
lea ecx, [edx + eax*4]
mov edx, dword ptr [ebp + 0Ch]
mov dword ptr [ebp - 0Ch], esi
sub edx, eax
jmp short loc_788b91
loc_788b8e:
mov esi, dword ptr [ebp - 0Ch]
loc_788b91:
cmp dword ptr [esi + ecx*1], 0
jne short loc_788bd4
mov eax, dword ptr [ecx]
jmp short loc_788bca
loc_788b9b:
mov esi, dword ptr [ebp - 8]
mov esi, dword ptr [esi + 014h]
mov eax, dword ptr [esi + eax*4]
mov esi, dword ptr [eax + 02Ch]
cmp esi, -1
je short loc_788bb1
cmp dword ptr [ebp + 01Ch], esi
jbe short loc_788bc7
loc_788bb1:
mov esi, dword ptr [ebx]
cmp esi, dword ptr [eax]
jne short loc_788bc7
mov esi, dword ptr [ebx + 4]
cmp esi, dword ptr [eax + 4]
jne short loc_788bc7
mov esi, dword ptr [ebx + 8]
cmp esi, dword ptr [eax + 8]
je short loc_788bd1
loc_788bc7:
mov eax, dword ptr [eax + 020h]
loc_788bca:
cmp eax, -1
jne short loc_788b9b
jmp short loc_788bd4
loc_788bd1:
inc dword ptr [ebp - 014h]
loc_788bd4:
add ecx, 4
dec edx
jne short loc_788b8e
mov ecx, dword ptr [ebp - 020h]
mov edx, dword ptr [ebp - 018h]
loc_788be0:
mov eax, dword ptr [ebp - 014h]
cmp dword ptr [ebp - 01Ch], eax
jae short loc_788bee
mov dword ptr [ebp - 01Ch], eax
mov dword ptr [ebp - 010h], edi
loc_788bee:
mov edi, dword ptr [ebx + 020h]
cmp edi, -1
jne near ptr loc_788b4f
mov eax, dword ptr [ebp - 010h]
cmp eax, edi
je near ptr loc_788cb3
mov dword ptr [ecx], eax
mov eax, dword ptr [ebp - 4]
inc eax
cmp eax, dword ptr [ebp + 0Ch]
mov dword ptr [edx], 1
mov dword ptr [ebp - 0Ch], eax
jae near ptr loc_788c9f
mov ecx, dword ptr [ebp + 8]
lea eax, [ebp - 034h]
sub ecx, eax
mov dword ptr [ebp - 01Ch], ecx
jmp short loc_788c2d
loc_788c2a:
mov ecx, dword ptr [ebp - 01Ch]
loc_788c2d:
mov edx, dword ptr [ebp - 0Ch]
shl edx, 2
lea eax, [ebp + edx*1 - 034h]
cmp dword ptr [eax], 0
mov dword ptr [ebp - 020h], eax
jne short loc_788c94
lea edi, [ecx + edx*1]
lea edi, [ebp + edi*1 - 034h]
mov ecx, dword ptr [edi]
cmp ecx, -1
je short loc_788c94
mov eax, dword ptr [ebp - 8]
mov esi, dword ptr [eax + 014h]
loc_788c53:
mov eax, dword ptr [esi + ecx*4]
mov edx, dword ptr [eax + 02Ch]
cmp edx, -1
je short loc_788c63
cmp dword ptr [ebp + 01Ch], edx
jbe short loc_788c7f
loc_788c63:
mov edx, dword ptr [ebp - 010h]
mov edx, dword ptr [esi + edx*4]
mov ebx, dword ptr [edx]
cmp ebx, dword ptr [eax]
jne short loc_788c7f
mov ebx, dword ptr [edx + 4]
cmp ebx, dword ptr [eax + 4]
jne short loc_788c7f
mov edx, dword ptr [edx + 8]
cmp edx, dword ptr [eax + 8]
je short loc_788c89
loc_788c7f:
mov ecx, dword ptr [eax + 020h]
cmp ecx, -1
jne short loc_788c53
jmp short loc_788c94
loc_788c89:
mov eax, dword ptr [ebp - 020h]
mov dword ptr [edi], ecx
mov dword ptr [eax], 1
loc_788c94:
inc dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp - 0Ch]
cmp eax, dword ptr [ebp + 0Ch]
jb short loc_788c2a
loc_788c9f:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [ebp + 0Ch]
jb near ptr loc_788b1e
jmp near ptr loc_788aa0
loc_788cb3:
xor eax, eax
jmp near ptr loc_789179
loc_788cba:
mov eax, dword ptr [ebp + 01Ch]
loc_788cbd:
lea eax, [eax + edx*4]
mov eax, dword ptr [ebp + eax*1 - 044h]
mov ecx, dword ptr [esi + eax*4]
xor edi, edi
test edx, edx
jbe short loc_788d07
loc_788ccd:
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax + edi*4]
mov eax, dword ptr [esi + eax*4]
mov edx, dword ptr [eax]
cmp dword ptr [ecx], edx
jne short loc_788d58
mov ebx, dword ptr [ebp - 8]
mov ebx, dword ptr [ebx + 010h]
mov edx, dword ptr [ebx + edx*4]
test byte ptr [edx + 4], 080h
je short loc_788d40
cmp dword ptr [ecx + 4], -1
jne short loc_788d40
cmp dword ptr [eax + 4], -1
jne short loc_788d40
fld qword ptr [ecx + 010h]
fcomp qword ptr [eax + 010h]
fnstsw ax
test ah, 044h
jp short loc_788d58
loc_788d04:
mov edx, dword ptr [ebp - 4]
loc_788d07:
cmp edx, edi
mov dword ptr [ebp + edx*4 - 044h], edi
jne short loc_788d12
inc dword ptr [ebp - 014h]
loc_788d12:
inc edx
cmp edx, dword ptr [ebp + 0Ch]
mov dword ptr [ebp - 4], edx
jb short loc_788cba
loc_788d1b:
or dword ptr [ebp - 01Ch], 0FFFFFFFFh
xor eax, eax
cmp dword ptr [ebp + 0Ch], eax
mov dword ptr [ebp - 020h], eax
mov dword ptr [ebp - 4], eax
jbe near ptr loc_788dfc
mov ecx, dword ptr [ebp + 8]
lea eax, [ebp - 044h]
sub eax, ecx
mov dword ptr [ebp - 0Ch], ecx
mov dword ptr [ebp - 010h], eax
jmp short loc_788d69
loc_788d40:
mov edx, dword ptr [ecx + 4]
cmp edx, dword ptr [eax + 4]
jne short loc_788d58
mov edx, dword ptr [ecx + 8]
cmp edx, dword ptr [eax + 8]
jne short loc_788d58
mov edx, dword ptr [ecx + 0Ch]
cmp edx, dword ptr [eax + 0Ch]
je short loc_788d04
loc_788d58:
mov edx, dword ptr [ebp - 4]
inc edi
cmp edi, edx
jb near ptr loc_788ccd
jmp short loc_788d07
loc_788d66:
mov eax, dword ptr [ebp - 010h]
loc_788d69:
mov ecx, dword ptr [ebp - 4]
mov edx, dword ptr [ebp - 0Ch]
cmp ecx, dword ptr [edx + eax*1]
jne short loc_788de3
mov eax, dword ptr [ebp - 8]
mov esi, dword ptr [eax + 014h]
mov edi, dword ptr [eax + 060h]
mov ecx, edx
mov ecx, dword ptr [ecx]
mov ecx, dword ptr [esi + ecx*4]
cmp edi, dword ptr [ecx]
jne short loc_788de3
mov eax, dword ptr [ebp - 014h]
and dword ptr [ebp + 01Ch], 0
mov edx, dword ptr [ebp + 8]
mov dword ptr [ebp - 018h], eax
loc_788d95:
mov eax, dword ptr [ebp - 010h]
mov ebx, dword ptr [ebp + 01Ch]
cmp ebx, dword ptr [eax + edx*1]
jne short loc_788db4
mov eax, dword ptr [edx]
mov eax, dword ptr [esi + eax*4]
cmp edi, dword ptr [eax]
jne short loc_788db4
mov ebx, dword ptr [ecx + 8]
cmp ebx, dword ptr [eax + 8]
jne short loc_788db4
dec dword ptr [ebp - 018h]
loc_788db4:
inc dword ptr [ebp + 01Ch]
mov eax, dword ptr [ebp + 01Ch]
add edx, 4
cmp eax, dword ptr [ebp + 0Ch]
jb short loc_788d95
mov eax, dword ptr [ecx + 8]
mov ecx, dword ptr [ebp + 010h]
mov ecx, dword ptr [ecx + eax*4]
mov eax, dword ptr [ebp - 018h]
add ecx, eax
cmp ecx, 4
ja short loc_788de3
cmp eax, dword ptr [ebp - 01Ch]
jae short loc_788de3
mov dword ptr [ebp - 01Ch], eax
mov eax, dword ptr [ebp - 4]
mov dword ptr [ebp - 020h], eax
loc_788de3:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
add dword ptr [ebp - 0Ch], 4
cmp eax, dword ptr [ebp + 0Ch]
jb near ptr loc_788d66
cmp dword ptr [ebp - 01Ch], -1
jne short loc_788e17
loc_788dfc:
mov eax, dword ptr [ebp + 014h]
test eax, eax
je near ptr loc_788cb3
mov edi, dword ptr [eax]
lea ecx, [edi + 1]
mov dword ptr [eax], ecx
mov dword ptr [ebp - 018h], 1
jmp short loc_788e30
loc_788e17:
mov ecx, dword ptr [ebp - 020h]
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ebp - 8]
mov ecx, dword ptr [ecx + 014h]
mov eax, dword ptr [ecx + eax*4]
mov edi, dword ptr [eax + 8]
and dword ptr [ebp - 018h], 0
loc_788e30:
and dword ptr [ebp - 4], 0
cmp dword ptr [ebp + 0Ch], 0
mov esi, dword ptr [ebp + 8]
mov dword ptr [ebp - 014h], edi
jbe short loc_788e8e
lea ecx, [ebp - 044h]
sub ecx, esi
lea edx, [ebp - 034h]
mov eax, esi
mov dword ptr [ebp - 010h], ecx
sub edx, esi
jmp short loc_788e54
loc_788e51:
mov ecx, dword ptr [ebp - 010h]
loc_788e54:
mov ebx, dword ptr [ebp - 4]
cmp ebx, dword ptr [eax + ecx*1]
jne short loc_788e7a
mov ebx, dword ptr [ebp - 8]
mov ebx, dword ptr [ebx + 014h]
mov ecx, dword ptr [eax]
mov ecx, dword ptr [ebx + ecx*4]
mov ebx, dword ptr [ebp - 8]
mov ebx, dword ptr [ebx + 060h]
cmp ebx, dword ptr [ecx]
jne short loc_788e76
cmp edi, dword ptr [ecx + 8]
je short loc_788e7a
loc_788e76:
xor ecx, ecx
jmp short loc_788e7d
loc_788e7a:
xor ecx, ecx
inc ecx
loc_788e7d:
inc dword ptr [ebp - 4]
mov dword ptr [edx + eax*1], ecx
mov ecx, dword ptr [ebp - 4]
add eax, 4
cmp ecx, dword ptr [ebp + 0Ch]
jb short loc_788e51
loc_788e8e:
and dword ptr [ebp - 4], 0
cmp dword ptr [ebp + 0Ch], 0
jbe near ptr loc_78915a
lea eax, [ebp - 034h]
sub eax, esi
mov dword ptr [ebp + 014h], esi
mov dword ptr [ebp - 0Ch], eax
loc_788ea7:
mov eax, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ebp + 014h]
cmp dword ptr [eax + ecx*1], 0
jne near ptr loc_789144
mov edi, dword ptr [ebp - 4]
mov eax, dword ptr [ebp + 0Ch]
and dword ptr [ebp + 01Ch], 0
and dword ptr [ebp - 01Ch], 0
mov esi, dword ptr [ebp + 8]
mov ecx, dword ptr [ebp - 8]
shl edi, 2
mov dword ptr [ebp - 020h], eax
loc_788ed1:
mov eax, dword ptr [ebp - 0Ch]
cmp dword ptr [eax + esi*1], 0
jne short loc_788f07
mov eax, dword ptr [ecx + 014h]
mov ebx, dword ptr [ebp + 8]
mov edx, dword ptr [esi]
mov ebx, dword ptr [edi + ebx*1]
mov edx, dword ptr [eax + edx*4]
mov eax, dword ptr [eax + ebx*4]
mov ebx, dword ptr [eax]
cmp ebx, dword ptr [edx]
jne short loc_788f04
mov ebx, dword ptr [eax + 4]
cmp ebx, dword ptr [edx + 4]
jne short loc_788f04
mov eax, dword ptr [eax + 8]
cmp eax, dword ptr [edx + 8]
jne short loc_788f04
inc dword ptr [ebp + 01Ch]
loc_788f04:
inc dword ptr [ebp - 01Ch]
loc_788f07:
add esi, 4
dec dword ptr [ebp - 020h]
jne short loc_788ed1
cmp dword ptr [ebp - 018h], 0
jne near ptr loc_788ff4
mov edx, dword ptr [ebp + 014h]
mov edx, dword ptr [edx]
mov eax, dword ptr [ecx + 014h]
mov eax, dword ptr [eax + edx*4]
mov edx, dword ptr [ecx + 060h]
cmp edx, dword ptr [eax]
jne near ptr loc_788ff4
mov esi, dword ptr [eax + 8]
mov edi, dword ptr [ebp + 010h]
mov edx, dword ptr [edi + esi*4]
sub edx, dword ptr [ebp + 01Ch]
mov eax, dword ptr [ebp - 014h]
add edx, dword ptr [ebp - 01Ch]
lea eax, [edi + eax*4]
add edx, dword ptr [eax]
cmp edx, 4
ja near ptr loc_788ff4
mov ebx, dword ptr [ebp + 8]
and dword ptr [ebp + 01Ch], 0
lea edx, [ebp - 034h]
sub ebx, edx
mov dword ptr [ebp - 01Ch], ebx
jmp short loc_788f63
loc_788f60:
mov ebx, dword ptr [ebp - 01Ch]
loc_788f63:
mov edx, dword ptr [ebp + 01Ch]
shl edx, 2
mov dword ptr [ebp - 020h], edx
lea edx, [ebp + edx*1 - 034h]
cmp dword ptr [edx], 0
mov dword ptr [ebp - 010h], edx
jne short loc_788f9c
mov edx, dword ptr [ebp - 020h]
add ebx, edx
mov ebx, dword ptr [ebp + ebx*1 - 034h]
mov edx, dword ptr [ecx + 014h]
mov edx, dword ptr [edx + ebx*4]
mov ebx, dword ptr [ecx + 060h]
cmp ebx, dword ptr [edx]
jne short loc_788f9c
cmp esi, dword ptr [edx + 8]
jne short loc_788f9c
mov edx, dword ptr [ebp - 010h]
mov dword ptr [edx], 1
loc_788f9c:
inc dword ptr [ebp + 01Ch]
mov edx, dword ptr [ebp + 01Ch]
cmp edx, dword ptr [ebp + 0Ch]
jb short loc_788f60
and dword ptr [ebp + 01Ch], 0
cmp dword ptr [ecx + 8], 0
jbe short loc_788fe5
loc_788fb1:
mov ebx, dword ptr [ebp + 01Ch]
mov edx, dword ptr [ecx + 014h]
mov edx, dword ptr [edx + ebx*4]
mov ebx, dword ptr [ecx + 060h]
cmp ebx, dword ptr [edx]
jne short loc_788fda
cmp esi, dword ptr [edx + 8]
jne short loc_788fda
mov ebx, dword ptr [ebp - 014h]
mov dword ptr [edx + 8], ebx
mov edx, dword ptr [ecx + 014h]
mov ebx, dword ptr [ebp + 01Ch]
mov edx, dword ptr [edx + ebx*4]
mov ebx, dword ptr [eax]
add dword ptr [edx + 0Ch], ebx
loc_788fda:
inc dword ptr [ebp + 01Ch]
mov edx, dword ptr [ebp + 01Ch]
cmp edx, dword ptr [ecx + 8]
jb short loc_788fb1
loc_788fe5:
lea ecx, [edi + esi*4]
mov edx, dword ptr [ecx]
add dword ptr [eax], edx
and dword ptr [ecx], 0
jmp near ptr loc_789144
loc_788ff4:
mov eax, dword ptr [ebp + 01Ch]
push -1
and eax, 0FFFFFFh
push -1
or eax, 010000000h
push eax
call near ptr ?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z
cmp eax, -1
je near ptr loc_788cb3
mov edi, dword ptr [ebp - 8]
mov ecx, dword ptr [edi + 018h]
mov esi, dword ptr [ecx + eax*4]
push dword ptr [ebp + 018h]
mov ecx, esi
call near ptr sub_7854e4
mov eax, dword ptr [ebp + 014h]
mov eax, dword ptr [eax]
mov ecx, dword ptr [edi + 014h]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [eax]
mov edi, dword ptr [ebp + 8]
mov dword ptr [ebp - 020h], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [ebp - 01Ch], ecx
xor ebx, ebx
mov dword ptr [ebp + 01Ch], eax
loc_78904e:
mov eax, dword ptr [ebp - 0Ch]
cmp dword ptr [eax + edi*1], 0
jne near ptr loc_789138
mov ecx, dword ptr [ebp - 8]
mov ecx, dword ptr [ecx + 014h]
mov eax, dword ptr [edi]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [ebp - 020h]
cmp ecx, dword ptr [eax]
jne near ptr loc_789138
mov ecx, dword ptr [ebp - 01Ch]
cmp ecx, dword ptr [eax + 4]
jne near ptr loc_789138
mov ecx, dword ptr [ebp - 010h]
cmp ecx, dword ptr [eax + 8]
jne near ptr loc_789138
mov ecx, dword ptr [ebp - 014h]
fldz
mov eax, dword ptr [ebp + 010h]
push ecx
push ecx
lea eax, [eax + ecx*4]
fstp qword ptr [esp]
push dword ptr [eax]
mov dword ptr [ebp - 024h], eax
push ecx
mov ecx, dword ptr [ebp - 8]
push dword ptr [ecx + 060h]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov ecx, dword ptr [esi + 010h]
mov dword ptr [ebx + ecx*1], eax
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [edi]
mov dword ptr [ebx + eax*1], ecx
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [ebx + eax*1]
cmp ecx, -1
je short loc_78911e
mov eax, dword ptr [ebp - 8]
mov eax, dword ptr [eax + 014h]
mov edx, dword ptr [edi]
push dword ptr [eax + edx*4]
mov ecx, dword ptr [eax + ecx*4]
call near ptr ?Instance@CArgument@D3DXShader@@QAEJPAV12@@Z
mov ecx, dword ptr [edi]
mov edx, dword ptr [esi + 010h]
mov edx, dword ptr [ebx + edx*1]
mov eax, dword ptr [ebp - 8]
mov eax, dword ptr [eax + 014h]
mov ecx, dword ptr [eax + ecx*4]
mov eax, dword ptr [eax + edx*4]
mov ecx, dword ptr [ecx + 018h]
mov dword ptr [eax + 018h], ecx
mov eax, dword ptr [ebp - 8]
mov eax, dword ptr [eax + 014h]
mov ecx, dword ptr [edi]
mov ecx, dword ptr [eax + ecx*4]
mov edx, dword ptr [esi + 010h]
mov edx, dword ptr [ebx + edx*1]
mov eax, dword ptr [eax + edx*4]
mov ecx, dword ptr [ecx + 020h]
mov edx, dword ptr [ebp - 8]
mov dword ptr [eax + 020h], ecx
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [edi]
mov edx, dword ptr [edx + 014h]
mov ecx, dword ptr [edx + ecx*4]
mov eax, dword ptr [ebx + eax*1]
mov dword ptr [ecx + 020h], eax
loc_78911e:
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [ebx + eax*1]
mov dword ptr [edi], eax
mov eax, dword ptr [ebp - 0Ch]
mov dword ptr [eax + edi*1], 1
mov eax, dword ptr [ebp - 024h]
inc dword ptr [eax]
add ebx, 4
loc_789138:
add edi, 4
dec dword ptr [ebp + 01Ch]
jne near ptr loc_78904e
loc_789144:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
add dword ptr [ebp + 014h], 4
cmp eax, dword ptr [ebp + 0Ch]
jb near ptr loc_788ea7
mov esi, dword ptr [ebp + 8]
loc_78915a:
mov edx, dword ptr [ebp + 0Ch]
test edx, edx
jbe short loc_789176
lea ecx, [ebp - 044h]
mov eax, esi
sub ecx, esi
loc_789168:
mov edi, dword ptr [eax + ecx*1]
mov edi, dword ptr [esi + edi*4]
mov dword ptr [eax], edi
add eax, 4
dec edx
jne short loc_789168
loc_789176:
xor eax, eax
inc eax
loc_789179:
pop edi
pop ebx
loc_78917b:
pop esi
leave
ret 018h
.text ends
end
