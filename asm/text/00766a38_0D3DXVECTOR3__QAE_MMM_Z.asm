.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ??0D3DXVECTOR3@@QAE@MMM@Z
.text segment byte public use32 'CODE'
??0D3DXVECTOR3@@QAE@MMM@Z:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 8]
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 8], ecx
ret 0Ch
.text ends
end
