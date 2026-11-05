.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern ?AddPool@CBaseProgram@D3DXShader@@QAEIPBDKII@Z:near
extern aC_3:byte
extern sub_7a7e55:near
extern sub_7adc15:near
extern sub_7adfe1:near
extern sub_7ae601:near
extern sub_7aeb06:near
extern sub_7b00be:near
extern sub_7b0316:near
extern sub_7b1253:near
extern sub_7b1277:near
extern sub_7b1da3:near
extern sub_7b1f01:near
extern sub_7b207b:near
extern sub_7b23a7:near
public sub_7a8a88
public loc_7a8aac
public loc_7a8af6
public loc_7a8aff
public loc_7a8b08
public loc_7a8b11
public loc_7a8b1a
public loc_7a8b2f
public loc_7a8b34
public loc_7a8b4b
public loc_7a8b54
public loc_7a8b5b
public loc_7a8b5d
public loc_7a8b65
public loc_7a8b8c
public loc_7a8bde
public loc_7a8be8
public loc_7a8c00
public loc_7a8c2c
public loc_7a8c35
public loc_7a8c3c
public loc_7a8c46
public loc_7a8c4c
public loc_7a8c53
public loc_7a8ca4
public loc_7a8cb4
public loc_7a8cbf
public loc_7a8cc6
public loc_7a8cc8
public loc_7a8ccc
public loc_7a8cd2
public loc_7a8ce2
public loc_7a8d11
public loc_7a8d17
.text segment byte public use32 'CODE'
sub_7a8a88:
push ecx
push ebx
mov ebx, dword ptr [esp + 4]
push ebp
push esi
mov esi, ecx
or dword ptr [esi + 0134h], 0FFFFFFFFh
or dword ptr [esi + 0138h], 0FFFFFFFFh
push edi
xor edi, edi
cmp dword ptr [esi + 0Ch], edi
jbe near ptr loc_7a8be8
loc_7a8aac:
test byte ptr [esi + 034h], 8
mov eax, dword ptr [esi + 018h]
mov dword ptr [esi + 094h], edi
mov eax, dword ptr [eax + edi*4]
mov dword ptr [esi + 098h], eax
jne near ptr loc_7a8b65
mov eax, dword ptr [eax]
and eax, 0FF000000h
mov ecx, 024000000h
cmp eax, ecx
ja short loc_7a8b1a
je short loc_7a8b11
cmp eax, 011000000h
je short loc_7a8b08
cmp eax, 016000000h
je short loc_7a8aff
cmp eax, 020000000h
je short loc_7a8af6
cmp eax, 021000000h
jne short loc_7a8b2f
loc_7a8af6:
mov ecx, esi
call near ptr sub_7b0316
jmp short loc_7a8b5b
loc_7a8aff:
mov ecx, esi
call near ptr sub_7b1da3
jmp short loc_7a8b5b
loc_7a8b08:
mov ecx, esi
call near ptr sub_7b1253
jmp short loc_7a8b5b
loc_7a8b11:
mov ecx, esi
call near ptr sub_7b207b
jmp short loc_7a8b5b
loc_7a8b1a:
cmp eax, 025000000h
je short loc_7a8b54
cmp eax, 030000000h
je short loc_7a8b4b
cmp eax, 050000000h
je short loc_7a8b34
loc_7a8b2f:
xor ebx, ebx
inc ebx
jmp short loc_7a8b65
loc_7a8b34:
mov ecx, esi
call near ptr sub_7b0316
mov ebx, eax
cmp ebx, 1
jne short loc_7a8b5d
mov ecx, esi
call near ptr sub_7ae601
jmp short loc_7a8b5b
loc_7a8b4b:
mov ecx, esi
call near ptr sub_7a7e55
jmp short loc_7a8b5b
loc_7a8b54:
mov ecx, esi
call near ptr sub_7b23a7
loc_7a8b5b:
mov ebx, eax
loc_7a8b5d:
test ebx, ebx
jl near ptr loc_7a8d17
loc_7a8b65:
mov eax, dword ptr [esi + 018h]
mov dword ptr [esi + 094h], edi
mov eax, dword ptr [eax + edi*4]
mov dword ptr [esi + 098h], eax
mov eax, dword ptr [eax]
and eax, 0FF000000h
cmp eax, 023000000h
je short loc_7a8b8c
cmp eax, 022000000h
jne short loc_7a8bde
loc_7a8b8c:
cmp dword ptr [esi + 0134h], -1
jne short loc_7a8bde
push 4
push 1
push 0189h
push offset aC_3
mov ecx, esi
call near ptr ?AddPool@CBaseProgram@D3DXShader@@QAEIPBDKII@Z
fldz
push ecx
push ecx
fstp qword ptr [esp]
push 0
mov ebp, eax
push 0
push ebp
mov ecx, esi
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
fld1
push ecx
push ecx
fstp qword ptr [esp]
push 1
push 0
push ebp
mov ecx, esi
mov dword ptr [esi + 0134h], eax
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov dword ptr [esi + 0138h], eax
loc_7a8bde:
inc edi
cmp edi, dword ptr [esi + 0Ch]
jb near ptr loc_7a8aac
loc_7a8be8:
mov ecx, esi
call near ptr sub_7b00be
test byte ptr [esi + 034h], 8
jne near ptr loc_7a8cd2
xor edi, edi
cmp dword ptr [esi + 0Ch], edi
jbe short loc_7a8c4c
loc_7a8c00:
mov eax, dword ptr [esi + 018h]
mov dword ptr [esi + 094h], edi
mov eax, dword ptr [eax + edi*4]
mov dword ptr [esi + 098h], eax
mov eax, dword ptr [eax]
and eax, 0FF000000h
cmp eax, 024000000h
je short loc_7a8c35
cmp eax, 050000000h
je short loc_7a8c2c
xor ebx, ebx
inc ebx
jmp short loc_7a8c46
loc_7a8c2c:
mov ecx, esi
call near ptr sub_7adc15
jmp short loc_7a8c3c
loc_7a8c35:
mov ecx, esi
call near ptr sub_7b1277
loc_7a8c3c:
mov ebx, eax
test ebx, ebx
jl near ptr loc_7a8d17
loc_7a8c46:
inc edi
cmp edi, dword ptr [esi + 0Ch]
jb short loc_7a8c00
loc_7a8c4c:
xor edi, edi
cmp dword ptr [esi + 0Ch], edi
jbe short loc_7a8cd2
loc_7a8c53:
mov eax, dword ptr [esi + 018h]
mov dword ptr [esi + 094h], edi
mov eax, dword ptr [eax + edi*4]
mov dword ptr [esi + 098h], eax
mov ecx, dword ptr [eax]
mov eax, ecx
and eax, 0FF000000h
cmp eax, 012000000h
je short loc_7a8cbf
cmp eax, 014000000h
je short loc_7a8cbf
cmp eax, 015000000h
je short loc_7a8cbf
cmp eax, 030000000h
je short loc_7a8cb4
cmp eax, 0F3000000h
je short loc_7a8cbf
cmp eax, 0F4000000h
je short loc_7a8cbf
cmp eax, 0F5000000h
je short loc_7a8ca4
xor ebx, ebx
inc ebx
jmp short loc_7a8ccc
loc_7a8ca4:
mov ecx, esi
call near ptr sub_7b1f01
mov ecx, esi
call near ptr sub_7aeb06
jmp short loc_7a8cc6
loc_7a8cb4:
and ecx, 0FFFFFFh
cmp ecx, 2
jbe short loc_7a8cc8
loc_7a8cbf:
mov ecx, esi
call near ptr sub_7adfe1
loc_7a8cc6:
mov ebx, eax
loc_7a8cc8:
test ebx, ebx
jl short loc_7a8d17
loc_7a8ccc:
inc edi
cmp edi, dword ptr [esi + 0Ch]
jb short loc_7a8c53
loc_7a8cd2:
mov ecx, esi
call near ptr sub_7b00be
xor ebx, ebx
xor eax, eax
cmp dword ptr [esi + 8], ebx
jbe short loc_7a8d17
loc_7a8ce2:
mov ecx, dword ptr [esi + 014h]
mov ecx, dword ptr [ecx + eax*4]
cmp dword ptr [ecx + 038h], -1
jne short loc_7a8d11
mov edx, dword ptr [ecx]
mov edi, dword ptr [esi + 010h]
mov edx, dword ptr [edi + edx*4]
test byte ptr [edx + 4], 080h
je short loc_7a8d11
cmp dword ptr [esi + 0138h], eax
je short loc_7a8d11
cmp dword ptr [esi + 0134h], eax
je short loc_7a8d11
mov edx, dword ptr [esi + 04Ch]
mov dword ptr [ecx], edx
loc_7a8d11:
inc eax
cmp eax, dword ptr [esi + 8]
jb short loc_7a8ce2
loc_7a8d17:
pop edi
pop esi
pop ebp
mov eax, ebx
pop ebx
pop ecx
ret
.text ends
end
