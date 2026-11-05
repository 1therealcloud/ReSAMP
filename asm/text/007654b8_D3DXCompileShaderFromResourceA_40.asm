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
extern ?InitializeFromResource@CPreProcessor@D3DXShader@@QAEJPAUHINSTANCE__@@PBXHPBU_D3DXMACRO@@PAUID3DXInclude@@@Z:near
public _D3DXCompileShaderFromResourceA@40
public loc_7654cf
public loc_7654d8
public loc_765549
public loc_76555c
.text segment byte public use32 'CODE'
_D3DXCompileShaderFromResourceA@40:
push ebp
mov ebp, esp
sub esp, 0E4h
mov eax, dword ptr [ebp + 024h]
push ebx
push esi
xor esi, esi
cmp eax, esi
push edi
je short loc_7654cf
mov dword ptr [eax], esi
loc_7654cf:
mov ebx, dword ptr [ebp + 02Ch]
cmp ebx, esi
je short loc_7654d8
mov dword ptr [ebx], esi
loc_7654d8:
lea ecx, [ebp - 0E4h]
call near ptr ??0CPreProcessor@D3DXShader@@QAE@XZ
push dword ptr [ebp + 014h]
lea ecx, [ebp - 0E4h]
push dword ptr [ebp + 010h]
push esi
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call near ptr ?InitializeFromResource@CPreProcessor@D3DXShader@@QAEJPAUHINSTANCE__@@PBXHPBU_D3DXMACRO@@PAUID3DXInclude@@@Z
mov edi, eax
cmp edi, esi
jl short loc_765549
lea ecx, [ebp - 054h]
call near ptr ??0CCompiler@D3DXShader@@QAE@XZ
push ebx
push dword ptr [ebp + 024h]
lea eax, [ebp - 0E4h]
push dword ptr [ebp + 020h]
lea ecx, [ebp - 054h]
push dword ptr [ebp + 01Ch]
push esi
push dword ptr [ebp + 018h]
push esi
push eax
call near ptr ?Compile@CCompiler@D3DXShader@@QAEJPAVCPreProcessor@2@PAVCNode@2@PBDH2KPAPAUID3DXBuffer@@PAPAUID3DXConstantTable@@@Z
lea ecx, [ebp - 054h]
mov edi, eax
call near ptr ??1CCompiler@D3DXShader@@QAE@XZ
cmp edi, esi
jl short loc_765549
lea ecx, [ebp - 0E0h]
call near ptr ?GetErrorCount@CTErrors@D3DXShader@@QAEIXZ
test eax, eax
je short loc_765549
mov edi, 088760B59h
loc_765549:
cmp dword ptr [ebp + 028h], esi
je short loc_76555c
push dword ptr [ebp + 028h]
lea ecx, [ebp - 0E0h]
call near ptr ?GetErrorBuffer@CTErrors@D3DXShader@@QAEJPAPAUID3DXBuffer@@@Z
loc_76555c:
lea ecx, [ebp - 0E4h]
call near ptr ??1CPreProcessor@D3DXShader@@QAE@XZ
mov eax, edi
pop edi
pop esi
pop ebx
leave
ret 028h
.text ends
end
