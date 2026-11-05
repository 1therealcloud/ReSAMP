.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CNodeToken@D3DXShader@@QAE@PBUD3DXTOKEN@1@@Z:near
extern ??0CTokenize@D3DXShader@@QAE@XZ:near
extern ??1CTokenize@D3DXShader@@QAE@XZ:near
extern ??_GCPPDefine@D3DXShader@@QAEPAXI@Z:near
extern ?AddDefine@CPreProcessor@D3DXShader@@IAEJPAVCPPDefine@2@@Z:near
extern ?DoDefine@CPreProcessor@D3DXShader@@IAEJPBDH@Z:near
extern ?Initialize@CTokenize@D3DXShader@@QAEJPBXIPBDIPAVCTAlloc@2@PAVCTErrors@2@@Z:near
extern _Znwj:near
extern aD3dx:byte
extern aD3dx_version:byte
extern aDirect3d:byte
extern aDirect3d_versi:byte
public ?InitializeDefines@CPreProcessor@D3DXShader@@IAEJPBU_D3DXMACRO@@@Z
public loc_76d3be
public loc_76d3c1
public loc_76d3fe
public loc_76d401
public loc_76d44e
public loc_76d451
public loc_76d473
public loc_76d475
public loc_76d4bc
public loc_76d4bf
public loc_76d4dd
public loc_76d4df
public loc_76d4e9
public loc_76d4f0
public loc_76d520
public loc_76d528
public loc_76d52a
public loc_76d541
public loc_76d54a
public loc_76d54d
public loc_76d55c
public loc_76d568
public loc_76d56a
public loc_76d59b
.text segment byte public use32 'CODE'
?InitializeDefines@CPreProcessor@D3DXShader@@IAEJPBU_D3DXMACRO@@@Z:
push ebp
mov ebp, esp
sub esp, 064h
push ebx
push esi
push edi
mov esi, ecx
mov eax, dword ptr [esi + 054h]
push 8
mov dword ptr [ebp - 0Ch], eax
pop ecx
xor eax, eax
lea edi, [ebp - 02Ch]
push 010h
mov dword ptr [ebp - 8], esi
rep stosd
call near ptr _Znwj
xor ebx, ebx
cmp eax, ebx
pop ecx
je short loc_76d3be
mov dword ptr [eax], offset aDirect3d
mov dword ptr [eax + 4], ebx
mov dword ptr [eax + 8], ebx
mov dword ptr [eax + 0Ch], ebx
mov dword ptr [ebp - 4], eax
jmp short loc_76d3c1
loc_76d3be:
mov dword ptr [ebp - 4], ebx
loc_76d3c1:
cmp dword ptr [ebp - 4], ebx
je near ptr loc_76d4e9
push dword ptr [ebp - 4]
mov ecx, esi
call near ptr ?AddDefine@CPreProcessor@D3DXShader@@IAEJPAVCPPDefine@2@@Z
mov esi, eax
cmp esi, ebx
jl near ptr loc_76d52a
push 010h
call near ptr _Znwj
cmp eax, ebx
pop ecx
je short loc_76d3fe
mov dword ptr [eax], offset aD3dx
mov dword ptr [eax + 4], ebx
mov dword ptr [eax + 8], ebx
mov dword ptr [eax + 0Ch], ebx
mov dword ptr [ebp - 4], eax
jmp short loc_76d401
loc_76d3fe:
mov dword ptr [ebp - 4], ebx
loc_76d401:
cmp dword ptr [ebp - 4], ebx
je near ptr loc_76d4e9
push dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 8]
call near ptr ?AddDefine@CPreProcessor@D3DXShader@@IAEJPAVCPPDefine@2@@Z
mov esi, eax
cmp esi, ebx
jl near ptr loc_76d52a
mov edi, 0900h
push 010h
mov dword ptr [ebp - 02Ch], 2
mov dword ptr [ebp - 024h], edi
call near ptr _Znwj
cmp eax, ebx
pop ecx
je short loc_76d44e
mov dword ptr [eax], offset aDirect3d_versi
mov dword ptr [eax + 4], ebx
mov dword ptr [eax + 8], ebx
mov dword ptr [eax + 0Ch], ebx
mov dword ptr [ebp - 4], eax
jmp short loc_76d451
loc_76d44e:
mov dword ptr [ebp - 4], ebx
loc_76d451:
cmp dword ptr [ebp - 4], ebx
je near ptr loc_76d4e9
push 030h
call near ptr _Znwj
cmp eax, ebx
pop ecx
je short loc_76d473
lea ecx, [ebp - 02Ch]
push ecx
mov ecx, eax
call near ptr ??0CNodeToken@D3DXShader@@QAE@PBUD3DXTOKEN@1@@Z
jmp short loc_76d475
loc_76d473:
xor eax, eax
loc_76d475:
cmp eax, ebx
mov ecx, dword ptr [ebp - 4]
mov dword ptr [ecx + 8], eax
je short loc_76d4e9
push ecx
mov ecx, dword ptr [ebp - 8]
call near ptr ?AddDefine@CPreProcessor@D3DXShader@@IAEJPAVCPPDefine@2@@Z
mov esi, eax
cmp esi, ebx
jl near ptr loc_76d52a
push 010h
mov dword ptr [ebp - 02Ch], 2
mov dword ptr [ebp - 024h], edi
call near ptr _Znwj
cmp eax, ebx
pop ecx
je short loc_76d4bc
mov dword ptr [eax], offset aD3dx_version
mov dword ptr [eax + 4], ebx
mov dword ptr [eax + 8], ebx
mov dword ptr [eax + 0Ch], ebx
mov dword ptr [ebp - 4], eax
jmp short loc_76d4bf
loc_76d4bc:
mov dword ptr [ebp - 4], ebx
loc_76d4bf:
cmp dword ptr [ebp - 4], ebx
je short loc_76d4e9
push 030h
call near ptr _Znwj
cmp eax, ebx
pop ecx
je short loc_76d4dd
lea ecx, [ebp - 02Ch]
push ecx
mov ecx, eax
call near ptr ??0CNodeToken@D3DXShader@@QAE@PBUD3DXTOKEN@1@@Z
jmp short loc_76d4df
loc_76d4dd:
xor eax, eax
loc_76d4df:
cmp eax, ebx
mov ecx, dword ptr [ebp - 4]
mov dword ptr [ecx + 8], eax
jne short loc_76d4f0
loc_76d4e9:
mov esi, 08007000Eh
jmp short loc_76d52a
loc_76d4f0:
push dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 8]
call near ptr ?AddDefine@CPreProcessor@D3DXShader@@IAEJPAVCPPDefine@2@@Z
mov esi, eax
cmp esi, ebx
jl short loc_76d52a
mov edi, dword ptr [ebp + 8]
cmp edi, ebx
mov dword ptr [ebp - 4], ebx
je short loc_76d528
lea ecx, [ebp - 064h]
call near ptr ??0CTokenize@D3DXShader@@QAE@XZ
mov esi, dword ptr [ebp - 8]
lea eax, [ebp - 064h]
mov dword ptr [esi + 054h], eax
cmp dword ptr [edi], ebx
jne short loc_76d54d
loc_76d520:
lea ecx, [ebp - 064h]
call near ptr ??1CTokenize@D3DXShader@@QAE@XZ
loc_76d528:
xor esi, esi
loc_76d52a:
mov ecx, dword ptr [ebp - 8]
mov eax, dword ptr [ebp - 0Ch]
mov dword ptr [ecx + 054h], eax
mov ecx, dword ptr [ebp - 4]
cmp ecx, ebx
je short loc_76d541
push 1
call near ptr ??_GCPPDefine@D3DXShader@@QAEPAXI@Z
loc_76d541:
pop edi
mov eax, esi
pop esi
pop ebx
leave
ret 4
loc_76d54a:
mov esi, dword ptr [ebp - 8]
loc_76d54d:
mov edx, dword ptr [edi + 4]
cmp edx, ebx
je short loc_76d568
mov eax, edx
lea ecx, [eax + 1]
mov dword ptr [ebp + 8], ecx
loc_76d55c:
mov cl, byte ptr [eax]
inc eax
db 03Ah,0CBh ; cmp cl, bl
jne short loc_76d55c
sub eax, dword ptr [ebp + 8]
jmp short loc_76d56a
loc_76d568:
xor eax, eax
loc_76d56a:
lea ecx, [esi + 4]
push ecx
push esi
push ebx
push ebx
push eax
push edx
lea ecx, [ebp - 064h]
call near ptr ?Initialize@CTokenize@D3DXShader@@QAEJPBXIPBDIPAVCTAlloc@2@PAVCTErrors@2@@Z
mov esi, eax
cmp esi, ebx
jl short loc_76d59b
mov ecx, dword ptr [ebp - 8]
push ebx
push dword ptr [edi]
call near ptr ?DoDefine@CPreProcessor@D3DXShader@@IAEJPBDH@Z
mov esi, eax
cmp esi, ebx
jl short loc_76d59b
add edi, 8
cmp dword ptr [edi], ebx
jne short loc_76d54a
jmp short loc_76d520
loc_76d59b:
lea ecx, [ebp - 064h]
call near ptr ??1CTokenize@D3DXShader@@QAE@XZ
jmp short loc_76d52a
.text ends
end
