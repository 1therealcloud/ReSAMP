.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern _Znwj:near
extern aInternalErr_13:byte
extern sub_784bd1:near
extern sub_7851ab:near
extern sub_785202:near
extern sub_7854e4:near
extern sub_7899a1:near
public sub_7a1394
public loc_7a13ac
public loc_7a1401
public loc_7a1415
public loc_7a1425
public loc_7a1446
public loc_7a144d
public loc_7a1483
public loc_7a1487
public loc_7a14ed
public loc_7a14f7
public loc_7a1550
public loc_7a1557
public loc_7a156d
public loc_7a1571
public loc_7a1577
public loc_7a1581
public loc_7a15f7
public loc_7a15fa
public loc_7a1623
public loc_7a1631
public loc_7a1639
public loc_7a1678
public loc_7a16d6
public loc_7a1742
public loc_7a1752
public loc_7a1757
public loc_7a175d
public loc_7a176b
public loc_7a176d
.text segment byte public use32 'CODE'
sub_7a1394:
push ebp
mov ebp, esp
sub esp, 030h
push ebx
xor eax, eax
push esi
xor ebx, ebx
cmp dword ptr [ebp + 0Ch], eax
push edi
mov dword ptr [ebp - 4], ecx
mov dword ptr [ebp - 010h], eax
jbe short loc_7a1425
loc_7a13ac:
mov ecx, dword ptr [ebp + 8]
mov eax, dword ptr [ecx + eax*4]
test eax, eax
je short loc_7a1415
mov ecx, dword ptr [eax]
test ecx, 0FF000000h
je short loc_7a1415
test ecx, 0FFFFFFh
je short loc_7a1415
mov ecx, dword ptr [eax + 0Ch]
test ecx, ecx
mov dword ptr [ebp - 01Ch], ecx
je short loc_7a1415
mov edx, dword ptr [ebp - 4]
mov ecx, dword ptr [eax + 010h]
mov esi, dword ptr [edx + 014h]
mov edx, dword ptr [ecx]
mov edx, dword ptr [esi + edx*4]
mov edi, dword ptr [ebp + 010h]
cmp dword ptr [edx + 8], edi
jne short loc_7a1415
mov edx, dword ptr [edx]
mov edi, dword ptr [ebp - 4]
cmp edx, dword ptr [edi + 060h]
jne short loc_7a1415
mov ebx, eax
mov eax, dword ptr [ebp - 010h]
mov dword ptr [ebp - 014h], eax
xor eax, eax
cmp dword ptr [ebp - 01Ch], eax
jbe short loc_7a1415
loc_7a1401:
mov edx, dword ptr [ecx]
mov edx, dword ptr [esi + edx*4]
cmp dword ptr [edx + 0Ch], 2
je short loc_7a1446
inc eax
add ecx, 4
cmp eax, dword ptr [ebp - 01Ch]
jb short loc_7a1401
loc_7a1415:
mov eax, dword ptr [ebp - 010h]
inc eax
cmp eax, dword ptr [ebp + 0Ch]
mov dword ptr [ebp - 010h], eax
jb short loc_7a13ac
test ebx, ebx
jne short loc_7a144d
loc_7a1425:
push offset aInternalErr_13
push 012D7h
push 0
push dword ptr [ebp - 4]
call near ptr sub_7899a1
add esp, 010h
mov eax, 080004005h
jmp near ptr loc_7a176d
loc_7a1446:
xor eax, eax
jmp near ptr loc_7a176d
loc_7a144d:
mov eax, dword ptr [ebx]
mov esi, eax
mov edi, 0FFFFFFh
and esi, edi
and eax, 0FF000000h
cmp eax, 030000000h
mov dword ptr [ebp - 028h], esi
push 038h
jne near ptr loc_7a1557
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7a1483
mov ecx, eax
call near ptr sub_7851ab
mov dword ptr [ebp + 0Ch], eax
jmp short loc_7a1487
loc_7a1483:
and dword ptr [ebp + 0Ch], 0
loc_7a1487:
mov esi, dword ptr [ebp + 0Ch]
test esi, esi
je near ptr loc_7a1577
mov eax, dword ptr [ebx + 0Ch]
push 0
inc eax
push eax
push dword ptr [ebx + 4]
mov ecx, esi
push dword ptr [ebx]
call near ptr sub_785202
mov edi, eax
test edi, edi
jl near ptr loc_7a175d
mov ecx, dword ptr [ebp + 8]
mov eax, dword ptr [ebp - 014h]
lea eax, [ecx + eax*4]
push dword ptr [eax]
mov ecx, esi
mov dword ptr [ebp - 01Ch], eax
call near ptr sub_7854e4
mov edi, eax
test edi, edi
jl near ptr loc_7a175d
push ecx
fldz
push ecx
fstp qword ptr [esp]
mov ecx, dword ptr [ebp - 4]
push 2
push dword ptr [ebp + 010h]
push dword ptr [ecx + 060h]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
cmp eax, -1
mov dword ptr [ebp + 8], eax
jne short loc_7a14f7
loc_7a14ed:
mov edi, 08007000Eh
jmp near ptr loc_7a175d
loc_7a14f7:
mov ecx, dword ptr [esi + 4]
mov eax, dword ptr [ebp + 0Ch]
mov edi, dword ptr [eax + 8]
mov esi, dword ptr [ebx + 8]
shl ecx, 2
mov eax, ecx
shr ecx, 2
rep movsd
mov edx, dword ptr [ebp + 0Ch]
mov ecx, eax
and ecx, 3
rep movsb
mov ecx, dword ptr [ebx + 0Ch]
mov esi, dword ptr [ebx + 010h]
mov edi, dword ptr [edx + 010h]
shl ecx, 2
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov ecx, dword ptr [edx + 010h]
mov esi, dword ptr [ebp + 8]
mov eax, dword ptr [ebx + 0Ch]
mov dword ptr [ecx + eax*4], esi
mov esi, dword ptr [ebp - 01Ch]
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_7a1550
push 1
call near ptr sub_784bd1
mov edx, dword ptr [ebp + 0Ch]
loc_7a1550:
mov dword ptr [esi], edx
jmp near ptr loc_7a1757
loc_7a1557:
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7a156d
mov ecx, eax
call near ptr sub_7851ab
mov dword ptr [ebp + 0Ch], eax
jmp short loc_7a1571
loc_7a156d:
and dword ptr [ebp + 0Ch], 0
loc_7a1571:
cmp dword ptr [ebp + 0Ch], 0
jne short loc_7a1581
loc_7a1577:
mov edi, 08007000Eh
jmp near ptr loc_7a176b
loc_7a1581:
mov ecx, dword ptr [ebx + 4]
mov eax, ecx
xor edx, edx
div esi
mov edx, dword ptr [ebx + 0Ch]
push 0
inc edx
push edx
add ecx, eax
mov dword ptr [ebp - 02Ch], eax
lea eax, [esi + 1]
xor eax, dword ptr [ebx]
push ecx
mov ecx, dword ptr [ebp + 0Ch]
and eax, edi
xor eax, dword ptr [ebx]
push eax
call near ptr sub_785202
mov edi, eax
test edi, edi
jl near ptr loc_7a175d
mov ecx, dword ptr [ebp + 8]
mov eax, dword ptr [ebp - 014h]
lea eax, [ecx + eax*4]
push dword ptr [eax]
mov ecx, dword ptr [ebp + 0Ch]
mov dword ptr [ebp - 01Ch], eax
call near ptr sub_7854e4
mov edi, eax
test edi, edi
jl near ptr loc_7a175d
xor ecx, ecx
cmp dword ptr [ebp - 02Ch], ecx
mov dword ptr [ebp - 018h], ecx
jbe near ptr loc_7a1742
mov eax, esi
shl eax, 2
mov dword ptr [ebp - 0Ch], ecx
mov dword ptr [ebp - 8], ecx
lea ecx, [eax + 4]
mov dword ptr [ebp - 030h], ecx
mov dword ptr [ebp - 010h], eax
jmp short loc_7a15fa
loc_7a15f7:
mov esi, dword ptr [ebp - 028h]
loc_7a15fa:
xor eax, eax
inc eax
cmp esi, eax
mov dword ptr [ebp - 024h], eax
jbe short loc_7a1639
mov ecx, dword ptr [ebp - 8]
mov eax, dword ptr [ebx + 8]
add eax, ecx
mov ecx, dword ptr [ebp - 4]
mov edx, dword ptr [eax]
mov ecx, dword ptr [ecx + 014h]
mov edx, dword ptr [ecx + edx*4]
mov edx, dword ptr [edx + 0Ch]
lea edi, [esi - 1]
add eax, 4
mov dword ptr [ebp - 020h], edi
loc_7a1623:
mov edi, dword ptr [eax]
mov edi, dword ptr [ecx + edi*4]
cmp dword ptr [edi + 0Ch], edx
je short loc_7a1631
and dword ptr [ebp - 024h], 0
loc_7a1631:
add eax, 4
dec dword ptr [ebp - 020h]
jne short loc_7a1623
loc_7a1639:
mov eax, dword ptr [ebp + 0Ch]
mov edi, dword ptr [eax + 8]
add edi, dword ptr [ebp - 0Ch]
shl esi, 2
mov ecx, esi
mov esi, dword ptr [ebx + 8]
add esi, dword ptr [ebp - 8]
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
cmp dword ptr [ebp - 024h], 0
rep movsb
mov edi, dword ptr [ebp - 4]
mov eax, dword ptr [eax + 8]
je short loc_7a1678
mov ecx, dword ptr [ebx + 8]
mov edx, dword ptr [ebp - 8]
mov ecx, dword ptr [edx + ecx*1]
mov edx, dword ptr [ebp - 010h]
mov dword ptr [edx + eax*1], ecx
jmp short loc_7a16d6
loc_7a1678:
mov ecx, dword ptr [ebp - 0Ch]
fldz
mov eax, dword ptr [ecx + eax*1]
mov ecx, dword ptr [edi + 014h]
mov esi, dword ptr [ecx + eax*4]
mov eax, dword ptr [esi + 8]
push ecx
push ecx
fstp qword ptr [esp]
push 2
push eax
push dword ptr [esi]
mov ecx, edi
mov dword ptr [ebp - 024h], eax
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
cmp eax, -1
je near ptr loc_7a14ed
mov ecx, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ecx + 8]
mov edx, dword ptr [ebp - 010h]
mov dword ptr [edx + ecx*1], eax
mov eax, dword ptr [esi]
cmp eax, dword ptr [edi + 060h]
jne short loc_7a16d6
push dword ptr [ebp - 024h]
mov ecx, edi
push dword ptr [ebp - 014h]
push dword ptr [ebp + 8]
call near ptr sub_7a1394
mov edi, eax
test edi, edi
jl near ptr loc_7a175d
mov edi, dword ptr [ebp - 4]
loc_7a16d6:
push ecx
fldz
push ecx
fstp qword ptr [esp]
push 2
push dword ptr [ebp + 010h]
mov ecx, edi
push dword ptr [edi + 060h]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
cmp eax, -1
mov dword ptr [ebp - 024h], eax
je near ptr loc_7a14ed
mov ecx, dword ptr [ebx + 0Ch]
mov edx, dword ptr [ebp + 0Ch]
mov edi, dword ptr [edx + 010h]
mov esi, dword ptr [ebx + 010h]
shl ecx, 2
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
inc dword ptr [ebp - 018h]
rep movsb
mov ecx, dword ptr [edx + 010h]
mov eax, dword ptr [ebx + 0Ch]
mov edx, dword ptr [ebp - 024h]
mov dword ptr [ecx + eax*4], edx
mov eax, dword ptr [ebp - 028h]
shl eax, 2
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 030h]
add dword ptr [ebp - 0Ch], eax
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 018h]
cmp eax, dword ptr [ebp - 02Ch]
jb near ptr loc_7a15f7
loc_7a1742:
mov esi, dword ptr [ebp - 01Ch]
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_7a1752
push 1
call near ptr sub_784bd1
loc_7a1752:
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [esi], eax
loc_7a1757:
and dword ptr [ebp + 0Ch], 0
xor edi, edi
loc_7a175d:
mov ecx, dword ptr [ebp + 0Ch]
test ecx, ecx
je short loc_7a176b
push 1
call near ptr sub_784bd1
loc_7a176b:
mov eax, edi
loc_7a176d:
pop edi
pop esi
pop ebx
leave
ret 0Ch
.text ends
end
