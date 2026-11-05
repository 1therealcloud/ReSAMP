.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Assure@CAssembler@D3DXShader@@IAEJI@Z:near
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern ?Validate@CAssembler@D3DXShader@@IAEJPAUD3DXTOKEN@2@@Z:near
extern aCallCallnzLabe:byte
extern aInternalErrorI:byte
extern aMatricesCannot:byte
extern aOnlyA0_xIsAllo:byte
extern aOnlyOneAddress:byte
extern aPredicatesAreN:byte
extern aRelativeAddr_0:byte
extern aRelativeAddres:byte
extern aSourceModifi_0:byte
extern aSourceModifi_1:byte
extern aSourceModifier:byte
public ?EmitInstruction@CAssembler@D3DXShader@@IAEJPAVCNode@2@@Z
public loc_770889
public loc_7708bb
public loc_7708d1
public loc_7708e9
public loc_7708f5
public loc_770917
public loc_77093b
public loc_77095c
public loc_770981
public loc_770986
public loc_7709a5
public loc_7709c6
public loc_7709d0
public loc_7709ef
public loc_770a02
public loc_770a2f
public loc_770a54
public loc_770a5d
public loc_770a85
public loc_770a99
public loc_770abe
public loc_770ac7
public loc_770ad3
public loc_770b06
public loc_770b18
public loc_770b70
public loc_770b76
public loc_770b97
public loc_770ba0
public loc_770ba9
public loc_770baf
public loc_770bb8
public loc_770bc1
public loc_770bf5
public loc_770bfe
public loc_770c01
public loc_770c0d
public loc_770c19
public loc_770c26
public loc_770c30
public loc_770c39
public loc_770c4b
public loc_770c56
public loc_770c80
public loc_770cc0
public loc_770cc7
public loc_770d02
public loc_770d58
public loc_770da5
public loc_770db6
public loc_770ddc
public loc_770df3
public loc_770e01
public loc_770e16
public loc_770e1f
public loc_770e36
public loc_770e54
public loc_770e5e
public loc_770e9b
public loc_770ea2
public loc_770ee2
public loc_770f14
public loc_770f35
public loc_770f71
public loc_770f82
public loc_770fa6
public loc_770fb4
public loc_770fca
public loc_770fcc
public loc_770fcd
.text segment byte public use32 'CODE'
?EmitInstruction@CAssembler@D3DXShader@@IAEJPAVCNode@2@@Z:
push ebp
mov ebp, esp
sub esp, 0Ch
push esi
mov esi, ecx
mov eax, dword ptr [esi + 05Ch]
shl eax, 2
push edi
mov edi, dword ptr [ebp + 8]
xor edx, edx
mov dword ptr [edi + 058h], eax
mov eax, dword ptr [edi + 030h]
inc edx
xor ecx, ecx
cmp eax, 01Fh
mov dword ptr [ebp - 4], edx
mov dword ptr [ebp - 8], ecx
jne short loc_770889
mov dword ptr [ebp - 4], 2
loc_770889:
cmp dword ptr [esi + 078h], ecx
je short loc_7708f5
cmp eax, 01Ah
je short loc_7708e9
cmp eax, 019h
je short loc_7708e9
cmp eax, 01Ch
je short loc_7708e9
cmp eax, 01Eh
je short loc_7708e9
cmp eax, 014h
je short loc_7708bb
cmp eax, 015h
je short loc_7708bb
cmp eax, 016h
je short loc_7708bb
cmp eax, 017h
je short loc_7708bb
cmp eax, 018h
jne short loc_7708f5
loc_7708bb:
mov eax, dword ptr [edi + 048h]
cmp eax, ecx
je short loc_7708f5
cmp dword ptr [eax + 010h], ecx
jne short loc_7708f5
push offset aMatricesCannot
push 07EAh
loc_7708d1:
add edi, 010h
push edi
push dword ptr [esi]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
mov eax, 080004005h
jmp near ptr loc_770fcd
loc_7708e9:
push offset aCallCallnzLabe
push 07E9h
jmp short loc_7708d1
loc_7708f5:
push ebx
mov ebx, dword ptr [edi + 03Ch]
cmp ebx, ecx
je near ptr loc_7709a5
cmp dword ptr [ebx + 4], 012h
jne near ptr loc_7709a5
inc dword ptr [ebp - 4]
cmp dword ptr [ebx + 010h], -1
jne short loc_770917
mov dword ptr [ebp - 8], edx
loc_770917:
cmp dword ptr [ebx + 014h], ecx
je short loc_77093b
push offset aSourceModifier
push 07DEh
lea eax, [edi + 010h]
push eax
push dword ptr [esi]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
mov dword ptr [esi + 04Ch], 1
loc_77093b:
mov ebx, dword ptr [ebx + 028h]
test ebx, ebx
je short loc_7709a5
mov eax, dword ptr [esi + 038h]
cmp eax, 4
jl short loc_770986
cmp eax, 5
jg short loc_770986
cmp dword ptr [ebx + 010h], -1
jne short loc_77095c
mov dword ptr [ebp - 8], 1
loc_77095c:
cmp dword ptr [ebx + 028h], 0
je short loc_770981
push offset aOnlyOneAddress
push 07D9h
lea eax, [edi + 010h]
push eax
push dword ptr [esi]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
mov dword ptr [esi + 04Ch], 1
loc_770981:
inc dword ptr [ebp - 4]
jmp short loc_7709a5
loc_770986:
push offset aRelativeAddres
push 07D8h
lea eax, [edi + 010h]
push eax
push dword ptr [esi]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
mov dword ptr [esi + 04Ch], 1
loc_7709a5:
mov eax, dword ptr [edi + 040h]
test eax, eax
je near ptr loc_770a54
cmp dword ptr [eax + 4], 012h
jne near ptr loc_770a54
mov eax, dword ptr [esi + 038h]
test eax, eax
jl short loc_7709c6
cmp eax, 1
jle short loc_7709d0
loc_7709c6:
cmp eax, 6
jl short loc_7709ef
cmp eax, 0Ah
jg short loc_7709ef
loc_7709d0:
push offset aPredicatesAreN
push 07E5h
lea eax, [edi + 010h]
push eax
push dword ptr [esi]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
mov dword ptr [esi + 04Ch], 1
loc_7709ef:
mov ebx, dword ptr [edi + 040h]
inc dword ptr [ebp - 4]
cmp dword ptr [ebx + 010h], -1
jne short loc_770a02
mov dword ptr [ebp - 8], 1
loc_770a02:
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_770a2f
cmp eax, 0D000000h
je short loc_770a2f
push offset aSourceModifi_0
push 07E3h
lea eax, [edi + 010h]
push eax
push dword ptr [esi]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
mov dword ptr [esi + 04Ch], 1
loc_770a2f:
cmp dword ptr [ebx + 028h], 0
je short loc_770a54
push offset aRelativeAddr_0
push 07E4h
lea eax, [edi + 010h]
push eax
push dword ptr [esi]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
mov dword ptr [esi + 04Ch], 1
loc_770a54:
and dword ptr [ebp + 8], 0
lea eax, [edi + 044h]
mov ebx, eax
loc_770a5d:
mov ecx, dword ptr [ebx]
test ecx, ecx
je short loc_770ad3
mov eax, dword ptr [edi + 030h]
inc dword ptr [ebp - 4]
cmp eax, 051h
je short loc_770ac7
cmp eax, 030h
je short loc_770ac7
cmp eax, 02Fh
je short loc_770ac7
cmp dword ptr [ecx + 010h], -1
jne short loc_770a85
mov dword ptr [ebp - 8], 1
loc_770a85:
mov eax, dword ptr [ecx + 028h]
test eax, eax
je short loc_770ac7
cmp dword ptr [eax + 010h], -1
jne short loc_770a99
mov dword ptr [ebp - 8], 1
loc_770a99:
cmp dword ptr [eax + 028h], 0
je short loc_770abe
push offset aOnlyOneAddress
push 07D9h
lea eax, [edi + 010h]
push eax
push dword ptr [esi]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
mov dword ptr [esi + 04Ch], 1
loc_770abe:
cmp dword ptr [esi + 038h], 0
je short loc_770ac7
inc dword ptr [ebp - 4]
loc_770ac7:
inc dword ptr [ebp + 8]
add ebx, 4
cmp dword ptr [ebp + 8], 4
jb short loc_770a5d
loc_770ad3:
push dword ptr [ebp - 4]
mov ecx, esi
call near ptr ?Assure@CAssembler@D3DXShader@@IAEJI@Z
test eax, eax
jl near ptr loc_770fcc
mov eax, dword ptr [esi + 05Ch]
add eax, dword ptr [ebp - 4]
mov ebx, dword ptr [edi + 030h]
cmp ebx, 3
mov dword ptr [ebp - 0Ch], eax
jne near ptr loc_770c01
mov eax, dword ptr [esi + 038h]
test eax, eax
jl short loc_770b06
cmp eax, 5
jle short loc_770b18
loc_770b06:
cmp eax, 0Ah
jl near ptr loc_770c01
cmp eax, 0Eh
jg near ptr loc_770c01
loc_770b18:
mov eax, dword ptr [edi + 048h]
mov ecx, dword ptr [eax + 014h]
mov edx, 07000000h
cmp ecx, edx
push 2
pop ebx
ja near ptr loc_770bc1
je near ptr loc_770bb8
test ecx, ecx
je short loc_770baf
cmp ecx, 01000000h
je short loc_770ba9
mov edx, 02000000h
cmp ecx, edx
je short loc_770ba0
cmp ecx, 03000000h
je near ptr loc_770bfe
mov edx, 04000000h
cmp ecx, edx
je short loc_770b97
cmp ecx, 05000000h
je near ptr loc_770bfe
cmp ecx, 06000000h
loc_770b70:
jne near ptr loc_770c01
loc_770b76:
push offset aSourceModifi_1
push 07DDh
lea eax, [edi + 010h]
push eax
push dword ptr [esi]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
mov dword ptr [esi + 04Ch], 1
jmp short loc_770c01
loc_770b97:
mov dword ptr [eax + 014h], 05000000h
jmp short loc_770c01
loc_770ba0:
mov dword ptr [eax + 014h], 03000000h
jmp short loc_770c01
loc_770ba9:
and dword ptr [eax + 014h], 0
jmp short loc_770c01
loc_770baf:
mov dword ptr [eax + 014h], 01000000h
jmp short loc_770c01
loc_770bb8:
mov dword ptr [eax + 014h], 08000000h
jmp short loc_770c01
loc_770bc1:
cmp ecx, 08000000h
je short loc_770bfe
cmp ecx, 09000000h
je short loc_770b76
cmp ecx, 0A000000h
je short loc_770b76
mov edx, 0B000000h
cmp ecx, edx
je short loc_770bf5
cmp ecx, 0C000000h
je short loc_770bfe
cmp ecx, 0D000000h
jmp near ptr loc_770b70
loc_770bf5:
mov dword ptr [eax + 014h], 0C000000h
jmp short loc_770c01
loc_770bfe:
mov dword ptr [eax + 014h], edx
loc_770c01:
cmp dword ptr [edi + 054h], 0
je short loc_770c0d
or ebx, 040000000h
loc_770c0d:
cmp dword ptr [edi + 040h], 0
je short loc_770c19
or ebx, 010000000h
loc_770c19:
mov eax, dword ptr [esi + 038h]
cmp eax, 1
jl short loc_770c26
cmp eax, 5
jle short loc_770c30
loc_770c26:
cmp eax, 0Ah
jl short loc_770c39
cmp eax, 0Eh
jg short loc_770c39
loc_770c30:
mov eax, dword ptr [ebp - 4]
dec eax
shl eax, 018h
or ebx, eax
loc_770c39:
mov eax, dword ptr [edi + 030h]
cmp eax, 029h
je short loc_770c4b
cmp eax, 02Dh
je short loc_770c4b
cmp eax, 05Eh
jne short loc_770c56
loc_770c4b:
mov eax, dword ptr [edi + 038h]
and eax, 7
shl eax, 010h
or ebx, eax
loc_770c56:
mov eax, dword ptr [esi + 05Ch]
mov ecx, dword ptr [esi + 058h]
mov dword ptr [ecx + eax*4], ebx
inc dword ptr [esi + 05Ch]
cmp dword ptr [edi + 030h], 01Fh
mov eax, dword ptr [esi + 05Ch]
jne short loc_770c80
mov ecx, dword ptr [edi + 038h]
mov edx, dword ptr [esi + 058h]
or ecx, 080000000h
mov dword ptr [edx + eax*4], ecx
inc dword ptr [esi + 05Ch]
mov eax, dword ptr [esi + 05Ch]
loc_770c80:
mov ecx, dword ptr [edi + 03Ch]
test ecx, ecx
je near ptr loc_770d58
cmp dword ptr [ecx + 4], 012h
jne near ptr loc_770d58
cmp dword ptr [esi + 038h], 0
mov ebx, 0F0000h
jne short loc_770cc7
cmp dword ptr [ecx + 020h], ebx
jne short loc_770cc7
mov eax, dword ptr [edi + 030h]
cmp eax, 015h
je short loc_770cc0
cmp eax, 017h
je short loc_770cc0
cmp eax, 018h
jne short loc_770cc7
mov dword ptr [ecx + 020h], 030000h
jmp short loc_770cc7
loc_770cc0:
mov dword ptr [ecx + 020h], 070000h
loc_770cc7:
mov edx, dword ptr [ecx + 010h]
mov eax, edx
or eax, 0FFFFFFF8h
and edx, 018h
shl eax, 014h
or eax, edx
mov edx, dword ptr [edi + 034h]
and edx, 0FF00000h
shl eax, 8
or eax, edx
mov edx, dword ptr [ecx + 018h]
and edx, 07FFh
or eax, edx
mov edx, dword ptr [ecx + 020h]
and edx, ebx
or eax, edx
cmp dword ptr [ecx + 028h], 0
je short loc_770d02
or eax, 02000h
loc_770d02:
mov edx, dword ptr [esi + 05Ch]
mov ebx, dword ptr [esi + 058h]
mov dword ptr [ebx + edx*4], eax
inc dword ptr [esi + 05Ch]
mov ecx, dword ptr [ecx + 028h]
test ecx, ecx
mov eax, dword ptr [esi + 05Ch]
je short loc_770d58
mov edx, dword ptr [ecx + 010h]
mov ebx, edx
or ebx, 0FFFFFFF8h
shl ebx, 014h
and edx, 018h
or ebx, edx
mov edx, dword ptr [ecx + 014h]
shl ebx, 8
and edx, 0F000000h
or ebx, edx
mov edx, dword ptr [ecx + 018h]
mov ecx, dword ptr [ecx + 024h]
and edx, 07FFh
and ecx, 0FF0000h
or ebx, edx
or ebx, ecx
mov ecx, dword ptr [esi + 058h]
mov dword ptr [ecx + eax*4], ebx
inc dword ptr [esi + 05Ch]
mov eax, dword ptr [esi + 05Ch]
loc_770d58:
mov ecx, dword ptr [edi + 040h]
test ecx, ecx
je short loc_770da5
cmp dword ptr [ecx + 4], 012h
jne short loc_770da5
mov edx, dword ptr [ecx + 010h]
mov ebx, edx
or ebx, 0FFFFFFF8h
shl ebx, 014h
and edx, 018h
or ebx, edx
mov edx, dword ptr [ecx + 014h]
shl ebx, 8
and edx, 0F000000h
or ebx, edx
mov edx, dword ptr [ecx + 018h]
mov ecx, dword ptr [ecx + 024h]
and edx, 07FFh
and ecx, 0FF0000h
or ebx, edx
or ebx, ecx
mov ecx, dword ptr [esi + 058h]
mov dword ptr [ecx + eax*4], ebx
inc dword ptr [esi + 05Ch]
mov eax, dword ptr [esi + 05Ch]
loc_770da5:
mov ecx, dword ptr [edi + 030h]
cmp ecx, 051h
jne short loc_770df3
and dword ptr [ebp + 8], 0
lea ecx, [edi + 044h]
mov ebx, ecx
loc_770db6:
mov ecx, dword ptr [ebx]
test ecx, ecx
je near ptr loc_770f82
mov edx, dword ptr [ecx + 010h]
cmp edx, 5
jl short loc_770ddc
cmp edx, 8
jg short loc_770ddc
fld qword ptr [ecx + 018h]
mov ecx, dword ptr [esi + 058h]
fstp dword ptr [ebp - 4]
mov edx, dword ptr [ebp - 4]
mov dword ptr [ecx + eax*4], edx
loc_770ddc:
inc dword ptr [esi + 05Ch]
inc dword ptr [ebp + 8]
mov eax, dword ptr [esi + 05Ch]
add ebx, 4
cmp dword ptr [ebp + 8], 4
jb short loc_770db6
jmp near ptr loc_770f82
loc_770df3:
cmp ecx, 030h
jne short loc_770e36
and dword ptr [ebp + 8], 0
lea ecx, [edi + 044h]
mov ebx, ecx
loc_770e01:
mov ecx, dword ptr [ebx]
test ecx, ecx
je near ptr loc_770f82
mov edx, dword ptr [ecx + 010h]
dec edx
dec edx
je short loc_770e16
dec edx
dec edx
jne short loc_770e1f
loc_770e16:
mov edx, dword ptr [esi + 058h]
mov ecx, dword ptr [ecx + 018h]
mov dword ptr [edx + eax*4], ecx
loc_770e1f:
inc dword ptr [esi + 05Ch]
inc dword ptr [ebp + 8]
mov eax, dword ptr [esi + 05Ch]
add ebx, 4
cmp dword ptr [ebp + 8], 4
jb short loc_770e01
jmp near ptr loc_770f82
loc_770e36:
cmp ecx, 02Fh
jne short loc_770e54
mov ecx, dword ptr [edi + 044h]
xor edx, edx
cmp dword ptr [ecx + 018h], edx
mov ecx, dword ptr [esi + 058h]
setne dl
mov dword ptr [ecx + eax*4], edx
inc dword ptr [esi + 05Ch]
jmp near ptr loc_770f82
loc_770e54:
and dword ptr [ebp + 8], 0
lea eax, [edi + 044h]
mov dword ptr [ebp - 4], eax
loc_770e5e:
mov eax, dword ptr [ebp - 4]
mov eax, dword ptr [eax]
test eax, eax
je near ptr loc_770f82
cmp dword ptr [esi + 038h], 0
jne short loc_770ea2
cmp dword ptr [eax + 024h], 0E40000h
jne short loc_770ea2
mov ecx, dword ptr [edi + 030h]
cmp ecx, 6
je short loc_770e9b
cmp ecx, 7
je short loc_770e9b
cmp ecx, 0Eh
je short loc_770e9b
cmp ecx, 04Eh
je short loc_770e9b
cmp ecx, 0Fh
je short loc_770e9b
cmp ecx, 04Fh
jne short loc_770ea2
loc_770e9b:
mov dword ptr [eax + 024h], 0FF0000h
loc_770ea2:
mov edx, dword ptr [eax + 010h]
mov ecx, edx
or ecx, 0FFFFFFF8h
and edx, 018h
shl ecx, 014h
or ecx, edx
mov edx, dword ptr [eax + 014h]
and edx, 0F000000h
shl ecx, 8
or ecx, edx
mov edx, dword ptr [eax + 018h]
and edx, 07FFh
or ecx, edx
mov edx, dword ptr [eax + 024h]
and edx, 0FF0000h
or ecx, edx
cmp dword ptr [eax + 028h], 0
je short loc_770ee2
or ecx, 02000h
loc_770ee2:
mov edx, dword ptr [esi + 05Ch]
mov ebx, dword ptr [esi + 058h]
mov dword ptr [ebx + edx*4], ecx
inc dword ptr [esi + 05Ch]
mov eax, dword ptr [eax + 028h]
mov edx, dword ptr [esi + 05Ch]
xor ecx, ecx
cmp eax, ecx
je short loc_770f71
cmp dword ptr [esi + 038h], ecx
jne short loc_770f35
cmp dword ptr [eax + 010h], 3
jne short loc_770f14
cmp dword ptr [eax + 014h], ecx
jne short loc_770f14
cmp dword ptr [eax + 018h], ecx
jne short loc_770f14
cmp dword ptr [eax + 024h], ecx
je short loc_770f71
loc_770f14:
push offset aOnlyA0_xIsAllo
push 07D7h
lea eax, [edi + 010h]
push eax
push dword ptr [esi]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
mov dword ptr [esi + 04Ch], 1
jmp short loc_770f71
loc_770f35:
mov ecx, dword ptr [eax + 010h]
mov ebx, ecx
or ebx, 0FFFFFFF8h
shl ebx, 014h
and ecx, 018h
or ebx, ecx
mov ecx, dword ptr [eax + 014h]
shl ebx, 8
and ecx, 0F000000h
or ebx, ecx
mov ecx, dword ptr [eax + 018h]
mov eax, dword ptr [eax + 024h]
and ecx, 07FFh
and eax, 0FF0000h
or ebx, ecx
or ebx, eax
mov eax, dword ptr [esi + 058h]
mov dword ptr [eax + edx*4], ebx
inc dword ptr [esi + 05Ch]
loc_770f71:
inc dword ptr [ebp + 8]
add dword ptr [ebp - 4], 4
cmp dword ptr [ebp + 8], 4
jb near ptr loc_770e5e
loc_770f82:
mov eax, dword ptr [esi + 05Ch]
cmp eax, dword ptr [ebp - 0Ch]
je short loc_770fa6
push offset aInternalErrorI
push 0
lea eax, [edi + 010h]
push eax
push dword ptr [esi]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
mov dword ptr [esi + 04Ch], 1
loc_770fa6:
cmp dword ptr [ebp - 8], 0
je short loc_770fb4
mov eax, dword ptr [esi + 05Ch]
mov dword ptr [esi + 064h], eax
jmp short loc_770fca
loc_770fb4:
add edi, 010h
push edi
mov ecx, esi
call near ptr ?Validate@CAssembler@D3DXShader@@IAEJPAUD3DXTOKEN@2@@Z
test eax, eax
jge short loc_770fca
mov dword ptr [esi + 050h], 1
loc_770fca:
xor eax, eax
loc_770fcc:
pop ebx
loc_770fcd:
pop edi
pop esi
leave
ret 4
.text ends
end
