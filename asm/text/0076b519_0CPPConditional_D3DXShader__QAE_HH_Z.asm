.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ??0CPPConditional@D3DXShader@@QAE@HH@Z
.text segment byte public use32 'CODE'
??0CPPConditional@D3DXShader@@QAE@HH@Z:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
and dword ptr [eax + 8], 0
and dword ptr [eax + 0Ch], 0
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 8]
mov dword ptr [eax + 4], ecx
ret 8
.text ends
end
