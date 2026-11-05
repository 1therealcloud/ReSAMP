.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_87ae90:byte
public ??0CNodeToken@D3DXShader@@QAE@PBUD3DXTOKEN@1@@Z
.text segment byte public use32 'CODE'
??0CNodeToken@D3DXShader@@QAE@PBUD3DXTOKEN@1@@Z:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov eax, ecx
and dword ptr [eax + 8], 0
and dword ptr [eax + 0Ch], 0
push 8
pop ecx
lea edi, [eax + 010h]
mov dword ptr [eax + 4], 2
mov dword ptr [eax], offset unk_87ae90
rep movsd
pop edi
pop esi
ret 4
.text ends
end
