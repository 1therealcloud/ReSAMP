.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ??0CFile@D3DXCore@@QAE@XZ
.text segment byte public use32 'CODE'
??0CFile@D3DXCore@@QAE@XZ:
mov eax, ecx
or dword ptr [eax], 0FFFFFFFFh
or dword ptr [eax + 4], 0FFFFFFFFh
and dword ptr [eax + 8], 0
and dword ptr [eax + 0Ch], 0
ret
.text ends
end
