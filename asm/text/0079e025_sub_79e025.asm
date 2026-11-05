.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern _Znwj:near
extern sub_784bd1:near
extern sub_7851ab:near
extern sub_785202:near
extern sub_78543d:near
extern sub_7854e4:near
extern sub_78572c:near
extern sub_79df56:near
extern unk_8dcfd0:byte
public sub_79e025
public loc_79e053
public loc_79e09a
public loc_79e0cf
public loc_79e0f7
public loc_79e114
public loc_79e11e
public loc_79e12a
public loc_79e15a
public loc_79e15f
public loc_79e172
public loc_79e185
public loc_79e19d
public loc_79e1e9
public loc_79e1ec
public loc_79e240
public loc_79e243
public loc_79e250
public loc_79e256
public loc_79e2d0
public loc_79e2e2
public loc_79e30c
public loc_79e328
public loc_79e340
public loc_79e344
public loc_79e37f
public loc_79e386
public loc_79e391
public loc_79e39f
public loc_79e3ad
public loc_79e3b7
.text segment byte public use32 'CODE'
sub_79e025:
push ebp
lea ebp, [esp - 078h]
sub esp, 0E8h
and dword ptr [ebp + 074h], 0
and dword ptr [ebp + 068h], 0
push ebx
mov ebx, ecx
mov ecx, dword ptr [ebx + 0138h]
mov eax, dword ptr [ebx + 088h]
push esi
push edi
mov dword ptr [ebp + 044h], ecx
cmp eax, ecx
jmp near ptr loc_79e386
loc_79e053:
mov ecx, dword ptr [ebx + 0144h]
mov esi, dword ptr [ecx + eax*4]
test esi, esi
mov dword ptr [ebp + 04Ch], esi
je near ptr loc_79e37f
mov eax, dword ptr [esi]
test eax, eax
je near ptr loc_79e37f
and eax, 0FFFFFFh
mov dword ptr [ebp + 06Ch], eax
mov eax, dword ptr [esi + 4]
xor edx, edx
div dword ptr [ebp + 06Ch]
and dword ptr [ebp + 05Ch], 0
test eax, eax
mov dword ptr [ebp + 040h], eax
jbe near ptr loc_79e328
and dword ptr [ebp + 064h], 0
lea eax, [ebp - 020h]
mov dword ptr [ebp + 060h], eax
loc_79e09a:
mov edi, dword ptr [ebp + 060h]
or eax, 0FFFFFFFFh
stosd
stosd
stosd
stosd
or eax, 0FFFFFFFFh
lea edi, [ebp - 070h]
stosd
stosd
xor edx, edx
cmp dword ptr [ebp + 06Ch], edx
stosd
stosd
mov dword ptr [ebp + 054h], edx
mov dword ptr [ebp + 050h], edx
jbe near ptr loc_79e185
mov eax, dword ptr [esi]
and eax, 0FF000000h
mov dword ptr [ebp + 058h], eax
mov eax, dword ptr [esi + 8]
add eax, dword ptr [ebp + 064h]
loc_79e0cf:
cmp dword ptr [ebp + 058h], 030000000h
mov edi, dword ptr [eax]
mov ecx, dword ptr [ebx + 014h]
mov edi, dword ptr [ecx + edi*4]
mov dword ptr [ebp + 070h], edi
je short loc_79e0f7
mov edi, dword ptr [ebp + 06Ch]
cmp edi, dword ptr [esi + 0Ch]
jne short loc_79e0f7
mov edi, dword ptr [esi + 010h]
mov edx, dword ptr [edi + edx*4]
mov ecx, dword ptr [ecx + edx*4]
mov edx, dword ptr [ecx + 0Ch]
loc_79e0f7:
mov ecx, dword ptr [ebp + 070h]
mov edi, dword ptr [ecx]
mov ecx, dword ptr [ebx + 010h]
mov ecx, dword ptr [ecx + edi*4]
test byte ptr [ecx + 4], 080h
mov ecx, dword ptr [ebp + 05Ch]
lea ecx, [edx + ecx*4]
je short loc_79e114
mov dword ptr [ebp + ecx*4 - 020h], edx
jmp short loc_79e11e
loc_79e114:
mov edi, dword ptr [ebp + 070h]
mov edi, dword ptr [edi + 0Ch]
mov dword ptr [ebp + ecx*4 - 020h], edi
loc_79e11e:
cmp edx, 3
jne short loc_79e12a
mov dword ptr [ebp + 054h], 1
loc_79e12a:
and dword ptr [ebp + edx*4 - 070h], 0
mov edx, dword ptr [ebp + 050h]
inc edx
add eax, 4
cmp edx, dword ptr [ebp + 06Ch]
mov dword ptr [ebp + 050h], edx
jb short loc_79e0cf
cmp dword ptr [ebp + 054h], 0
je short loc_79e185
xor edx, edx
inc edx
cmp dword ptr [ebp + 06Ch], edx
jne short loc_79e185
cmp dword ptr [ebp + 058h], 030000000h
jne short loc_79e15a
cmp dword ptr [esi + 0Ch], edx
je short loc_79e185
loc_79e15a:
mov ecx, dword ptr [ebp + 060h]
xor eax, eax
loc_79e15f:
mov edi, dword ptr [ecx]
cmp edi, dword ptr [eax + unk_8dcfd0]
je short loc_79e172
cmp dword ptr [ebp + eax*1 - 070h], -1
je short loc_79e172
xor edx, edx
loc_79e172:
add eax, 4
add ecx, 4
cmp eax, 010h
jb short loc_79e15f
test edx, edx
jne near ptr loc_79e30c
loc_79e185:
push 2
lea eax, [ebp - 070h]
push eax
push dword ptr [ebp + 060h]
call near ptr sub_79df56
test eax, eax
jne near ptr loc_79e30c
xor edi, edi
loc_79e19d:
push ecx
fldz
push ecx
fstp qword ptr [esp]
push 3
push 0
push dword ptr [ebx + 060h]
mov ecx, ebx
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
cmp eax, -1
mov dword ptr [ebp + edi*4 + 030h], eax
je near ptr loc_79e3b7
mov ecx, dword ptr [ebx + 014h]
mov eax, dword ptr [ecx + eax*4]
and dword ptr [eax + 020h], 0
inc edi
cmp edi, 1
jb short loc_79e19d
push 038h
call near ptr _Znwj
xor edi, edi
cmp eax, edi
pop ecx
je short loc_79e1e9
mov ecx, eax
call near ptr sub_7851ab
mov dword ptr [ebp + 074h], eax
jmp short loc_79e1ec
loc_79e1e9:
mov dword ptr [ebp + 074h], edi
loc_79e1ec:
cmp dword ptr [ebp + 074h], edi
je near ptr loc_79e3b7
mov ecx, dword ptr [ebp + 074h]
push edi
push 1
push 6
push 030000003h
call near ptr sub_785202
mov edi, eax
test edi, edi
jl near ptr loc_79e391
mov ecx, dword ptr [ebp + 074h]
push esi
call near ptr sub_7854e4
mov edi, eax
test edi, edi
jl near ptr loc_79e391
mov ecx, dword ptr [ebp + 064h]
mov eax, dword ptr [esi + 8]
mov eax, dword ptr [ecx + eax*1]
mov ecx, dword ptr [ebx + 014h]
mov edi, dword ptr [ecx + eax*4]
mov eax, dword ptr [edi + 0Ch]
mov dword ptr [ebp + 058h], eax
xor eax, eax
mov dword ptr [ebp + 070h], eax
jmp short loc_79e243
loc_79e240:
mov eax, dword ptr [ebp + 070h]
loc_79e243:
cmp eax, dword ptr [ebp + 058h]
jne short loc_79e250
mov ecx, dword ptr [ebx + 0200h]
jmp short loc_79e256
loc_79e250:
mov ecx, dword ptr [ebx + 01FCh]
loc_79e256:
fld qword ptr [edi + 010h]
push ecx
push ecx
fstp qword ptr [esp]
push eax
push 0
push dword ptr [edi]
mov dword ptr [ebp + eax*4 + 020h], ecx
mov ecx, ebx
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
cmp eax, -1
mov ecx, dword ptr [ebp + 070h]
mov dword ptr [ebp + ecx*4 + 010h], eax
je near ptr loc_79e3b7
mov ecx, dword ptr [ebx + 014h]
mov eax, dword ptr [ecx + eax*4]
push edi
mov ecx, eax
mov dword ptr [ebp + 054h], eax
call near ptr sub_78572c
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [ebp + 064h]
mov eax, dword ptr [ecx + eax*1]
inc dword ptr [ebp + 070h]
cmp dword ptr [ebp + 070h], 3
mov ecx, dword ptr [ebp + 054h]
mov dword ptr [ecx + 024h], eax
jb short loc_79e240
mov eax, dword ptr [ebp + 074h]
mov edi, dword ptr [eax + 8]
mov ecx, dword ptr [ebp + 06Ch]
lea esi, [ebp + 020h]
movsd
movsd
movsd
mov edi, dword ptr [eax + 8]
add edi, 0Ch
test ecx, ecx
lea esi, [ebp + 010h]
movsd
movsd
movsd
mov edi, dword ptr [eax + 010h]
lea esi, [ebp + 030h]
movsd
jbe short loc_79e2e2
mov eax, dword ptr [ebp + 064h]
loc_79e2d0:
mov edx, dword ptr [ebp + 04Ch]
mov edx, dword ptr [edx + 8]
mov esi, dword ptr [ebp + 030h]
mov dword ptr [eax + edx*1], esi
add eax, 4
dec ecx
jne short loc_79e2d0
loc_79e2e2:
mov eax, dword ptr [ebx + 0138h]
cmp eax, 0200h
jae near ptr loc_79e3b7
mov edx, dword ptr [ebp + 074h]
mov ecx, dword ptr [ebx + 0144h]
mov esi, dword ptr [ebp + 04Ch]
mov dword ptr [ecx + eax*4], edx
inc dword ptr [ebx + 0138h]
and dword ptr [ebp + 074h], 0
loc_79e30c:
mov eax, dword ptr [ebp + 06Ch]
inc dword ptr [ebp + 05Ch]
add dword ptr [ebp + 060h], 010h
shl eax, 2
add dword ptr [ebp + 064h], eax
mov eax, dword ptr [ebp + 05Ch]
cmp eax, dword ptr [ebp + 040h]
jb near ptr loc_79e09a
loc_79e328:
push 038h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_79e340
mov ecx, eax
call near ptr sub_7851ab
mov dword ptr [ebp + 068h], eax
jmp short loc_79e344
loc_79e340:
and dword ptr [ebp + 068h], 0
loc_79e344:
cmp dword ptr [ebp + 068h], 0
je short loc_79e3b7
mov ecx, dword ptr [ebp + 068h]
push esi
call near ptr sub_78543d
mov edi, eax
test edi, edi
jl short loc_79e39f
mov eax, dword ptr [ebx + 0138h]
cmp eax, 0200h
jae short loc_79e3b7
mov ecx, dword ptr [ebx + 0144h]
mov edx, dword ptr [ebp + 068h]
and dword ptr [ebp + 068h], 0
mov dword ptr [ecx + eax*4], edx
inc dword ptr [ebx + 0138h]
and dword ptr [esi], 0
loc_79e37f:
mov eax, dword ptr [ebp + 048h]
inc eax
cmp eax, dword ptr [ebp + 044h]
loc_79e386:
mov dword ptr [ebp + 048h], eax
jb near ptr loc_79e053
xor edi, edi
loc_79e391:
mov ecx, dword ptr [ebp + 074h]
test ecx, ecx
je short loc_79e39f
push 1
call near ptr sub_784bd1
loc_79e39f:
mov ecx, dword ptr [ebp + 068h]
test ecx, ecx
je short loc_79e3ad
push 1
call near ptr sub_784bd1
loc_79e3ad:
mov eax, edi
pop edi
pop esi
pop ebx
add ebp, 078h
leave
ret
loc_79e3b7:
mov edi, 08007000Eh
jmp short loc_79e391
.text ends
end
