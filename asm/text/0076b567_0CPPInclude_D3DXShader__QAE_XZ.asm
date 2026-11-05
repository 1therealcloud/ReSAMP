.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CFile@D3DXCore@@QAE@XZ:near
extern ??0CResource@D3DXCore@@QAE@XZ:near
extern ??0CTokenize@D3DXShader@@QAE@XZ:near
public ??0CPPInclude@D3DXShader@@QAE@XZ
.text segment byte public use32 'CODE'
??0CPPInclude@D3DXShader@@QAE@XZ:
push esi
mov esi, ecx
call near ptr ??0CTokenize@D3DXShader@@QAE@XZ
lea ecx, [esi + 03Ch]
call near ptr ??0CFile@D3DXCore@@QAE@XZ
lea ecx, [esi + 04Ch]
call near ptr ??0CResource@D3DXCore@@QAE@XZ
xor eax, eax
mov dword ptr [esi + 038h], eax
mov dword ptr [esi + 058h], eax
mov dword ptr [esi + 064h], eax
mov dword ptr [esi + 068h], eax
mov dword ptr [esi + 05Ch], eax
mov dword ptr [esi + 060h], eax
mov dword ptr [esi + 06Ch], eax
mov eax, esi
pop esi
ret
.text ends
end
