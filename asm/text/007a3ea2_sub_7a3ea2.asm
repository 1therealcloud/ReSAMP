.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddPool@CBaseProgram@D3DXShader@@QAEIPBDKII@Z:near
extern _isalpha:near
extern _isdigit:near
extern aColor_0:byte
extern aDepth_0:byte
extern aDiffuse_0:byte
extern aFog_0:byte
extern aInputSemanticS:byte
extern aInvalidInputSe:byte
extern aInvalidOutputS:byte
extern aInvalidReferen:byte
extern aOutputSemantic:byte
extern aPosition_0:byte
extern aPsize_0:byte
extern aSpec:byte
extern aSpecular_0:byte
extern aTexcoordRefere:byte
extern aTexcoord_0:byte
extern atoi:near
extern strcasecmp:near
extern strncpy:near
extern sub_7899a1:near
extern sub_789a10:near
extern unk_8dcef8:byte
public sub_7a3ea2
public loc_7a3eda
public loc_7a3eee
public loc_7a3eff
public loc_7a3f03
public loc_7a3f0c
public loc_7a3f12
public loc_7a3f27
public loc_7a3f32
public loc_7a3f3b
public loc_7a3f97
public loc_7a3fda
public loc_7a3fdd
public loc_7a3fe2
public loc_7a4004
public loc_7a4007
public loc_7a400c
public loc_7a4048
public loc_7a4053
public loc_7a4058
public loc_7a4081
public loc_7a40a9
public loc_7a40b0
public loc_7a40bc
public loc_7a40dd
public loc_7a410b
public loc_7a4119
public loc_7a415d
public loc_7a418e
public loc_7a41ae
public loc_7a41b3
public loc_7a41b7
public loc_7a41c3
public loc_7a41de
public loc_7a4201
public loc_7a4209
public loc_7a4256
public loc_7a4264
public loc_7a427a
public loc_7a427d
public loc_7a42ae
public loc_7a42b4
public loc_7a42b7
public loc_7a42c5
public loc_7a42e0
.text segment byte public use32 'CODE'
sub_7a3ea2:
push ebp
mov ebp, esp
sub esp, 02Ch
push ebx
push esi
push edi
mov edi, dword ptr [ebp + 8]
mov eax, dword ptr [edi + 04Ch]
push 01Fh
push dword ptr [eax + 018h]
lea eax, [ebp - 02Ch]
xor esi, esi
push eax
mov dword ptr [ebp - 8], ecx
mov dword ptr [ebp - 0Ch], esi
mov dword ptr [ebp - 4], esi
call near ptr strncpy
and byte ptr [ebp - 0Dh], 0
add esp, 0Ch
cmp byte ptr [ebp - 02Ch], 0
lea ebx, [ebp - 02Ch]
je short loc_7a3eff
loc_7a3eda:
movsx eax, byte ptr [ebx]
push eax
call near ptr _isalpha
test eax, eax
pop ecx
je short loc_7a3eee
inc ebx
cmp byte ptr [ebx], 0
jne short loc_7a3eda
loc_7a3eee:
cmp byte ptr [ebx], 0
je short loc_7a3eff
push ebx
call near ptr atoi
pop ecx
mov dword ptr [ebp + 8], eax
jmp short loc_7a3f03
loc_7a3eff:
and dword ptr [ebp + 8], 0
loc_7a3f03:
cmp byte ptr [ebx], 0
je short loc_7a3f0c
and byte ptr [ebx], 0
inc ebx
loc_7a3f0c:
mov al, byte ptr [ebx]
test al, al
je short loc_7a3f32
loc_7a3f12:
movsx eax, al
push eax
call near ptr _isdigit
test eax, eax
pop ecx
je short loc_7a3f27
inc ebx
mov al, byte ptr [ebx]
test al, al
jne short loc_7a3f12
loc_7a3f27:
cmp byte ptr [ebx], 0
je short loc_7a3f32
or dword ptr [ebp + 8], 0FFFFFFFFh
jmp short loc_7a3f3b
loc_7a3f32:
mov eax, dword ptr [edi + 054h]
shr eax, 2
add dword ptr [ebp + 8], eax
loc_7a3f3b:
mov eax, dword ptr [edi + 050h]
cmp eax, -1
mov ebx, 01196h
je short loc_7a3f97
movzx ecx, byte ptr [edi + 051h]
and eax, 0FFh
cmp eax, 4
mov dword ptr [ebp - 4], eax
mov dword ptr [ebp + 8], ecx
jne near ptr loc_7a4209
mov ecx, dword ptr [ebp - 8]
lea eax, [ecx + 0204h]
cmp dword ptr [eax], 0
jne near ptr loc_7a42b7
cmp dword ptr [ebp + 0Ch], 0
jne near ptr loc_7a42b7
push dword ptr [ebp + 8]
xor esi, esi
inc esi
mov dword ptr [eax], esi
lea eax, [ebp - 02Ch]
push eax
push offset aInvalidReferen
push ebx
push dword ptr [edi + 04Ch]
push ecx
jmp near ptr loc_7a4201
loc_7a3f97:
mov esi, dword ptr [ebp - 8]
mov eax, dword ptr [edi]
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [ecx + eax*4]
mov eax, dword ptr [eax + 4]
test al, 8
je near ptr loc_7a415d
test ah, 1
jne near ptr loc_7a415d
lea eax, [ebp - 02Ch]
push offset aColor_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7a3fe2
cmp dword ptr [ebp + 0Ch], eax
mov dword ptr [ebp - 4], 1
je short loc_7a3fda
push 2
jmp short loc_7a4004
loc_7a3fda:
mov eax, dword ptr [esi + 06Ch]
loc_7a3fdd:
cmp dword ptr [ebp + 8], eax
jmp short loc_7a4053
loc_7a3fe2:
lea eax, [ebp - 02Ch]
push offset aTexcoord_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7a400c
cmp dword ptr [ebp + 0Ch], eax
mov dword ptr [ebp - 4], 3
je short loc_7a4007
push 8
loc_7a4004:
pop eax
jmp short loc_7a3fdd
loc_7a4007:
mov eax, dword ptr [esi + 07Ch]
jmp short loc_7a3fdd
loc_7a400c:
lea eax, [ebp - 02Ch]
push offset aPosition_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
je short loc_7a4048
lea eax, [ebp - 02Ch]
push offset aFog_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
je short loc_7a4048
lea eax, [ebp - 02Ch]
push offset aPsize_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7a4058
loc_7a4048:
cmp dword ptr [ebp + 8], 1
mov dword ptr [ebp - 4], 4
loc_7a4053:
sbb esi, esi
inc esi
jmp short loc_7a40b0
loc_7a4058:
lea eax, [ebp - 02Ch]
push offset aDiffuse_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7a4081
inc eax
cmp dword ptr [ebp + 8], eax
mov dword ptr [ebp - 4], eax
sbb esi, esi
inc esi
mov dword ptr [ebp - 0Ch], eax
jne short loc_7a40b0
and dword ptr [ebp + 8], 0
jmp short loc_7a40b0
loc_7a4081:
lea eax, [ebp - 02Ch]
push offset aSpecular_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7a40a9
inc eax
cmp dword ptr [ebp + 8], eax
mov dword ptr [ebp - 4], eax
sbb esi, esi
inc esi
mov dword ptr [ebp - 0Ch], eax
jne short loc_7a40b0
mov dword ptr [ebp + 8], eax
jmp short loc_7a40b0
loc_7a40a9:
and dword ptr [ebp - 4], 0
xor esi, esi
inc esi
loc_7a40b0:
xor eax, eax
cmp dword ptr [ebp + 0Ch], eax
je short loc_7a40bc
cmp dword ptr [edi + 0Ch], eax
jne short loc_7a410b
loc_7a40bc:
cmp esi, eax
je short loc_7a40dd
push dword ptr [ebp + 8]
lea eax, [ebp - 02Ch]
push eax
push offset aInvalidInputSe
push ebx
push dword ptr [edi + 04Ch]
push dword ptr [ebp - 8]
call near ptr sub_7899a1
add esp, 018h
jmp short loc_7a410b
loc_7a40dd:
cmp dword ptr [ebp - 0Ch], eax
je short loc_7a410b
push dword ptr [ebp + 8]
mov eax, dword ptr [ebp - 4]
push dword ptr [eax*4 + unk_8dcef8]
lea eax, [ebp - 02Ch]
push eax
push offset aInputSemanticS
push 01261h
push dword ptr [edi + 04Ch]
push dword ptr [ebp - 8]
call near ptr sub_789a10
add esp, 01Ch
loc_7a410b:
cmp dword ptr [ebp - 4], 4
je short loc_7a4119
test esi, esi
je near ptr loc_7a4209
loc_7a4119:
mov eax, dword ptr [ebp - 8]
add eax, 0204h
cmp dword ptr [eax], 0
jne near ptr loc_7a4209
cmp dword ptr [ebp + 0Ch], 0
jne near ptr loc_7a4209
push dword ptr [ebp + 8]
mov dword ptr [eax], 1
lea eax, [ebp - 02Ch]
push eax
push offset aInvalidReferen
push ebx
push dword ptr [edi + 04Ch]
push dword ptr [ebp - 8]
call near ptr sub_7899a1
xor esi, esi
add esp, 018h
inc esi
jmp near ptr loc_7a4209
loc_7a415d:
test al, 010h
je near ptr loc_7a42b4
lea eax, [ebp - 02Ch]
push offset aColor_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7a418e
mov eax, dword ptr [ebp + 8]
cmp eax, dword ptr [esi + 084h]
mov dword ptr [ebp - 4], 1
sbb esi, esi
inc esi
jmp short loc_7a41b3
loc_7a418e:
lea eax, [ebp - 02Ch]
push offset aDepth_0
push eax
call near ptr strcasecmp
pop ecx
xor esi, esi
test eax, eax
pop ecx
jne short loc_7a41ae
mov dword ptr [ebp - 4], 4
inc esi
jmp short loc_7a41b7
loc_7a41ae:
and dword ptr [ebp - 4], 0
inc esi
loc_7a41b3:
test esi, esi
je short loc_7a41de
loc_7a41b7:
cmp dword ptr [ebp + 0Ch], 0
je short loc_7a41c3
cmp dword ptr [edi + 0Ch], 0
jne short loc_7a41de
loc_7a41c3:
push dword ptr [ebp + 8]
lea eax, [ebp - 02Ch]
push eax
push offset aInvalidOutputS
push ebx
push dword ptr [edi + 04Ch]
push dword ptr [ebp - 8]
call near ptr sub_7899a1
add esp, 018h
loc_7a41de:
cmp dword ptr [ebp - 4], 4
jne short loc_7a4209
cmp dword ptr [ebp + 0Ch], 0
jne near ptr loc_7a42b7
push dword ptr [ebp + 8]
lea eax, [ebp - 02Ch]
push eax
push offset aOutputSemantic
push ebx
push dword ptr [edi + 04Ch]
push dword ptr [ebp - 8]
loc_7a4201:
call near ptr sub_7899a1
add esp, 018h
loc_7a4209:
cmp dword ptr [ebp - 4], 3
jne near ptr loc_7a42ae
cmp dword ptr [ebp + 8], 0
jbe short loc_7a427a
cmp dword ptr [ebp + 8], 4
jae short loc_7a427a
cmp dword ptr [edi + 0Ch], 3
jne short loc_7a427a
mov edx, dword ptr [ebp - 8]
mov eax, dword ptr [edx + 030h]
and eax, 0FFFFh
cmp eax, 0104h
jae short loc_7a427d
lea ebx, [edx + 01F8h]
cmp dword ptr [ebx], -1
jne short loc_7a4256
push 4
push -1
push 029h
push offset aSpec
mov ecx, edx
call near ptr ?AddPool@CBaseProgram@D3DXShader@@QAEIPBDKII@Z
mov dword ptr [ebx], eax
loc_7a4256:
mov ebx, dword ptr [ebx]
cmp ebx, -1
jne short loc_7a4264
mov eax, 08007000Eh
jmp short loc_7a42e0
loc_7a4264:
mov eax, dword ptr [ebp + 8]
and dword ptr [edi + 8], 0
dec eax
mov dword ptr [ebp - 4], 5
mov dword ptr [edi], ebx
mov dword ptr [edi + 0Ch], eax
jmp short loc_7a42b7
loc_7a427a:
mov edx, dword ptr [ebp - 8]
loc_7a427d:
mov ecx, dword ptr [edx + 07Ch]
cmp dword ptr [ebp + 8], ecx
jb short loc_7a42b7
cmp dword ptr [ebp + 0Ch], 0
jne short loc_7a42b7
lea eax, [edx + 0204h]
cmp dword ptr [eax], 0
jne short loc_7a42b7
push ecx
push offset aTexcoordRefere
xor esi, esi
inc esi
push ebx
mov dword ptr [eax], esi
push dword ptr [edi + 04Ch]
push edx
call near ptr sub_7899a1
add esp, 014h
loc_7a42ae:
cmp dword ptr [ebp - 4], 0
jne short loc_7a42b7
loc_7a42b4:
xor esi, esi
inc esi
loc_7a42b7:
mov ecx, dword ptr [ebp + 8]
cmp ecx, 0FFFFh
jbe short loc_7a42c5
xor esi, esi
inc esi
loc_7a42c5:
mov eax, dword ptr [ebp - 4]
and eax, 0FFh
shl ecx, 8
or eax, ecx
mov dword ptr [edi + 050h], eax
mov eax, esi
neg eax
sbb eax, eax
and eax, 080004005h
loc_7a42e0:
pop edi
pop esi
pop ebx
leave
ret 8
.text ends
end
