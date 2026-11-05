.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ??0CCommentBlock@D3DXShader@@QAE@K@Z
.text segment byte public use32 'CODE'
??0CCommentBlock@D3DXShader@@QAE@K@Z:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
and dword ptr [eax + 4], 0
mov dword ptr [eax], ecx
lea ecx, [eax + 8]
and dword ptr [ecx], 0
mov dword ptr [eax + 0Ch], ecx
ret 4
.text ends
end
