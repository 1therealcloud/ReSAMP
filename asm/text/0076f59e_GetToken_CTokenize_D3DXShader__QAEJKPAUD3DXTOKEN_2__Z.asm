.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?LexChar@CTokenize@D3DXShader@@IAEIPBDPAI@Z:near
extern ?LexDecimal@CTokenize@D3DXShader@@IAEIPBDPAI@Z:near
extern ?LexFloat@CTokenize@D3DXShader@@IAEIPBDPAN@Z:near
extern ?LexFloatSuffix@CTokenize@D3DXShader@@IAEIPBDPAUD3DXTOKEN@2@@Z:near
extern ?LexHex@CTokenize@D3DXShader@@IAEIPBDPAI@Z:near
extern ?LexIdentifier@CTokenize@D3DXShader@@IAEIPBDPAPBD@Z:near
extern ?LexIntegerSuffix@CTokenize@D3DXShader@@IAEIPBDPAUD3DXTOKEN@2@@Z:near
extern ?LexOctal@CTokenize@D3DXShader@@IAEIPBDPAI@Z:near
extern ?LexOperator@CTokenize@D3DXShader@@IAEIPBDPAD@Z:near
extern ?LexString@CTokenize@D3DXShader@@IAEIPBDPAPBD@Z:near
extern ?LexVersion@CTokenize@D3DXShader@@IAEIPBDPAK@Z:near
extern ?SkipWhitespace@CTokenize@D3DXShader@@QAEHXZ:near
public ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z
public loc_76f5d0
public loc_76f5ee
public loc_76f618
public loc_76f634
public loc_76f699
public loc_76f6b1
public loc_76f6cc
public loc_76f6e3
public loc_76f6f6
public loc_76f6f8
.text segment byte public use32 'CODE'
?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z:
mov eax, dword ptr [esp + 4]
push ebx
push esi
mov esi, ecx
mov dword ptr [esi + 028h], eax
mov eax, dword ptr [esi + 018h]
push edi
mov edi, dword ptr [esp + 014h]
mov dword ptr [edi + 010h], eax
mov eax, dword ptr [esi + 01Ch]
xor ebx, ebx
mov dword ptr [edi + 014h], eax
call near ptr ?SkipWhitespace@CTokenize@D3DXShader@@QAEHXZ
test eax, eax
je short loc_76f5d0
mov dword ptr [edi], 0Ch
jmp near ptr loc_76f6f8
loc_76f5d0:
mov eax, dword ptr [esi + 018h]
mov dword ptr [edi + 010h], eax
mov eax, dword ptr [esi + 01Ch]
mov dword ptr [edi + 014h], eax
mov eax, dword ptr [esi]
cmp eax, dword ptr [esi + 4]
jb short loc_76f5ee
mov dword ptr [edi], 0Dh
jmp near ptr loc_76f6f8
loc_76f5ee:
lea ecx, [edi + 8]
push ecx
push eax
mov ecx, esi
call near ptr ?LexFloat@CTokenize@D3DXShader@@IAEIPBDPAN@Z
mov ebx, eax
test ebx, ebx
mov ecx, esi
je short loc_76f618
mov dword ptr [edi], 5
mov eax, dword ptr [esi]
push edi
add eax, ebx
push eax
call near ptr ?LexFloatSuffix@CTokenize@D3DXShader@@IAEIPBDPAUD3DXTOKEN@2@@Z
jmp near ptr loc_76f6f6
loc_76f618:
lea eax, [edi + 8]
push eax
push dword ptr [esi]
call near ptr ?LexChar@CTokenize@D3DXShader@@IAEIPBDPAI@Z
mov ebx, eax
test ebx, ebx
je short loc_76f634
mov dword ptr [edi], 2
jmp near ptr loc_76f6f8
loc_76f634:
lea eax, [edi + 8]
push eax
push dword ptr [esi]
mov ecx, esi
call near ptr ?LexHex@CTokenize@D3DXShader@@IAEIPBDPAI@Z
mov ebx, eax
test ebx, ebx
jne near ptr loc_76f6e3
lea eax, [edi + 8]
push eax
push dword ptr [esi]
mov ecx, esi
call near ptr ?LexOctal@CTokenize@D3DXShader@@IAEIPBDPAI@Z
mov ebx, eax
test ebx, ebx
jne near ptr loc_76f6e3
lea eax, [edi + 8]
push eax
push dword ptr [esi]
mov ecx, esi
call near ptr ?LexDecimal@CTokenize@D3DXShader@@IAEIPBDPAI@Z
mov ebx, eax
test ebx, ebx
jne short loc_76f6e3
lea eax, [edi + 8]
push eax
push dword ptr [esi]
mov ecx, esi
call near ptr ?LexString@CTokenize@D3DXShader@@IAEIPBDPAPBD@Z
mov ebx, eax
test ebx, ebx
je short loc_76f699
mov eax, dword ptr [esi]
xor ecx, ecx
cmp byte ptr [eax], 022h
setne cl
add ecx, 0Ah
mov dword ptr [edi], ecx
jmp short loc_76f6f8
loc_76f699:
lea eax, [edi + 8]
push eax
push dword ptr [esi]
mov ecx, esi
call near ptr ?LexVersion@CTokenize@D3DXShader@@IAEIPBDPAK@Z
mov ebx, eax
test ebx, ebx
je short loc_76f6b1
and dword ptr [edi], 0
jmp short loc_76f6f8
loc_76f6b1:
lea eax, [edi + 8]
push eax
push dword ptr [esi]
mov ecx, esi
call near ptr ?LexIdentifier@CTokenize@D3DXShader@@IAEIPBDPAPBD@Z
mov ebx, eax
test ebx, ebx
je short loc_76f6cc
mov dword ptr [edi], 9
jmp short loc_76f6f8
loc_76f6cc:
lea eax, [edi + 8]
push eax
push dword ptr [esi]
mov ecx, esi
call near ptr ?LexOperator@CTokenize@D3DXShader@@IAEIPBDPAD@Z
mov ebx, eax
mov dword ptr [edi], 1
jmp short loc_76f6f8
loc_76f6e3:
mov dword ptr [edi], 2
mov eax, dword ptr [esi]
push edi
add eax, ebx
push eax
mov ecx, esi
call near ptr ?LexIntegerSuffix@CTokenize@D3DXShader@@IAEIPBDPAUD3DXTOKEN@2@@Z
loc_76f6f6:
add ebx, eax
loc_76f6f8:
mov eax, dword ptr [esi]
mov dword ptr [edi + 018h], eax
mov dword ptr [edi + 01Ch], ebx
add dword ptr [esi], ebx
pop edi
pop esi
xor eax, eax
pop ebx
ret 8
.text ends
end
