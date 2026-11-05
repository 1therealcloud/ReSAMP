.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RpGeometryTriangleGetVertexIndices
public loc_74c732
public loc_74c741
public loc_74c750
.text segment byte public use32 'CODE'
_RpGeometryTriangleGetVertexIndices:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 8]
test eax, eax
je short loc_74c732
mov dx, word ptr [ecx]
mov word ptr [eax], dx
loc_74c732:
mov eax, dword ptr [esp + 010h]
test eax, eax
je short loc_74c741
mov dx, word ptr [ecx + 2]
mov word ptr [eax], dx
loc_74c741:
mov eax, dword ptr [esp + 014h]
test eax, eax
je short loc_74c750
mov cx, word ptr [ecx + 4]
mov word ptr [eax], cx
loc_74c750:
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
