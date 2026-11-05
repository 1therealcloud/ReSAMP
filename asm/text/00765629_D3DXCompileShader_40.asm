.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CCompiler@D3DXShader@@QAE@XZ:near
extern ??0CPreProcessor@D3DXShader@@QAE@XZ:near
extern ??1CCompiler@D3DXShader@@QAE@XZ:near
extern ??1CPreProcessor@D3DXShader@@QAE@XZ:near
extern ?Compile@CCompiler@D3DXShader@@QAEJPAVCPreProcessor@2@PAVCNode@2@PBDH2KPAPAUID3DXBuffer@@PAPAUID3DXConstantTable@@@Z:near
extern ?GetErrorBuffer@CTErrors@D3DXShader@@QAEJPAPAUID3DXBuffer@@@Z:near
extern ?GetErrorCount@CTErrors@D3DXShader@@QAEIXZ:near
extern ?InitializeFromMemory@CPreProcessor@D3DXShader@@QAEJPBXIPBU_D3DXMACRO@@PAUID3DXInclude@@@Z:near
public _D3DXCompileShader@40
public loc_765640
public loc_765649
public loc_7656b9
public loc_7656cc
.text segment byte public use32 'CODE'
_D3DXCompileShader@40:
push ebp
mov ebp, esp
sub esp, 0E4h
mov eax, dword ptr [ebp + 024h]
push ebx
push esi
push edi
xor edi, edi
cmp eax, edi
je short loc_765640
mov dword ptr [eax], edi
loc_765640:
mov ebx, dword ptr [ebp + 02Ch]
cmp ebx, edi
je short loc_765649
mov dword ptr [ebx], edi
loc_765649:
lea ecx, [ebp - 0E4h]
call near ptr ??0CPreProcessor@D3DXShader@@QAE@XZ
push dword ptr [ebp + 014h]
lea ecx, [ebp - 0E4h]
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call near ptr ?InitializeFromMemory@CPreProcessor@D3DXShader@@QAEJPBXIPBU_D3DXMACRO@@PAUID3DXInclude@@@Z
mov esi, eax
cmp esi, edi
jl short loc_7656b9
lea ecx, [ebp - 054h]
call near ptr ??0CCompiler@D3DXShader@@QAE@XZ
push ebx
push dword ptr [ebp + 024h]
lea eax, [ebp - 0E4h]
push dword ptr [ebp + 020h]
lea ecx, [ebp - 054h]
push dword ptr [ebp + 01Ch]
push edi
push dword ptr [ebp + 018h]
push edi
push eax
call near ptr ?Compile@CCompiler@D3DXShader@@QAEJPAVCPreProcessor@2@PAVCNode@2@PBDH2KPAPAUID3DXBuffer@@PAPAUID3DXConstantTable@@@Z
lea ecx, [ebp - 054h]
mov esi, eax
call near ptr ??1CCompiler@D3DXShader@@QAE@XZ
cmp esi, edi
jl short loc_7656b9
lea ecx, [ebp - 0E0h]
call near ptr ?GetErrorCount@CTErrors@D3DXShader@@QAEIXZ
test eax, eax
je short loc_7656b9
mov esi, 088760B59h
loc_7656b9:
cmp dword ptr [ebp + 028h], edi
je short loc_7656cc
push dword ptr [ebp + 028h]
lea ecx, [ebp - 0E0h]
call near ptr ?GetErrorBuffer@CTErrors@D3DXShader@@QAEJPAPAUID3DXBuffer@@@Z
loc_7656cc:
lea ecx, [ebp - 0E4h]
call near ptr ??1CPreProcessor@D3DXShader@@QAE@XZ
pop edi
mov eax, esi
pop esi
pop ebx
leave
ret 028h
.text ends
end
