.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ??0CTAlloc@D3DXShader@@QAE@XZ
.text segment byte public use32 'CODE'
??0CTAlloc@D3DXShader@@QAE@XZ:
mov eax, ecx
and dword ptr [eax], 0
ret
.text ends
end
