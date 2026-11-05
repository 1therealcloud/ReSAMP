.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpGeometryAddMorphTargets:near
public _RpGeometryAddMorphTarget
.text segment byte public use32 'CODE'
_RpGeometryAddMorphTarget:
mov eax, dword ptr [esp + 4]
push 1
push eax
call near ptr _RpGeometryAddMorphTargets
add esp, 8
ret
.text ends
end
