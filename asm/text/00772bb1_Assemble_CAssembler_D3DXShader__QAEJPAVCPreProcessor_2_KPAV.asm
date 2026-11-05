.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CFragmentInfo@D3DXShader@@QAE@XZ:near
extern ??_GCFragmentInfo@D3DXShader@@QAEPAXI@Z:near
extern ?Begin@CPreProcessor@D3DXShader@@QAEJK@Z:near
extern ?Emit@CAssembler@D3DXShader@@IAEJK@Z:near
extern ?EmitDebugInfo@CAssembler@D3DXShader@@IAEJXZ:near
extern ?EmitFragmentInfo@CAssembler@D3DXShader@@IAEJXZ:near
extern ?End@CPreProcessor@D3DXShader@@QAEJXZ:near
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern ?GetBufferPointer@CPreProcessor@D3DXShader@@QAEJPAPBDPAI@Z:near
extern ?GetErrorCount@CTErrors@D3DXShader@@QAEIXZ:near
extern ?GetFileLine@CPreProcessor@D3DXShader@@QAEJPAPBDPAI@Z:near
extern ?GetShaderCode@CAssembler@D3DXShader@@IAEJPAPAUID3DXBuffer@@@Z:near
extern ?Token@CAssembler@D3DXShader@@IAEHXZ:near
extern ?Validate@CAssembler@D3DXShader@@IAEJPAUD3DXTOKEN@2@@Z:near
extern ?ValidationError@CAssembler@D3DXShader@@KGJPBDIKI0PAX@Z:near
extern ?Warning@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern ?d3dxasm_parse@D3DXShader@@YGHXZ:near
extern ModuleName:byte
extern _D3DXGetTargetDescByName@12:near
extern _ZdlPv:near
extern _Znwj:near
extern __imp__GetModuleHandleA@4:byte
extern __imp__GetProcAddress@8:byte
extern __imp__LoadLibraryA@4:byte
extern aDirect3dshader:byte
extern aOnlyVs_1_1Vs_2:byte
extern aPs_1_0IsNoLong:byte
extern aShaderVersionE:byte
extern aUnrecognizedSh:byte
extern aVs_1_0IsNoLong:byte
extern unk_c96438:byte
public ?Assemble@CAssembler@D3DXShader@@QAEJPAVCPreProcessor@2@KPAVCFragmentConstants@2@PAPAUID3DXBuffer@@@Z
public loc_772bd0
public loc_772be4
public loc_772bf3
public loc_772c0a
public loc_772c71
public loc_772c73
public loc_772c84
public loc_772ca6
public loc_772ce0
public loc_772cef
public loc_772cfd
public loc_772d07
public loc_772d30
public loc_772d54
public loc_772dae
public loc_772dba
public loc_772dc6
public loc_772dce
public loc_772dda
public loc_772de6
public loc_772dee
public loc_772df7
public loc_772e28
public loc_772e37
public loc_772e40
public loc_772e49
public loc_772e52
public loc_772e5b
public loc_772e64
public loc_772e6d
public loc_772e74
public loc_772e84
public loc_772e9c
public loc_772eb6
public loc_772ed7
public loc_772f07
public loc_772f49
public loc_772f7c
public loc_772f8e
public loc_772fa1
public loc_772fd7
public loc_772ff6
public loc_772fff
public loc_773001
public loc_773011
public loc_77301b
public loc_77301c
.text segment byte public use32 'CODE'
?Assemble@CAssembler@D3DXShader@@QAEJPAVCPreProcessor@2@KPAVCFragmentConstants@2@PAPAUID3DXBuffer@@@Z:
push ebp
mov ebp, esp
sub esp, 0Ch
push esi
push edi
mov edi, dword ptr [ebp + 0Ch]
test edi, 0FFFFFFFAh
mov esi, ecx
je short loc_772bd0
mov eax, 08876086Ch
jmp near ptr loc_77301c
loc_772bd0:
mov eax, dword ptr [ebp + 014h]
push ebx
xor ebx, ebx
cmp eax, ebx
jne short loc_772be4
mov eax, 08876086Ch
jmp near ptr loc_77301b
loc_772be4:
mov dword ptr [eax], ebx
mov ecx, dword ptr [esi + 034h]
cmp ecx, ebx
je short loc_772bf3
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_772bf3:
push dword ptr [esi + 058h]
call near ptr _ZdlPv
pop ecx
mov ecx, dword ptr [esi + 078h]
cmp ecx, ebx
je short loc_772c0a
push 1
call near ptr ??_GCFragmentInfo@D3DXShader@@QAEPAXI@Z
loc_772c0a:
mov eax, dword ptr [ebp + 8]
mov dword ptr ds:[unk_c96438], esi
or dword ptr [esi + 038h], 0FFFFFFFFh
mov dword ptr [esi + 4], eax
add eax, 4
mov dword ptr [esi], eax
mov eax, dword ptr [ebp + 010h]
cmp eax, ebx
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 030h], ebx
mov dword ptr [esi + 034h], ebx
mov dword ptr [esi + 058h], ebx
mov dword ptr [esi + 05Ch], ebx
mov dword ptr [esi + 060h], ebx
mov dword ptr [esi + 064h], ebx
mov dword ptr [esi + 068h], ebx
mov dword ptr [esi + 04Ch], ebx
mov dword ptr [esi + 050h], ebx
mov dword ptr [esi + 054h], ebx
mov dword ptr [esi + 03Ch], edi
mov dword ptr [esi + 06Ch], ebx
mov dword ptr [esi + 070h], ebx
mov dword ptr [esi + 074h], ebx
je short loc_772c84
or edi, 4
push 064h
mov dword ptr [esi + 03Ch], edi
mov dword ptr [esi + 07Ch], eax
call near ptr _Znwj
cmp eax, ebx
pop ecx
je short loc_772c71
mov ecx, eax
call near ptr ??0CFragmentInfo@D3DXShader@@QAE@XZ
jmp short loc_772c73
loc_772c71:
xor eax, eax
loc_772c73:
cmp eax, ebx
mov dword ptr [esi + 078h], eax
jne short loc_772c84
mov eax, 08007000Eh
jmp near ptr loc_77301b
loc_772c84:
mov ecx, dword ptr [esi + 4]
push ebx
lea eax, [ebp + 0Ch]
push eax
call near ptr ?GetFileLine@CPreProcessor@D3DXShader@@QAEJPAPBDPAI@Z
cmp dword ptr [ebp + 0Ch], ebx
jne short loc_772ca6
mov ecx, dword ptr [esi + 4]
lea eax, [esi + 070h]
push eax
lea eax, [esi + 06Ch]
push eax
call near ptr ?GetBufferPointer@CPreProcessor@D3DXShader@@QAEJPAPBDPAI@Z
loc_772ca6:
mov ecx, dword ptr [esi + 4]
push 2
call near ptr ?Begin@CPreProcessor@D3DXShader@@QAEJK@Z
cmp eax, ebx
jl near ptr loc_77301b
mov ecx, esi
call near ptr ?Token@CAssembler@D3DXShader@@IAEHXZ
cmp dword ptr [esi + 010h], 9
jne short loc_772ce0
lea eax, [ebp - 0Ch]
push eax
push 1
push dword ptr [esi + 018h]
call near ptr _D3DXGetTargetDescByName@12
test eax, eax
jl short loc_772ce0
mov eax, dword ptr [ebp - 8]
mov dword ptr [esi + 010h], ebx
mov dword ptr [esi + 018h], eax
loc_772ce0:
cmp dword ptr [esi + 010h], ebx
je short loc_772d07
push offset aShaderVersionE
push 07D1h
loc_772cef:
lea eax, [esi + 010h]
push eax
push dword ptr [esi]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
loc_772cfd:
mov edi, 088760B59h
jmp near ptr loc_772ff6
loc_772d07:
cmp dword ptr [esi + 018h], 0FFFE0100h
mov edi, 07DFh
jne short loc_772d30
push offset aVs_1_0IsNoLong
push edi
lea eax, [esi + 010h]
push eax
push dword ptr [esi]
call near ptr ?Warning@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
mov dword ptr [esi + 018h], 0FFFE0101h
loc_772d30:
cmp dword ptr [esi + 018h], 0FFFF0100h
jne short loc_772d54
push offset aPs_1_0IsNoLong
push edi
lea eax, [esi + 010h]
push eax
push dword ptr [esi]
call near ptr ?Warning@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
mov dword ptr [esi + 018h], 0FFFF0101h
loc_772d54:
mov eax, dword ptr [esi + 018h]
mov ecx, 0FFFF0102h
cmp eax, ecx
push 3
pop edx
ja near ptr loc_772df7
je near ptr loc_772dee
cmp eax, 0FFFE0101h
je short loc_772de6
cmp eax, 0FFFE0200h
je short loc_772dda
cmp eax, 0FFFE0201h
je short loc_772dce
cmp eax, 0FFFE02FFh
je short loc_772dc6
cmp eax, 0FFFE0300h
je short loc_772dba
cmp eax, 0FFFE03FFh
je short loc_772dae
cmp eax, 0FFFF0101h
jne near ptr loc_772e28
mov dword ptr [esi + 038h], 6
jmp near ptr loc_772e74
loc_772dae:
mov dword ptr [esi + 038h], 5
jmp near ptr loc_772e74
loc_772dba:
mov dword ptr [esi + 038h], 4
jmp near ptr loc_772e74
loc_772dc6:
mov dword ptr [esi + 038h], edx
jmp near ptr loc_772e74
loc_772dce:
mov dword ptr [esi + 038h], 2
jmp near ptr loc_772e74
loc_772dda:
mov dword ptr [esi + 038h], 1
jmp near ptr loc_772e74
loc_772de6:
mov dword ptr [esi + 038h], ebx
jmp near ptr loc_772e74
loc_772dee:
mov dword ptr [esi + 038h], 7
jmp short loc_772e74
loc_772df7:
cmp eax, 0FFFF0103h
je short loc_772e6d
cmp eax, 0FFFF0104h
je short loc_772e64
cmp eax, 0FFFF0200h
je short loc_772e5b
cmp eax, 0FFFF0201h
je short loc_772e52
cmp eax, 0FFFF02FFh
je short loc_772e49
cmp eax, 0FFFF0300h
je short loc_772e40
cmp eax, 0FFFF03FFh
je short loc_772e37
loc_772e28:
push offset aUnrecognizedSh
push 07D2h
jmp near ptr loc_772cef
loc_772e37:
mov dword ptr [esi + 038h], 0Eh
jmp short loc_772e74
loc_772e40:
mov dword ptr [esi + 038h], 0Dh
jmp short loc_772e74
loc_772e49:
mov dword ptr [esi + 038h], 0Ch
jmp short loc_772e74
loc_772e52:
mov dword ptr [esi + 038h], 0Bh
jmp short loc_772e74
loc_772e5b:
mov dword ptr [esi + 038h], 0Ah
jmp short loc_772e74
loc_772e64:
mov dword ptr [esi + 038h], 9
jmp short loc_772e74
loc_772e6d:
mov dword ptr [esi + 038h], 8
loc_772e74:
cmp dword ptr [esi + 078h], ebx
je short loc_772eb6
mov eax, dword ptr [esi + 038h]
cmp eax, ebx
jl short loc_772e84
cmp eax, edx
jle short loc_772e9c
loc_772e84:
push offset aOnlyVs_1_1Vs_2
push 07D1h
lea eax, [esi + 010h]
push eax
push dword ptr [esi]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
loc_772e9c:
movzx eax, byte ptr [esi + 019h]
mov ecx, dword ptr [esi + 018h]
or eax, 07FFE00h
shl eax, 8
and ecx, 0FFh
or eax, ecx
mov dword ptr [esi + 018h], eax
loc_772eb6:
test byte ptr [esi + 03Ch], 4
jne short loc_772f07
mov edi, offset ModuleName
push edi
call dword ptr ds:[__imp__GetModuleHandleA@4]
cmp eax, ebx
jne short loc_772ed7
push edi
call dword ptr ds:[__imp__LoadLibraryA@4]
cmp eax, ebx
je short loc_772f07
loc_772ed7:
push offset aDirect3dshader
push eax
call dword ptr ds:[__imp__GetProcAddress@8]
cmp eax, ebx
je short loc_772f07
call eax
cmp eax, ebx
mov dword ptr [esi + 8], eax
je short loc_772f07
mov ecx, dword ptr [eax]
push ebx
push esi
push offset ?ValidationError@CAssembler@D3DXShader@@KGJPBDIKI0PAX@Z
push eax
call dword ptr [ecx + 0Ch]
mov edi, eax
cmp edi, ebx
jl near ptr loc_772ff6
loc_772f07:
push dword ptr [esi + 018h]
mov ecx, esi
call near ptr ?Emit@CAssembler@D3DXShader@@IAEJK@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_772ff6
lea eax, [esi + 010h]
push eax
mov ecx, esi
call near ptr ?Validate@CAssembler@D3DXShader@@IAEJPAUD3DXTOKEN@2@@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_772ff6
cmp dword ptr [esi + 04Ch], ebx
jne near ptr loc_772cfd
call near ptr ?d3dxasm_parse@D3DXShader@@YGHXZ
test eax, eax
je short loc_772f49
mov dword ptr [esi + 04Ch], 1
loc_772f49:
cmp dword ptr [esi + 04Ch], ebx
jne near ptr loc_772cfd
cmp dword ptr [esi + 06Ch], ebx
je short loc_772f7c
mov ecx, dword ptr [esi + 4]
push ebx
lea eax, [ebp + 8]
push eax
call near ptr ?GetBufferPointer@CPreProcessor@D3DXShader@@QAEJPAPBDPAI@Z
mov ecx, dword ptr [esi + 06Ch]
mov eax, dword ptr [ebp + 8]
cmp ecx, eax
jae short loc_772f7c
mov edx, dword ptr [esi + 070h]
add edx, ecx
cmp edx, eax
jbe short loc_772f7c
sub eax, ecx
mov dword ptr [esi + 070h], eax
loc_772f7c:
cmp dword ptr [esi + 078h], ebx
je short loc_772f8e
mov ecx, esi
call near ptr ?EmitFragmentInfo@CAssembler@D3DXShader@@IAEJXZ
mov edi, eax
cmp edi, ebx
jl short loc_772ff6
loc_772f8e:
test byte ptr [esi + 03Ch], 1
je short loc_772fa1
mov ecx, esi
call near ptr ?EmitDebugInfo@CAssembler@D3DXShader@@IAEJXZ
mov edi, eax
cmp edi, ebx
jl short loc_772ff6
loc_772fa1:
push 0FFFFh
mov ecx, esi
call near ptr ?Emit@CAssembler@D3DXShader@@IAEJK@Z
mov edi, eax
cmp edi, ebx
jl short loc_772ff6
lea eax, [esi + 010h]
push eax
mov ecx, esi
call near ptr ?Validate@CAssembler@D3DXShader@@IAEJPAUD3DXTOKEN@2@@Z
mov edi, eax
cmp edi, ebx
jl short loc_772ff6
mov eax, dword ptr [esi + 8]
cmp eax, ebx
je short loc_772fd7
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 014h]
mov edi, eax
cmp edi, ebx
jl short loc_772ff6
loc_772fd7:
mov ecx, dword ptr [esi]
call near ptr ?GetErrorCount@CTErrors@D3DXShader@@QAEIXZ
test eax, eax
jne near ptr loc_772cfd
push dword ptr [ebp + 014h]
mov ecx, esi
call near ptr ?GetShaderCode@CAssembler@D3DXShader@@IAEJPAPAUID3DXBuffer@@@Z
mov edi, eax
cmp edi, ebx
jge short loc_772fff
loc_772ff6:
mov dword ptr [esi + 04Ch], 1
jmp short loc_773001
loc_772fff:
xor edi, edi
loc_773001:
mov eax, dword ptr [esi + 8]
cmp eax, ebx
je short loc_773011
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov dword ptr [esi + 8], ebx
loc_773011:
mov ecx, dword ptr [esi + 4]
call near ptr ?End@CPreProcessor@D3DXShader@@QAEJXZ
mov eax, edi
loc_77301b:
pop ebx
loc_77301c:
pop edi
pop esi
leave
ret 010h
.text ends
end
