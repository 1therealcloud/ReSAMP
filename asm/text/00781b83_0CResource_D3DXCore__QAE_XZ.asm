.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ??0CResource@D3DXCore@@QAE@XZ
.text segment byte public use32 'CODE'
??0CResource@D3DXCore@@QAE@XZ:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
ret
.text ends
end
