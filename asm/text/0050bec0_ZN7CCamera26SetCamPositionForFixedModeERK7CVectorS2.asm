.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CCamera26SetCamPositionForFixedModeERK7CVectorS2_
.text segment byte public use32 'CODE'
_ZN7CCamera26SetCamPositionForFixedModeERK7CVectorS2_:
mov edx, dword ptr [esp + 4]
push esi
mov esi, dword ptr [edx]
lea eax, [ecx + 086Ch]
mov dword ptr [eax], esi
mov esi, dword ptr [edx + 4]
mov dword ptr [eax + 4], esi
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 8], edx
mov edx, dword ptr [esp + 0Ch]
mov esi, dword ptr [edx]
lea eax, [ecx + 0878h]
mov dword ptr [eax], esi
mov esi, dword ptr [edx + 4]
mov dword ptr [eax + 4], esi
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 8], edx
mov byte ptr [ecx + 04Eh], 0
pop esi
ret 8
db 090h,090h,090h
.text ends
end
