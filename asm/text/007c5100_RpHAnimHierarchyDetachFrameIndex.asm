.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RpHAnimHierarchyDetachFrameIndex
.text segment byte public use32 'CODE'
_RpHAnimHierarchyDetachFrameIndex:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
shl ecx, 4
mov edx, dword ptr [eax + 010h]
mov dword ptr [edx + ecx*1 + 0Ch], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
