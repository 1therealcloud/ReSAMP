.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CCamera20SetCamCutSceneOffSetERK7CVector
.text segment byte public use32 'CODE'
_ZN7CCamera20SetCamCutSceneOffSetERK7CVector:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax]
add ecx, 0884h
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
ret 4
db 090h,090h,090h
.text ends
end
