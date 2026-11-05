.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern ?AddPool@CBaseProgram@D3DXShader@@QAEIPBDKII@Z:near
extern aC_3:byte
extern sub_79d329:near
extern sub_79d402:near
extern sub_79d629:near
extern sub_79d74a:near
extern sub_79d941:near
extern sub_79db62:near
extern sub_79dd0a:near
extern sub_79e025:near
extern sub_79e3be:near
extern sub_79e96a:near
extern sub_79edb5:near
extern sub_79ef3f:near
extern sub_79f184:near
extern sub_7a0301:near
extern sub_7a0c35:near
extern sub_7a17e5:near
extern sub_7a45c9:near
extern sub_7a4be2:near
extern sub_7a5345:near
extern sub_7adfe1:near
extern sub_7b00be:near
extern sub_7b0316:near
extern sub_7b1253:near
extern sub_7b15ce:near
extern sub_7b18ac:near
extern sub_7b19fd:near
extern sub_7b1b7f:near
extern sub_7b1c14:near
extern sub_7b1da3:near
extern sub_7b1f01:near
extern sub_7b207b:near
extern sub_7b23a7:near
public sub_7a59a1
public loc_7a59f7
public loc_7a5a17
public loc_7a5a35
public loc_7a5a3b
public loc_7a5a47
public loc_7a5a7d
public loc_7a5a84
public loc_7a5aa9
public loc_7a5ab8
public loc_7a5abf
public loc_7a5af1
public loc_7a5af8
public loc_7a5b00
public loc_7a5b06
public loc_7a5b12
public loc_7a5b3c
public loc_7a5b45
public loc_7a5b4c
public loc_7a5b54
public loc_7a5b5a
public loc_7a5b68
public loc_7a5ba0
public loc_7a5ba9
public loc_7a5bc9
public loc_7a5bd0
public loc_7a5bd7
public loc_7a5bdf
public loc_7a5be5
public loc_7a5bf5
public loc_7a5c19
public loc_7a5c28
public loc_7a5c2e
public loc_7a5c3c
public loc_7a5c7a
public loc_7a5c80
public loc_7a5c8e
public loc_7a5cc2
public loc_7a5cd2
public loc_7a5cd9
public loc_7a5ce1
public loc_7a5ce7
public loc_7a5cf5
public loc_7a5d21
public loc_7a5d27
public loc_7a5d30
public loc_7a5d56
public loc_7a5dc4
public loc_7a5dce
public loc_7a5df5
public loc_7a5e48
public loc_7a5e4a
.text segment byte public use32 'CODE'
sub_7a59a1:
push ebx
push ebp
push esi
push edi
push 4
push 1
push 0189h
push offset aC_3
mov esi, ecx
call near ptr ?AddPool@CBaseProgram@D3DXShader@@QAEIPBDKII@Z
fldz
push ecx
push ecx
fstp qword ptr [esp]
xor ebx, ebx
push ebx
mov edi, eax
push ebx
push edi
mov ecx, esi
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
fld1
push ecx
push ecx
fstp qword ptr [esp]
push 1
push ebx
push edi
mov ecx, esi
mov dword ptr [esi + 01FCh], eax
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
xor ecx, ecx
cmp dword ptr [esi + 8], ebx
push 014h
mov dword ptr [esi + 0200h], eax
pop edx
jbe short loc_7a5a3b
loc_7a59f7:
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ecx*4]
or dword ptr [eax + 024h], 0FFFFFFFFh
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ecx*4]
mov edi, dword ptr [eax]
cmp edi, dword ptr [esi + 058h]
jne short loc_7a5a35
cmp byte ptr [eax + 050h], 1
jne short loc_7a5a17
mov dword ptr [eax + 018h], edx
loc_7a5a17:
mov eax, dword ptr [esi + 030h]
and eax, 0FFFFh
cmp eax, 0104h
jae short loc_7a5a35
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ecx*4]
cmp byte ptr [eax + 050h], 3
jne short loc_7a5a35
mov dword ptr [eax + 018h], edx
loc_7a5a35:
inc ecx
cmp ecx, dword ptr [esi + 8]
jb short loc_7a59f7
loc_7a5a3b:
xor ecx, ecx
cmp dword ptr [esi + 0Ch], ebx
mov ebp, 0FF000000h
jbe short loc_7a5ab8
loc_7a5a47:
mov eax, dword ptr [esi + 018h]
mov dword ptr [esi + 094h], ecx
mov eax, dword ptr [eax + ecx*4]
mov dword ptr [esi + 098h], eax
mov edx, dword ptr [eax]
and edx, ebp
cmp edx, 040000000h
je short loc_7a5a7d
cmp edx, 044000000h
je short loc_7a5a7d
cmp edx, 048000000h
je short loc_7a5a7d
cmp edx, 04C000000h
jne short loc_7a5aa9
loc_7a5a7d:
xor edx, edx
cmp dword ptr [eax + 0Ch], ebx
jbe short loc_7a5aa9
loc_7a5a84:
mov eax, dword ptr [esi + 098h]
mov eax, dword ptr [eax + 010h]
mov eax, dword ptr [eax + edx*4]
mov edi, dword ptr [esi + 014h]
mov eax, dword ptr [edi + eax*4]
mov dword ptr [eax + 018h], 014h
mov eax, dword ptr [esi + 098h]
inc edx
cmp edx, dword ptr [eax + 0Ch]
jb short loc_7a5a84
loc_7a5aa9:
mov eax, dword ptr [esi + 098h]
inc ecx
mov dword ptr [eax + 024h], ebx
cmp ecx, dword ptr [esi + 0Ch]
jb short loc_7a5a47
loc_7a5ab8:
xor edi, edi
cmp dword ptr [esi + 0Ch], ebx
jbe short loc_7a5b06
loc_7a5abf:
mov eax, dword ptr [esi + 018h]
mov dword ptr [esi + 094h], edi
mov eax, dword ptr [eax + edi*4]
mov dword ptr [esi + 098h], eax
mov eax, dword ptr [eax]
and eax, ebp
cmp eax, 020000000h
je short loc_7a5af1
cmp eax, 021000000h
je short loc_7a5af1
cmp eax, 034000000h
je short loc_7a5b3c
cmp eax, 050000000h
jne short loc_7a5b00
loc_7a5af1:
mov ecx, esi
call near ptr sub_7b0316
loc_7a5af8:
cmp eax, ebx
jl near ptr loc_7a5e4a
loc_7a5b00:
inc edi
cmp edi, dword ptr [esi + 0Ch]
jb short loc_7a5abf
loc_7a5b06:
xor edi, edi
cmp dword ptr [esi + 0Ch], edi
mov ebx, 011000000h
jbe short loc_7a5b5a
loc_7a5b12:
mov eax, dword ptr [esi + 018h]
mov dword ptr [esi + 094h], edi
mov eax, dword ptr [eax + edi*4]
mov dword ptr [esi + 098h], eax
mov eax, dword ptr [eax]
and eax, ebp
cmp eax, 010000000h
je short loc_7a5b45
cmp eax, ebx
jne short loc_7a5b54
mov ecx, esi
call near ptr sub_79d74a
jmp short loc_7a5b4c
loc_7a5b3c:
mov ecx, esi
call near ptr sub_79d402
jmp short loc_7a5af8
loc_7a5b45:
mov ecx, esi
call near ptr sub_79d629
loc_7a5b4c:
test eax, eax
jl near ptr loc_7a5e4a
loc_7a5b54:
inc edi
cmp edi, dword ptr [esi + 0Ch]
jb short loc_7a5b12
loc_7a5b5a:
mov ecx, esi
call near ptr sub_7b00be
xor edi, edi
cmp dword ptr [esi + 0Ch], edi
jbe short loc_7a5be5
loc_7a5b68:
mov eax, dword ptr [esi + 018h]
mov dword ptr [esi + 094h], edi
mov eax, dword ptr [eax + edi*4]
mov dword ptr [esi + 098h], eax
mov eax, dword ptr [eax]
and eax, ebp
cmp eax, ebx
je short loc_7a5bc9
cmp eax, 024000000h
je short loc_7a5ba9
cmp eax, 025000000h
je short loc_7a5ba0
cmp eax, 030000000h
jne short loc_7a5bdf
mov ecx, esi
call near ptr sub_7adfe1
jmp short loc_7a5bd7
loc_7a5ba0:
mov ecx, esi
call near ptr sub_7b18ac
jmp short loc_7a5bd0
loc_7a5ba9:
mov ecx, esi
call near ptr sub_7b1c14
mov ecx, esi
call near ptr sub_7b15ce
push 0
mov ecx, esi
call near ptr sub_7b19fd
mov ecx, esi
call near ptr sub_7b18ac
jmp short loc_7a5bd7
loc_7a5bc9:
mov ecx, esi
call near ptr sub_7b1253
loc_7a5bd0:
mov ecx, esi
call near ptr sub_7b1b7f
loc_7a5bd7:
test eax, eax
jl near ptr loc_7a5e4a
loc_7a5bdf:
inc edi
cmp edi, dword ptr [esi + 0Ch]
jb short loc_7a5b68
loc_7a5be5:
mov ecx, esi
call near ptr sub_7b00be
xor ebx, ebx
xor edi, edi
cmp dword ptr [esi + 0Ch], ebx
jbe short loc_7a5c2e
loc_7a5bf5:
mov eax, dword ptr [esi + 018h]
mov dword ptr [esi + 094h], edi
mov eax, dword ptr [eax + edi*4]
mov dword ptr [esi + 098h], eax
mov eax, dword ptr [eax]
and eax, ebp
cmp eax, 024000000h
je short loc_7a5c19
cmp eax, 025000000h
jne short loc_7a5c28
loc_7a5c19:
mov ecx, esi
call near ptr sub_79f184
cmp eax, ebx
jl near ptr loc_7a5e4a
loc_7a5c28:
inc edi
cmp edi, dword ptr [esi + 0Ch]
jb short loc_7a5bf5
loc_7a5c2e:
mov ecx, esi
call near ptr sub_7b00be
xor edi, edi
cmp dword ptr [esi + 0Ch], ebx
jbe short loc_7a5c80
loc_7a5c3c:
mov eax, dword ptr [esi + 018h]
mov dword ptr [esi + 094h], edi
mov eax, dword ptr [eax + edi*4]
mov dword ptr [esi + 098h], eax
mov eax, dword ptr [eax]
and eax, ebp
cmp eax, 04C000000h
jne short loc_7a5c7a
push 1
mov ecx, esi
call near ptr sub_79e96a
cmp eax, ebx
jl near ptr loc_7a5e4a
push ebx
mov ecx, esi
call near ptr sub_79e96a
cmp eax, ebx
jl near ptr loc_7a5e4a
loc_7a5c7a:
inc edi
cmp edi, dword ptr [esi + 0Ch]
jb short loc_7a5c3c
loc_7a5c80:
mov ecx, esi
call near ptr sub_7b00be
xor edi, edi
cmp dword ptr [esi + 0Ch], ebx
jbe short loc_7a5ce7
loc_7a5c8e:
mov eax, dword ptr [esi + 018h]
mov dword ptr [esi + 094h], edi
mov eax, dword ptr [eax + edi*4]
mov dword ptr [esi + 098h], eax
mov eax, dword ptr [eax]
and eax, ebp
cmp eax, 016000000h
je short loc_7a5cd2
cmp eax, 024000000h
je short loc_7a5cc2
cmp eax, 025000000h
jne short loc_7a5ce1
mov ecx, esi
call near ptr sub_7b23a7
jmp short loc_7a5cd9
loc_7a5cc2:
mov ecx, esi
call near ptr sub_7b207b
mov ecx, esi
call near ptr sub_79ef3f
jmp short loc_7a5cd9
loc_7a5cd2:
mov ecx, esi
call near ptr sub_7b1da3
loc_7a5cd9:
cmp eax, ebx
jl near ptr loc_7a5e4a
loc_7a5ce1:
inc edi
cmp edi, dword ptr [esi + 0Ch]
jb short loc_7a5c8e
loc_7a5ce7:
mov ecx, esi
call near ptr sub_7b00be
xor edi, edi
cmp dword ptr [esi + 0Ch], ebx
jbe short loc_7a5d27
loc_7a5cf5:
mov eax, dword ptr [esi + 018h]
mov dword ptr [esi + 094h], edi
mov eax, dword ptr [eax + edi*4]
mov dword ptr [esi + 098h], eax
mov eax, dword ptr [eax]
and eax, ebp
cmp eax, 0F5000000h
jne short loc_7a5d21
mov ecx, esi
call near ptr sub_7b1f01
cmp eax, ebx
jl near ptr loc_7a5e4a
loc_7a5d21:
inc edi
cmp edi, dword ptr [esi + 0Ch]
jb short loc_7a5cf5
loc_7a5d27:
mov ebp, dword ptr [esi + 0Ch]
xor edi, edi
cmp ebp, ebx
jbe short loc_7a5d56
loc_7a5d30:
mov eax, dword ptr [esi + 018h]
mov dword ptr [esi + 094h], edi
mov eax, dword ptr [eax + edi*4]
mov ecx, esi
mov dword ptr [esi + 098h], eax
call near ptr sub_79e3be
cmp eax, ebx
jl near ptr loc_7a5e4a
inc edi
cmp edi, ebp
jb short loc_7a5d30
loc_7a5d56:
mov ecx, esi
call near ptr sub_79edb5
cmp eax, ebx
jl near ptr loc_7a5e4a
mov ecx, esi
call near ptr sub_79dd0a
cmp eax, ebx
jl near ptr loc_7a5e4a
mov ecx, esi
call near ptr sub_7a0301
cmp eax, ebx
jl near ptr loc_7a5e4a
lea edi, [esi + 0140h]
cmp dword ptr [edi], ebx
je short loc_7a5dc4
mov ecx, esi
call near ptr sub_79db62
cmp eax, ebx
jl near ptr loc_7a5e4a
cmp dword ptr [edi], ebx
je short loc_7a5dc4
mov eax, dword ptr [esi + 030h]
mov edi, 0FFFFh
and eax, edi
mov ebp, 0104h
cmp eax, ebp
je short loc_7a5dce
mov ecx, esi
call near ptr sub_7a5345
cmp eax, ebx
jl near ptr loc_7a5e4a
jmp short loc_7a5dce
loc_7a5dc4:
mov ebp, 0104h
mov edi, 0FFFFh
loc_7a5dce:
cmp dword ptr [esi + 0144h], ebx
je short loc_7a5df5
mov eax, dword ptr [esi + 030h]
and eax, edi
cmp eax, ebp
je short loc_7a5df5
mov ecx, esi
call near ptr sub_79e025
cmp eax, ebx
jl short loc_7a5e4a
mov ecx, esi
call near ptr sub_7a4be2
cmp eax, ebx
jl short loc_7a5e4a
loc_7a5df5:
mov ecx, esi
call near ptr sub_7a17e5
cmp eax, ebx
jl short loc_7a5e4a
mov ecx, esi
call near ptr sub_7a0c35
cmp eax, ebx
jl short loc_7a5e4a
push dword ptr [esi + 0138h]
mov ecx, esi
push ebx
push dword ptr [esi + 0144h]
call near ptr sub_7a45c9
cmp eax, ebx
jl short loc_7a5e4a
mov ecx, esi
call near ptr sub_79d941
cmp eax, ebx
jl short loc_7a5e4a
cmp dword ptr [esi + 0144h], ebx
je short loc_7a5e48
mov eax, dword ptr [esi + 030h]
and eax, edi
cmp eax, ebp
je short loc_7a5e48
call near ptr sub_79d329
cmp eax, ebx
jl short loc_7a5e4a
loc_7a5e48:
xor eax, eax
loc_7a5e4a:
pop edi
pop esi
pop ebp
pop ebx
ret
.text ends
end
