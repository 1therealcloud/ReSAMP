.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern ?AddPool@CBaseProgram@D3DXShader@@QAEIPBDKII@Z:near
extern _Znwj:near
extern aC_3:byte
extern sub_784bd1:near
extern sub_7851ab:near
extern sub_785202:near
extern sub_7854e4:near
extern sub_7a7d8b:near
public sub_7a7e55
public loc_7a7e74
public loc_7a7ec1
public loc_7a7ee3
public loc_7a7f08
public loc_7a7f13
public loc_7a7f24
public loc_7a7f46
public loc_7a7f76
public loc_7a7f7d
public loc_7a7f7f
public loc_7a7f96
public loc_7a7fa5
public loc_7a7fad
public loc_7a7fc0
public loc_7a7fe2
public loc_7a7ffb
public loc_7a8027
public loc_7a802b
public loc_7a803c
public loc_7a80bf
public loc_7a80d7
public loc_7a80db
public loc_7a8127
public loc_7a8189
public loc_7a81b6
public loc_7a81c1
public loc_7a81c7
public loc_7a81ce
public loc_7a8221
public loc_7a8223
public loc_7a8231
public loc_7a8249
public loc_7a824c
public loc_7a8253
public loc_7a825d
public loc_7a829b
public loc_7a82ff
public loc_7a830b
public loc_7a830e
public loc_7a8318
public loc_7a8326
public loc_7a832a
.text segment byte public use32 'CODE'
sub_7a7e55:
push ebp
mov ebp, esp
sub esp, 078h
push ebx
mov ebx, ecx
mov eax, dword ptr [ebx + 098h]
cmp dword ptr [eax], 030000002h
je short loc_7a7e74
xor eax, eax
inc eax
jmp near ptr loc_7a832a
loc_7a7e74:
mov eax, dword ptr [eax + 010h]
mov ecx, dword ptr [eax]
mov eax, dword ptr [ebx + 014h]
mov eax, dword ptr [eax + ecx*4]
mov edx, dword ptr [ebx + 018h]
and dword ptr [ebp - 4], 0
and dword ptr [ebp - 010h], 0
mov dword ptr [ebp - 028h], ecx
mov ecx, dword ptr [eax + 038h]
mov edx, dword ptr [edx + ecx*4]
push esi
mov dword ptr [ebp - 01Ch], edx
mov edx, dword ptr [edx]
mov esi, edx
and esi, 0FF000000h
cmp esi, 024000000h
push edi
jne near ptr loc_7a81ce
mov esi, dword ptr [eax + 034h]
cmp esi, dword ptr [ebx + 094h]
jbe short loc_7a7ec1
cmp esi, ecx
jb near ptr loc_7a81ce
loc_7a7ec1:
cmp ecx, dword ptr [eax + 03Ch]
jne near ptr loc_7a81ce
mov edi, dword ptr [ebp - 01Ch]
xor esi, esi
and edx, 0FFFFFFh
cmp dword ptr [edi + 4], esi
mov dword ptr [ebp - 024h], edx
mov dword ptr [ebp - 018h], esi
jbe short loc_7a7f24
mov ecx, dword ptr [edi + 8]
loc_7a7ee3:
mov edx, dword ptr [ecx]
mov eax, dword ptr [ebx + 014h]
mov eax, dword ptr [eax + edx*4]
mov edx, dword ptr [ebx + 060h]
cmp edx, dword ptr [eax]
jne short loc_7a7f13
mov edx, dword ptr [eax + 034h]
mov esi, dword ptr [ebx + 094h]
cmp edx, esi
jbe short loc_7a7f08
cmp edx, dword ptr [eax + 038h]
jb near ptr loc_7a81ce
loc_7a7f08:
cmp dword ptr [eax + 02Ch], esi
ja near ptr loc_7a81ce
xor esi, esi
loc_7a7f13:
inc dword ptr [ebp - 018h]
mov eax, dword ptr [ebp - 018h]
add ecx, 4
cmp eax, dword ptr [edi + 4]
jb short loc_7a7ee3
mov edx, dword ptr [ebp - 024h]
loc_7a7f24:
cmp edx, esi
mov dword ptr [ebp - 8], esi
mov dword ptr [ebp - 0Ch], esi
mov dword ptr [ebp - 014h], esi
jbe short loc_7a7fa5
mov eax, dword ptr [edi + 8]
lea ecx, [eax + edx*4]
mov dword ptr [ebp - 018h], ecx
mov ecx, dword ptr [edi + 010h]
lea esi, [ebp + edx*4 - 06Ch]
sub ecx, eax
mov dword ptr [ebp - 020h], edx
loc_7a7f46:
mov edx, dword ptr [ebp - 028h]
cmp dword ptr [eax], edx
je short loc_7a7f76
mov edi, dword ptr [ebp - 018h]
cmp dword ptr [edi], edx
je short loc_7a7f7d
mov edi, dword ptr [ebp - 014h]
mov edx, dword ptr [ecx + eax*1]
shl edi, 2
inc dword ptr [ebp - 014h]
mov dword ptr [ebp + edi*1 - 078h], edx
mov edx, dword ptr [eax]
mov dword ptr [ebp + edi*1 - 058h], edx
mov edx, dword ptr [ebp - 018h]
mov edx, dword ptr [edx]
mov dword ptr [esi], edx
add esi, 4
jmp short loc_7a7f96
loc_7a7f76:
mov edx, dword ptr [ebp - 018h]
mov edx, dword ptr [edx]
jmp short loc_7a7f7f
loc_7a7f7d:
mov edx, dword ptr [eax]
loc_7a7f7f:
mov edi, dword ptr [ebp - 8]
inc dword ptr [ebp - 8]
mov dword ptr [ebp + edi*4 - 038h], edx
mov edi, dword ptr [ebp - 0Ch]
mov edx, dword ptr [ecx + eax*1]
inc dword ptr [ebp - 0Ch]
mov dword ptr [ebp + edi*4 - 048h], edx
loc_7a7f96:
add dword ptr [ebp - 018h], 4
add eax, 4
dec dword ptr [ebp - 020h]
jne short loc_7a7f46
mov edi, dword ptr [ebp - 01Ch]
loc_7a7fa5:
xor eax, eax
inc eax
cmp dword ptr [ebp - 8], eax
jbe short loc_7a7fc0
loc_7a7fad:
mov ecx, dword ptr [ebp + eax*4 - 038h]
cmp ecx, dword ptr [ebp - 038h]
jne near ptr loc_7a81ce
inc eax
cmp eax, dword ptr [ebp - 8]
jb short loc_7a7fad
loc_7a7fc0:
mov eax, dword ptr [ebp - 038h]
mov ecx, dword ptr [ebx + 014h]
mov esi, dword ptr [ecx + eax*4]
mov eax, dword ptr [ebx + 094h]
cmp dword ptr [esi + 02Ch], eax
mov dword ptr [ebp - 020h], esi
jb near ptr loc_7a81ce
xor edx, edx
cmp dword ptr [ebp - 0Ch], edx
jbe short loc_7a7ffb
loc_7a7fe2:
mov esi, dword ptr [ebp + edx*4 - 048h]
mov esi, dword ptr [ecx + esi*4]
cmp dword ptr [esi + 030h], eax
mov dword ptr [ebp - 020h], esi
ja near ptr loc_7a81ce
inc edx
cmp edx, dword ptr [ebp - 0Ch]
jb short loc_7a7fe2
loc_7a7ffb:
mov eax, dword ptr [ebp - 014h]
cmp eax, dword ptr [ebp - 024h]
je near ptr loc_7a81ce
test eax, eax
je near ptr loc_7a80bf
push 038h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7a8027
mov ecx, eax
call near ptr sub_7851ab
mov dword ptr [ebp - 010h], eax
jmp short loc_7a802b
loc_7a8027:
and dword ptr [ebp - 010h], 0
loc_7a802b:
mov ecx, dword ptr [ebp - 010h]
test ecx, ecx
jne short loc_7a803c
mov esi, 08007000Eh
jmp near ptr loc_7a8326
loc_7a803c:
mov eax, dword ptr [ebp - 014h]
push 0
push eax
lea edx, [eax + eax*1]
and eax, 0FFFFFFh
push edx
or eax, 024000000h
push eax
call near ptr sub_785202
mov esi, eax
test esi, esi
jl near ptr loc_7a8318
mov ecx, dword ptr [ebp - 010h]
push edi
call near ptr sub_7854e4
mov esi, eax
test esi, esi
jl near ptr loc_7a8318
mov ecx, dword ptr [ebp - 014h]
mov eax, dword ptr [ebp - 010h]
mov edi, dword ptr [eax + 8]
shl ecx, 2
mov dword ptr [ebp - 024h], ecx
mov edx, ecx
shr ecx, 2
lea esi, [ebp - 058h]
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov edi, dword ptr [eax + 8]
mov ecx, edx
add edi, ecx
shr ecx, 2
lea esi, [ebp - 068h]
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov edi, dword ptr [eax + 010h]
mov ecx, edx
mov eax, ecx
shr ecx, 2
lea esi, [ebp - 078h]
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
loc_7a80bf:
push 038h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7a80d7
mov ecx, eax
call near ptr sub_7851ab
mov dword ptr [ebp - 4], eax
jmp short loc_7a80db
loc_7a80d7:
and dword ptr [ebp - 4], 0
loc_7a80db:
mov edi, dword ptr [ebp - 4]
test edi, edi
je near ptr loc_7a8253
push 0
push dword ptr [ebp - 0Ch]
mov ecx, edi
push 6
push 0FA000002h
call near ptr sub_785202
mov esi, eax
test esi, esi
jl near ptr loc_7a830e
push dword ptr [ebx + 098h]
mov ecx, edi
call near ptr sub_7854e4
mov esi, eax
test esi, esi
jl near ptr loc_7a830e
mov ecx, dword ptr [ebp - 0Ch]
mov edi, dword ptr [edi + 010h]
lea esi, [ebp - 048h]
rep movsd
xor eax, eax
loc_7a8127:
mov ecx, dword ptr [ebx + 098h]
mov ecx, dword ptr [ecx + 8]
mov edx, dword ptr [ebp - 4]
mov ecx, dword ptr [eax + ecx*1]
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + edx*1], ecx
add eax, 4
cmp eax, 010h
jb short loc_7a8127
mov eax, dword ptr [ebp - 4]
mov edx, dword ptr [eax + 8]
mov ecx, dword ptr [ebp - 038h]
mov dword ptr [edx + 010h], ecx
mov edx, dword ptr [eax + 8]
mov dword ptr [edx + 014h], ecx
mov edx, dword ptr [ebx]
push 0
push eax
mov ecx, ebx
call dword ptr [edx + 024h]
test eax, eax
jne short loc_7a81ce
push dword ptr [ebp - 4]
mov ecx, ebx
call near ptr sub_7a7d8b
test eax, eax
jne short loc_7a81ce
mov eax, dword ptr [ebx + 094h]
mov ecx, dword ptr [ebx + 018h]
mov ecx, dword ptr [ecx + eax*4]
test ecx, ecx
je short loc_7a8189
push 1
call near ptr sub_784bd1
loc_7a8189:
mov edi, dword ptr [ebp - 010h]
test edi, edi
mov eax, dword ptr [ebx + 094h]
mov ecx, dword ptr [ebx + 018h]
mov edx, dword ptr [ebp - 4]
mov dword ptr [ecx + eax*4], edx
je short loc_7a81c1
mov esi, dword ptr [ebp - 020h]
mov eax, dword ptr [esi + 038h]
mov ecx, dword ptr [ebx + 018h]
mov ecx, dword ptr [ecx + eax*4]
test ecx, ecx
je short loc_7a81b6
push 1
call near ptr sub_784bd1
loc_7a81b6:
mov eax, dword ptr [esi + 038h]
mov ecx, dword ptr [ebx + 018h]
mov dword ptr [ecx + eax*4], edi
jmp short loc_7a81c7
loc_7a81c1:
mov eax, dword ptr [ebp - 01Ch]
and dword ptr [eax], 0
loc_7a81c7:
xor esi, esi
jmp near ptr loc_7a8326
loc_7a81ce:
cmp dword ptr [ebx + 0134h], -1
jne short loc_7a8221
push 4
push 1
push 0189h
push offset aC_3
mov ecx, ebx
call near ptr ?AddPool@CBaseProgram@D3DXShader@@QAEIPBDKII@Z
fldz
push ecx
push ecx
fstp qword ptr [esp]
xor edi, edi
push edi
mov esi, eax
push edi
push esi
mov ecx, ebx
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
fld1
push ecx
push ecx
fstp qword ptr [esp]
push 1
push edi
push esi
mov ecx, ebx
mov dword ptr [ebx + 0134h], eax
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov dword ptr [ebx + 0138h], eax
jmp short loc_7a8223
loc_7a8221:
xor edi, edi
loc_7a8223:
mov ecx, dword ptr [ebp - 4]
cmp ecx, edi
je short loc_7a8231
push 1
call near ptr sub_784bd1
loc_7a8231:
push 038h
call near ptr _Znwj
cmp eax, edi
pop ecx
je short loc_7a8249
mov ecx, eax
call near ptr sub_7851ab
mov dword ptr [ebp - 4], eax
jmp short loc_7a824c
loc_7a8249:
mov dword ptr [ebp - 4], edi
loc_7a824c:
mov ecx, dword ptr [ebp - 4]
cmp ecx, edi
jne short loc_7a825d
loc_7a8253:
mov esi, 08007000Eh
jmp near ptr loc_7a8318
loc_7a825d:
push edi
push 1
push 6
push 0FA000002h
call near ptr sub_785202
mov esi, eax
cmp esi, edi
jl near ptr loc_7a830e
push dword ptr [ebx + 098h]
mov ecx, dword ptr [ebp - 4]
call near ptr sub_7854e4
mov esi, eax
cmp esi, edi
jl near ptr loc_7a830e
mov esi, dword ptr [ebp - 4]
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [ebp - 028h]
mov dword ptr [eax], ecx
xor eax, eax
loc_7a829b:
mov ecx, dword ptr [ebx + 098h]
mov ecx, dword ptr [ecx + 8]
mov ecx, dword ptr [eax + ecx*1]
mov edx, dword ptr [esi + 8]
mov dword ptr [eax + edx*1], ecx
add eax, 4
cmp eax, 010h
jb short loc_7a829b
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [ebx + 0134h]
mov dword ptr [eax + 010h], ecx
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [ebx + 0134h]
mov dword ptr [eax + 014h], ecx
mov eax, dword ptr [ebx]
push edi
push esi
mov ecx, ebx
call dword ptr [eax + 024h]
test eax, eax
jne short loc_7a830b
push esi
mov ecx, ebx
call near ptr sub_7a7d8b
test eax, eax
jne short loc_7a830b
mov ecx, dword ptr [ebx + 018h]
lea edi, [ebx + 094h]
mov eax, dword ptr [edi]
mov ecx, dword ptr [ecx + eax*4]
test ecx, ecx
je short loc_7a82ff
push 1
call near ptr sub_784bd1
loc_7a82ff:
mov eax, dword ptr [edi]
mov ecx, dword ptr [ebx + 018h]
mov dword ptr [ecx + eax*4], esi
xor esi, esi
jmp short loc_7a8318
loc_7a830b:
xor esi, esi
inc esi
loc_7a830e:
mov ecx, dword ptr [ebp - 4]
push 1
call near ptr sub_784bd1
loc_7a8318:
mov ecx, dword ptr [ebp - 010h]
test ecx, ecx
je short loc_7a8326
push 1
call near ptr sub_784bd1
loc_7a8326:
pop edi
mov eax, esi
pop esi
loc_7a832a:
pop ebx
leave
ret
.text ends
end
