.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CNodeToken@D3DXShader@@QAE@PBUD3DXTOKEN@1@@Z:near
extern ??_GCPPDefine@D3DXShader@@QAEPAXI@Z:near
extern ?AddDefine@CPreProcessor@D3DXShader@@IAEJPAVCPPDefine@2@@Z:near
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z:near
extern ?SyntaxError@CTErrors@D3DXShader@@QAEJIPAUD3DXTOKEN@2@@Z:near
extern _Znwj:near
extern aDuplicateMacro:byte
extern unk_8689c4:byte
extern unk_877924:byte
public ?DoDefine@CPreProcessor@D3DXShader@@IAEJPBDH@Z
public loc_76c91b
public loc_76c91f
public loc_76c972
public loc_76c976
public loc_76c99c
public loc_76c9a2
public loc_76c9c0
public loc_76c9c4
public loc_76c9c9
public loc_76c9d0
public loc_76c9d6
public loc_76c9f0
public loc_76ca06
public loc_76ca08
public loc_76ca61
public loc_76ca6d
public loc_76ca74
public loc_76ca93
public loc_76ca9a
public loc_76cad5
public loc_76caea
public loc_76cb0c
public loc_76cb0e
public loc_76cb20
public loc_76cb27
public loc_76cb46
public loc_76cb55
.text segment byte public use32 'CODE'
?DoDefine@CPreProcessor@D3DXShader@@IAEJPBDH@Z:
push ecx
push ebx
push ebp
push esi
push edi
push 010h
mov ebp, ecx
call near ptr _Znwj
pop ecx
xor ecx, ecx
cmp eax, ecx
je short loc_76c91b
mov edx, dword ptr [esp + 018h]
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [esp + 018h], eax
jmp short loc_76c91f
loc_76c91b:
mov dword ptr [esp + 018h], ecx
loc_76c91f:
mov edi, dword ptr [esp + 018h]
cmp edi, ecx
je near ptr loc_76cb20
cmp dword ptr [esp + 01Ch], ecx
je near ptr loc_76ca93
mov ecx, dword ptr [ebp + 054h]
mov eax, dword ptr [ecx]
cmp eax, dword ptr [ecx + 4]
jae near ptr loc_76ca93
cmp byte ptr [eax], 028h
jne near ptr loc_76ca93
lea ebx, [ebp + 060h]
push ebx
push dword ptr [ebp + 080h]
add edi, 4
mov dword ptr [esp + 018h], edi
mov dword ptr [esp + 024h], edi
call near ptr ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z
mov esi, eax
test esi, esi
jl near ptr loc_76cb46
jmp short loc_76c976
loc_76c972:
mov edi, dword ptr [esp + 010h]
loc_76c976:
mov ecx, dword ptr [ebp + 054h]
push ebx
push dword ptr [ebp + 080h]
call near ptr ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z
mov esi, eax
test esi, esi
jl near ptr loc_76cb46
cmp dword ptr [ebx], 9
jne near ptr loc_76ca61
mov eax, dword ptr [edi]
jmp short loc_76c9d0
loc_76c99c:
mov esi, dword ptr [eax + 018h]
mov edi, dword ptr [ebp + 068h]
loc_76c9a2:
mov dl, byte ptr [edi]
mov cl, dl
cmp dl, byte ptr [esi]
jne short loc_76c9c4
test cl, cl
je short loc_76c9c0
mov dl, byte ptr [edi + 1]
mov cl, dl
cmp dl, byte ptr [esi + 1]
jne short loc_76c9c4
inc edi
inc edi
inc esi
inc esi
test cl, cl
jne short loc_76c9a2
loc_76c9c0:
xor ecx, ecx
jmp short loc_76c9c9
loc_76c9c4:
sbb ecx, ecx
sbb ecx, -1
loc_76c9c9:
test ecx, ecx
je short loc_76c9d6
mov eax, dword ptr [eax + 0Ch]
loc_76c9d0:
test eax, eax
jne short loc_76c99c
jmp short loc_76c9f0
loc_76c9d6:
push dword ptr [ebp + 068h]
lea eax, [ebp + 4]
push offset aDuplicateMacro
push 05E7h
push ebx
push eax
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 014h
loc_76c9f0:
push 030h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_76ca06
push ebx
mov ecx, eax
call near ptr ??0CNodeToken@D3DXShader@@QAE@PBUD3DXTOKEN@1@@Z
jmp short loc_76ca08
loc_76ca06:
xor eax, eax
loc_76ca08:
test eax, eax
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [ecx], eax
je near ptr loc_76cb20
mov ecx, dword ptr [ebp + 054h]
push ebx
push dword ptr [ebp + 080h]
add eax, 0Ch
mov dword ptr [esp + 024h], eax
call near ptr ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z
mov esi, eax
test esi, esi
jl near ptr loc_76cb46
cmp dword ptr [ebx], 1
jne short loc_76ca61
push 2
lea edi, [ebp + 068h]
mov esi, offset unk_8689c4
pop ecx
xor eax, eax
repe cmpsb
je near ptr loc_76c972
push 2
lea edi, [ebp + 068h]
mov esi, offset unk_877924
pop ecx
xor eax, eax
repe cmpsb
je short loc_76ca93
loc_76ca61:
mov eax, dword ptr [ebx]
cmp eax, 0Ch
je short loc_76ca6d
cmp eax, 0Dh
jne short loc_76ca74
loc_76ca6d:
mov dword ptr [ebp + 028h], 1
loc_76ca74:
push ebx
push 05DCh
lea ecx, [ebp + 4]
call near ptr ?SyntaxError@CTErrors@D3DXShader@@QAEJIPAUD3DXTOKEN@2@@Z
mov dword ptr [ebp + 02Ch], 1
mov esi, 080004005h
jmp near ptr loc_76cb46
loc_76ca93:
mov eax, dword ptr [esp + 018h]
add eax, 8
loc_76ca9a:
mov dword ptr [esp + 01Ch], eax
mov eax, dword ptr [ebp + 044h]
test eax, eax
lea ebx, [ebp + 060h]
je short loc_76cad5
push 8
pop ecx
lea esi, [eax + 010h]
mov edi, ebx
rep movsd
mov ecx, dword ptr [eax + 0Ch]
mov dword ptr [ebp + 044h], ecx
and dword ptr [eax + 0Ch], 0
mov edx, dword ptr [eax]
push 1
mov ecx, eax
call dword ptr [edx]
mov eax, dword ptr [ebp + 054h]
mov ecx, dword ptr [eax + 018h]
mov dword ptr [ebp + 070h], ecx
mov eax, dword ptr [eax + 01Ch]
mov dword ptr [ebp + 074h], eax
jmp short loc_76caea
loc_76cad5:
mov ecx, dword ptr [ebp + 054h]
push ebx
push dword ptr [ebp + 080h]
call near ptr ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z
mov esi, eax
test esi, esi
jl short loc_76cb46
loc_76caea:
mov eax, dword ptr [ebx]
cmp eax, 0Ch
je short loc_76cb27
cmp eax, 0Dh
je short loc_76cb27
push 030h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_76cb0c
push ebx
mov ecx, eax
call near ptr ??0CNodeToken@D3DXShader@@QAE@PBUD3DXTOKEN@1@@Z
jmp short loc_76cb0e
loc_76cb0c:
xor eax, eax
loc_76cb0e:
test eax, eax
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [ecx], eax
je short loc_76cb20
add eax, 0Ch
jmp near ptr loc_76ca9a
loc_76cb20:
mov esi, 08007000Eh
jmp short loc_76cb46
loc_76cb27:
push dword ptr [esp + 018h]
mov ecx, ebp
mov dword ptr [ebp + 028h], 1
call near ptr ?AddDefine@CPreProcessor@D3DXShader@@IAEJPAVCPPDefine@2@@Z
mov esi, eax
test esi, esi
jl short loc_76cb46
and dword ptr [esp + 018h], 0
xor esi, esi
loc_76cb46:
mov ecx, dword ptr [esp + 018h]
test ecx, ecx
je short loc_76cb55
push 1
call near ptr ??_GCPPDefine@D3DXShader@@QAEPAXI@Z
loc_76cb55:
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
pop ecx
ret 8
.text ends
end
