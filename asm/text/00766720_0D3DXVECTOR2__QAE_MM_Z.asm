.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ??0D3DXVECTOR2@@QAE@MM@Z
.text segment byte public use32 'CODE'
??0D3DXVECTOR2@@QAE@MM@Z:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 8]
mov dword ptr [eax + 4], ecx
ret 8
.text ends
end
