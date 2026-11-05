.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CGrassRenderer14m_vecCameraPosE:byte
extern unk_c02de0:byte
extern unk_c02de4:byte
public _ZN14CGrassRenderer18SetGlobalCameraPosERK7CVector
.text segment byte public use32 'CODE'
_ZN14CGrassRenderer18SetGlobalCameraPosERK7CVector:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax]
mov dword ptr ds:[_ZN14CGrassRenderer14m_vecCameraPosE], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr ds:[unk_c02de0], edx
mov eax, dword ptr [eax + 8]
mov dword ptr ds:[unk_c02de4], eax
ret
db 090h,090h
.text ends
end
