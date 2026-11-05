.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RpSkinGeometryGetSkin:near
public _sub_4D6220
.text segment byte public use32 'CODE'
_sub_4D6220:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 018h]
mov dword ptr [esp + 4], ecx
jmp near ptr RpSkinGeometryGetSkin
.text ends
end
