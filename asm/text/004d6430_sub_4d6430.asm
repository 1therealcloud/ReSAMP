.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins19GetFrameHierarchyIdEP7RwFrame:near
public sub_4d6430
.text segment byte public use32 'CODE'
sub_4d6430:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 010h]
push eax
call near ptr _ZN18CVisibilityPlugins19GetFrameHierarchyIdEP7RwFrame
mov ecx, dword ptr [esp + 010h]
add esp, 4
mov dword ptr [ecx + eax*4], esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
