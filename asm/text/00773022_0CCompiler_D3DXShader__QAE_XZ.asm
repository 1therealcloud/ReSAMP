.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ??0CCompiler@D3DXShader@@QAE@XZ
.text segment byte public use32 'CODE'
??0CCompiler@D3DXShader@@QAE@XZ:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 018h], ecx
mov dword ptr [eax + 034h], ecx
mov dword ptr [eax + 038h], ecx
mov dword ptr [eax + 050h], ecx
ret
.text ends
end
