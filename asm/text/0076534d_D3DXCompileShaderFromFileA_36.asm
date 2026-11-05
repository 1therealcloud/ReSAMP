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
extern ?InitializeFromFile@CPreProcessor@D3DXShader@@QAEJPBXHPBU_D3DXMACRO@@PAUID3DXInclude@@@Z:near
public _D3DXCompileShaderFromFileA@36
public loc_765364
public loc_76536d
public loc_7653db
public loc_7653ee
.text segment byte public use32 'CODE'
_D3DXCompileShaderFromFileA@36:
push ebp
mov ebp, esp
sub esp, 0E4h
mov eax, dword ptr [ebp + 020h]
push ebx
push esi
xor esi, esi
cmp eax, esi
push edi
je short loc_765364
mov dword ptr [eax], esi
loc_765364:
mov ebx, dword ptr [ebp + 028h]
cmp ebx, esi
je short loc_76536d
mov dword ptr [ebx], esi
loc_76536d:
lea ecx, [ebp - 0E4h]
call near ptr ??0CPreProcessor@D3DXShader@@QAE@XZ
push dword ptr [ebp + 010h]
lea ecx, [ebp - 0E4h]
push dword ptr [ebp + 0Ch]
push esi
push dword ptr [ebp + 8]
call near ptr ?InitializeFromFile@CPreProcessor@D3DXShader@@QAEJPBXHPBU_D3DXMACRO@@PAUID3DXInclude@@@Z
mov edi, eax
cmp edi, esi
jl short loc_7653db
lea ecx, [ebp - 054h]
call near ptr ??0CCompiler@D3DXShader@@QAE@XZ
push ebx
push dword ptr [ebp + 020h]
lea eax, [ebp - 0E4h]
push dword ptr [ebp + 01Ch]
lea ecx, [ebp - 054h]
push dword ptr [ebp + 018h]
push esi
push dword ptr [ebp + 014h]
push esi
push eax
call near ptr ?Compile@CCompiler@D3DXShader@@QAEJPAVCPreProcessor@2@PAVCNode@2@PBDH2KPAPAUID3DXBuffer@@PAPAUID3DXConstantTable@@@Z
lea ecx, [ebp - 054h]
mov edi, eax
call near ptr ??1CCompiler@D3DXShader@@QAE@XZ
cmp edi, esi
jl short loc_7653db
lea ecx, [ebp - 0E0h]
call near ptr ?GetErrorCount@CTErrors@D3DXShader@@QAEIXZ
test eax, eax
je short loc_7653db
mov edi, 088760B59h
loc_7653db:
cmp dword ptr [ebp + 024h], esi
je short loc_7653ee
push dword ptr [ebp + 024h]
lea ecx, [ebp - 0E0h]
call near ptr ?GetErrorBuffer@CTErrors@D3DXShader@@QAEJPAPAUID3DXBuffer@@@Z
loc_7653ee:
lea ecx, [ebp - 0E4h]
call near ptr ??1CPreProcessor@D3DXShader@@QAE@XZ
mov eax, edi
pop edi
pop esi
pop ebx
leave
ret 024h
.text ends
end
