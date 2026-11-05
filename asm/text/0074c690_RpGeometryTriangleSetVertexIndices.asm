.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RpGeometryTriangleSetVertexIndices
.text segment byte public use32 'CODE'
_RpGeometryTriangleSetVertexIndices:
mov eax, dword ptr [esp + 8]
mov cx, word ptr [esp + 0Ch]
mov dx, word ptr [esp + 010h]
mov word ptr [eax], cx
mov cx, word ptr [esp + 014h]
mov word ptr [eax + 2], dx
mov word ptr [eax + 4], cx
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
