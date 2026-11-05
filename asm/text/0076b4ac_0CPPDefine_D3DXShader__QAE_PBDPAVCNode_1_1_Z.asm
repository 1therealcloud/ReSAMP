.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ??0CPPDefine@D3DXShader@@QAE@PBDPAVCNode@1@1@Z
.text segment byte public use32 'CODE'
??0CPPDefine@D3DXShader@@QAE@PBDPAVCNode@1@1@Z:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
and dword ptr [eax + 0Ch], 0
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 8]
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 8], ecx
ret 0Ch
.text ends
end
