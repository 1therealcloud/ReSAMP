.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z25GetAnimHierarchyFromFrameP7RwFrame:near
public _Z25GetAnimHierarchyFromClumpP7RpClump
.text segment byte public use32 'CODE'
_Z25GetAnimHierarchyFromClumpP7RpClump:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 4], ecx
jmp near ptr _Z25GetAnimHierarchyFromFrameP7RwFrame
.text ends
end
