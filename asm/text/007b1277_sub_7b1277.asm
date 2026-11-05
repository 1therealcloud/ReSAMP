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
extern sub_7ad316:near
extern sub_7ae34d:near
extern unk_86f990:byte
extern unk_881d78:byte
extern unk_881dd8:byte
extern unk_881e38:byte
extern unk_881e98:byte
public sub_7b1277
public loc_7b1373
public loc_7b1379
public loc_7b1392
public loc_7b13e5
public loc_7b13f8
public loc_7b1412
public loc_7b1417
public loc_7b1449
public loc_7b146d
public loc_7b149e
public loc_7b14a8
public loc_7b14b0
public loc_7b14c0
public loc_7b14d7
public loc_7b14d9
public loc_7b14ec
public loc_7b1500
public loc_7b1505
public loc_7b154f
public loc_7b15a4
public loc_7b15b5
public loc_7b15b9
public loc_7b15c6
public loc_7b15c9
.text segment byte public use32 'CODE'
sub_7b1277:
push ebp
mov ebp, esp
sub esp, 0104h
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 098h]
mov ebx, dword ptr [eax]
push edi
and ebx, 0FFFFFFh
push ebx
lea ecx, [ebp - 024h]
push ecx
lea ecx, [ebp - 0104h]
push ecx
lea ecx, [ebp - 010h]
push ecx
lea ecx, [ebp - 064h]
push ecx
xor edi, edi
push offset unk_881d78
push eax
mov ecx, esi
mov dword ptr [ebp - 010h], edi
mov dword ptr [ebp - 024h], edi
mov dword ptr [ebp - 020h], 1
mov dword ptr [ebp - 01Ch], 2
mov dword ptr [ebp - 018h], 3
mov dword ptr [ebp - 4], edi
call near ptr sub_7ad316
test eax, eax
je near ptr loc_7b14c0
push ebx
lea eax, [ebp - 024h]
push eax
lea eax, [ebp - 0104h]
push eax
lea eax, [ebp - 010h]
push eax
lea eax, [ebp - 064h]
push eax
push offset unk_881dd8
push dword ptr [esi + 098h]
mov ecx, esi
call near ptr sub_7ad316
test eax, eax
mov dword ptr [ebp - 4], 1
je near ptr loc_7b14c0
and dword ptr [ebp - 4], edi
push ebx
lea eax, [ebp - 024h]
push eax
lea eax, [ebp - 0104h]
push eax
lea eax, [ebp - 010h]
push eax
lea eax, [ebp - 064h]
push eax
push offset unk_881e38
push dword ptr [esi + 098h]
mov ecx, esi
call near ptr sub_7ad316
test eax, eax
je short loc_7b1373
push ebx
lea eax, [ebp - 024h]
push eax
lea eax, [ebp - 0104h]
push eax
lea eax, [ebp - 010h]
push eax
lea eax, [ebp - 064h]
push eax
push offset unk_881e98
push dword ptr [esi + 098h]
mov ecx, esi
call near ptr sub_7ad316
test eax, eax
mov dword ptr [ebp - 4], 1
jne near ptr loc_7b15b5
loc_7b1373:
xor eax, eax
test ebx, ebx
jbe short loc_7b1392
loc_7b1379:
mov ecx, dword ptr [ebp + eax*4 - 0104h]
cmp ecx, dword ptr [ebp + eax*4 - 0F4h]
jne near ptr loc_7b14a8
inc eax
cmp eax, ebx
jb short loc_7b1379
loc_7b1392:
cmp dword ptr [esi + 0F4h], -1
jne short loc_7b13e5
push 4
push 1
push 0189h
push offset aC_3
mov ecx, esi
call near ptr ?AddPool@CBaseProgram@D3DXShader@@QAEIPBDKII@Z
cmp eax, -1
mov dword ptr [esi + 0104h], eax
je near ptr loc_7b149e
fld qword ptr ds:[unk_86f990]
push ecx
push ecx
fstp qword ptr [esp]
push 0
push 0
push eax
mov ecx, esi
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
cmp eax, -1
mov dword ptr [esi + 0F4h], eax
je near ptr loc_7b149e
loc_7b13e5:
xor eax, eax
test ebx, ebx
mov dword ptr [ebp - 0Ch], 1
jbe short loc_7b1417
mov ecx, dword ptr [esi + 0F4h]
loc_7b13f8:
mov edx, dword ptr [ebp + eax*4 - 0E4h]
mov dword ptr [ebp + eax*4 - 0104h], ecx
cmp edx, dword ptr [ebp - 0E4h]
je short loc_7b1412
and dword ptr [ebp - 0Ch], 0
loc_7b1412:
inc eax
cmp eax, ebx
jb short loc_7b13f8
loc_7b1417:
mov eax, dword ptr [ebp - 0E4h]
mov edi, dword ptr [esi + 014h]
mov edx, dword ptr [edi + eax*4]
mov eax, dword ptr [edx]
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [ecx + eax*4]
test byte ptr [eax + 4], 080h
je near ptr loc_7b14c0
xor ecx, ecx
cmp dword ptr [ebp - 0Ch], ecx
je near ptr loc_7b14c0
lea eax, [esi + 0F8h]
mov dword ptr [ebp - 8], eax
loc_7b1449:
mov eax, dword ptr [ebp - 8]
mov eax, dword ptr [eax]
cmp eax, -1
je short loc_7b146d
mov eax, dword ptr [edi + eax*4]
fld qword ptr [eax + 010h]
fcomp qword ptr [edx + 010h]
fnstsw ax
test ah, 044h
jnp short loc_7b146d
add dword ptr [ebp - 8], 4
inc ecx
cmp ecx, 3
jb short loc_7b1449
loc_7b146d:
cmp ecx, 3
je short loc_7b14c0
lea edi, [esi + ecx*4 + 0F8h]
cmp dword ptr [edi], -1
jne short loc_7b14b0
fld qword ptr [edx + 010h]
push ecx
push ecx
fstp qword ptr [esp]
inc ecx
push ecx
push 0
push dword ptr [esi + 0104h]
mov ecx, esi
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
cmp eax, -1
mov dword ptr [edi], eax
jne short loc_7b14b0
loc_7b149e:
mov eax, 08007000Eh
jmp near ptr loc_7b15c9
loc_7b14a8:
xor eax, eax
inc eax
jmp near ptr loc_7b15c9
loc_7b14b0:
test ebx, ebx
jbe short loc_7b14c0
mov eax, dword ptr [edi]
mov ecx, ebx
lea edi, [ebp - 0E4h]
rep stosd
loc_7b14c0:
push 038h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7b14d7
mov ecx, eax
call near ptr sub_7851ab
mov edi, eax
jmp short loc_7b14d9
loc_7b14d7:
xor edi, edi
loc_7b14d9:
test edi, edi
mov dword ptr [ebp - 8], edi
jne short loc_7b14ec
mov dword ptr [ebp - 4], 08007000Eh
jmp near ptr loc_7b15c6
loc_7b14ec:
mov eax, ebx
and eax, 0FFFFFFh
cmp dword ptr [ebp - 4], 0
je short loc_7b1500
or eax, 0F6000000h
jmp short loc_7b1505
loc_7b1500:
or eax, 0F5000000h
loc_7b1505:
push 0
push ebx
lea ecx, [ebx + ebx*2]
push ecx
push eax
mov ecx, edi
call near ptr sub_785202
test eax, eax
mov dword ptr [ebp - 4], eax
jl near ptr loc_7b15b9
push dword ptr [esi + 098h]
mov ecx, edi
call near ptr sub_7854e4
test eax, eax
mov dword ptr [ebp - 4], eax
jl near ptr loc_7b15b9
and dword ptr [ebp - 4], 0
test ebx, ebx
jbe short loc_7b15a4
mov eax, ebx
shl eax, 3
mov dword ptr [ebp - 0Ch], eax
mov eax, ebx
shl eax, 2
mov dword ptr [ebp - 014h], eax
loc_7b154f:
mov ecx, dword ptr [esi + 098h]
mov ecx, dword ptr [ecx + 010h]
mov edx, dword ptr [edi + 010h]
mov eax, dword ptr [ebp - 4]
shl eax, 2
mov ecx, dword ptr [eax + ecx*1]
inc dword ptr [ebp - 4]
mov dword ptr [eax + edx*1], ecx
mov edx, dword ptr [edi + 8]
lea ecx, [ebp + eax*1 - 0F4h]
mov edi, dword ptr [ecx - 010h]
mov dword ptr [eax + edx*1], edi
mov eax, dword ptr [ebp - 8]
mov eax, dword ptr [eax + 8]
mov edx, dword ptr [ecx]
mov edi, dword ptr [ebp - 014h]
mov ecx, dword ptr [ecx + 010h]
add dword ptr [ebp - 014h], 4
mov dword ptr [edi + eax*1], edx
mov edi, dword ptr [ebp - 8]
mov edx, dword ptr [ebp - 0Ch]
mov eax, dword ptr [edi + 8]
add dword ptr [ebp - 0Ch], 4
cmp dword ptr [ebp - 4], ebx
mov dword ptr [edx + eax*1], ecx
jb short loc_7b154f
loc_7b15a4:
push dword ptr [ebp - 010h]
lea eax, [ebp - 064h]
push eax
push edi
mov ecx, esi
call near ptr sub_7ae34d
jmp short loc_7b15c9
loc_7b15b5:
and dword ptr [ebp - 4], 0
loc_7b15b9:
test edi, edi
je short loc_7b15c6
push 1
mov ecx, edi
call near ptr sub_784bd1
loc_7b15c6:
mov eax, dword ptr [ebp - 4]
loc_7b15c9:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
