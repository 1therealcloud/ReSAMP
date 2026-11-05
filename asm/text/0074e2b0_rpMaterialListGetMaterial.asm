.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rpMaterialListGetMaterial
.text segment byte public use32 'CODE'
__rpMaterialListGetMaterial:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov ecx, dword ptr [eax]
mov eax, dword ptr [ecx + edx*4]
ret
db 090h,090h
.text ends
end
