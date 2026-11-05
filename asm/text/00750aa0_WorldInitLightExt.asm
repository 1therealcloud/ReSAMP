.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _WorldLightSync:near
extern unk_c925b0:byte
public _WorldInitLightExt
.text segment byte public use32 'CODE'
_WorldInitLightExt:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c925b0]
add ecx, eax
mov dword ptr [ecx], 0
mov edx, dword ptr [eax + 010h]
mov dword ptr [ecx + 4], edx
mov dword ptr [eax + 010h], offset _WorldLightSync
ret
.text ends
end
