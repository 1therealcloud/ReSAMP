.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
.text segment byte public use32 'CODE'
_Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
