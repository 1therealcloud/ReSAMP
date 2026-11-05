.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_87ae80:byte
public ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z
.text segment byte public use32 'CODE'
??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 8]
mov dword ptr [eax + 0Ch], ecx
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 4], 1
mov dword ptr [eax], offset unk_87ae80
mov dword ptr [eax + 010h], ecx
ret 0Ch
.text ends
end
