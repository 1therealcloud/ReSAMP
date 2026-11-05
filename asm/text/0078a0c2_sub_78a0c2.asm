.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern ?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z:near
extern ?IsMOV@CInstruction@D3DXShader@@QAEHXZ:near
extern _ZdlPv:near
extern _Znwj:near
extern sub_7854e4:near
extern sub_785847:near
extern sub_7858e9:near
extern sub_78937f:near
extern sub_789901:near
public sub_78a0c2
public loc_78a0e3
public loc_78a11d
public loc_78a120
public loc_78a157
public loc_78a177
public loc_78a17d
public loc_78a198
public loc_78a19c
public loc_78a1ad
public loc_78a1b0
public loc_78a1d7
public loc_78a207
public loc_78a243
public loc_78a25b
public loc_78a25e
public loc_78a282
public loc_78a299
public loc_78a2a5
public loc_78a2b9
public loc_78a2bf
public loc_78a2d8
public loc_78a2e5
public loc_78a312
public loc_78a326
.text segment byte public use32 'CODE'
sub_78a0c2:
push ebp
mov ebp, esp
sub esp, 024h
push ebx
push esi
xor ebx, ebx
push edi
mov esi, ecx
mov dword ptr [ebp - 010h], ebx
call near ptr sub_78937f
cmp dword ptr [esi + 8], ebx
mov dword ptr [ebp - 4], ebx
jbe near ptr loc_78a198
loc_78a0e3:
mov eax, dword ptr [esi + 014h]
mov edi, dword ptr [eax + ebx*4]
mov eax, dword ptr [edi]
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [ecx + eax*4]
test byte ptr [eax + 4], 010h
je short loc_78a11d
push ecx
fldz
push ecx
fstp qword ptr [esp]
push 0
push 0
push dword ptr [esi + 060h]
mov ecx, esi
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
cmp eax, -1
mov dword ptr [edi + 01Ch], eax
je near ptr loc_78a326
inc dword ptr [ebp - 4]
jmp short loc_78a120
loc_78a11d:
mov dword ptr [edi + 01Ch], ebx
loc_78a120:
inc ebx
cmp ebx, dword ptr [esi + 8]
jb short loc_78a0e3
cmp dword ptr [ebp - 4], 0
je short loc_78a198
mov ecx, esi
call near ptr sub_789901
mov eax, dword ptr [ebp - 4]
shl eax, 2
push eax
call near ptr _Znwj
xor edi, edi
cmp eax, edi
pop ecx
mov dword ptr [ebp - 010h], eax
je near ptr loc_78a326
xor eax, eax
cmp dword ptr [esi + 8], edi
mov dword ptr [ebp - 4], edi
jbe short loc_78a17d
loc_78a157:
mov ecx, dword ptr [esi + 014h]
mov ecx, dword ptr [ecx + eax*4]
mov ecx, dword ptr [ecx]
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [edx + ecx*4]
test byte ptr [ecx + 4], 010h
je short loc_78a177
mov edx, dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 010h]
inc dword ptr [ebp - 4]
mov dword ptr [ecx + edx*4], eax
loc_78a177:
inc eax
cmp eax, dword ptr [esi + 8]
jb short loc_78a157
loc_78a17d:
push esi
push dword ptr [ebp - 4]
push dword ptr [ebp - 010h]
push offset sub_785847
call near ptr sub_7858e9
xor edx, edx
cmp dword ptr [ebp - 4], edi
mov dword ptr [ebp - 014h], edx
ja short loc_78a1b0
loc_78a198:
and dword ptr [ebp - 018h], 0
loc_78a19c:
push dword ptr [ebp - 010h]
call near ptr _ZdlPv
mov eax, dword ptr [ebp - 018h]
pop ecx
pop edi
pop esi
pop ebx
leave
ret
loc_78a1ad:
mov edx, dword ptr [ebp - 014h]
loc_78a1b0:
mov eax, dword ptr [ebp - 010h]
lea edi, [eax + edx*4]
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [edi]
mov ecx, dword ptr [eax + ecx*4]
inc edx
cmp edx, dword ptr [ebp - 4]
mov dword ptr [ebp - 024h], edi
mov dword ptr [ebp - 0Ch], 1
jae short loc_78a207
mov dword ptr [ebp - 8], edx
lea edx, [edi + 4]
mov dword ptr [ebp - 018h], edx
loc_78a1d7:
mov edx, dword ptr [ebp - 018h]
mov edx, dword ptr [edx]
mov edx, dword ptr [eax + edx*4]
mov ebx, dword ptr [ecx]
cmp ebx, dword ptr [edx]
jne short loc_78a207
mov ebx, dword ptr [ecx + 4]
cmp ebx, dword ptr [edx + 4]
jne short loc_78a207
mov ebx, dword ptr [ecx + 8]
cmp ebx, dword ptr [edx + 8]
jne short loc_78a207
inc dword ptr [ebp - 0Ch]
inc dword ptr [ebp - 8]
mov edx, dword ptr [ebp - 8]
add dword ptr [ebp - 018h], 4
cmp edx, dword ptr [ebp - 4]
jb short loc_78a1d7
loc_78a207:
mov eax, dword ptr [ebp - 0Ch]
push -1
and eax, 0FFFFFFh
push -1
or eax, 010000000h
push eax
mov ecx, esi
call near ptr ?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z
cmp eax, -1
je near ptr loc_78a326
mov ecx, dword ptr [esi + 018h]
mov ecx, dword ptr [ecx + eax*4]
and dword ptr [ebp - 8], 0
cmp dword ptr [ebp - 0Ch], 0
mov dword ptr [ebp - 020h], ecx
jbe near ptr loc_78a2d8
mov dword ptr [ebp - 01Ch], edi
loc_78a243:
mov eax, dword ptr [ebp - 01Ch]
mov eax, dword ptr [eax]
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [edx + eax*4]
mov ebx, dword ptr [eax + 01Ch]
mov eax, dword ptr [eax + 02Ch]
cmp eax, -1
je short loc_78a2bf
jmp short loc_78a25e
loc_78a25b:
mov ecx, dword ptr [ebp - 020h]
loc_78a25e:
mov edx, dword ptr [esi + 018h]
mov edi, dword ptr [edx + eax*4]
mov eax, dword ptr [edi + 034h]
test eax, eax
je short loc_78a282
cmp dword ptr [eax + 4], 0Ch
jne short loc_78a282
push edi
call near ptr sub_7854e4
test eax, eax
mov dword ptr [ebp - 018h], eax
jl near ptr loc_78a19c
loc_78a282:
mov ecx, edi
call near ptr ?IsMOV@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je short loc_78a2b9
mov edx, dword ptr [edi + 0Ch]
xor eax, eax
test edx, edx
jbe short loc_78a2a5
mov ecx, dword ptr [edi + 010h]
loc_78a299:
cmp ebx, dword ptr [ecx]
je short loc_78a2a5
inc eax
add ecx, 4
cmp eax, edx
jb short loc_78a299
loc_78a2a5:
mov ecx, dword ptr [edi + 8]
mov ebx, dword ptr [ecx + eax*4]
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ebx*4]
mov eax, dword ptr [eax + 02Ch]
cmp eax, -1
jne short loc_78a25b
loc_78a2b9:
mov ecx, dword ptr [ebp - 020h]
mov edi, dword ptr [ebp - 024h]
loc_78a2bf:
cmp dword ptr [ecx + 034h], 0
jne short loc_78a2d8
inc dword ptr [ebp - 8]
mov eax, dword ptr [ebp - 8]
add dword ptr [ebp - 01Ch], 4
cmp eax, dword ptr [ebp - 0Ch]
jb near ptr loc_78a243
loc_78a2d8:
mov edx, dword ptr [ebp - 0Ch]
and dword ptr [ebp - 8], 0
test edx, edx
jbe short loc_78a312
mov eax, edi
loc_78a2e5:
mov edi, dword ptr [eax]
mov ebx, dword ptr [esi + 014h]
mov edi, dword ptr [ebx + edi*4]
mov edx, dword ptr [ebp - 8]
mov ebx, dword ptr [ecx + 8]
mov edi, dword ptr [edi + 01Ch]
shl edx, 2
inc dword ptr [ebp - 8]
mov dword ptr [edx + ebx*1], edi
mov ebx, dword ptr [eax]
mov edi, dword ptr [ecx + 010h]
mov dword ptr [edx + edi*1], ebx
mov edx, dword ptr [ebp - 0Ch]
add eax, 4
cmp dword ptr [ebp - 8], edx
jb short loc_78a2e5
loc_78a312:
add dword ptr [ebp - 014h], edx
mov eax, dword ptr [ebp - 014h]
cmp eax, dword ptr [ebp - 4]
jb near ptr loc_78a1ad
jmp near ptr loc_78a198
loc_78a326:
mov dword ptr [ebp - 018h], 08007000Eh
jmp near ptr loc_78a19c
.text ends
end
