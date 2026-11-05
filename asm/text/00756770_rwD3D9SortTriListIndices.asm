.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _SortTriangles:near
extern _qsort:near
public __rwD3D9SortTriListIndices
.text segment byte public use32 'CODE'
__rwD3D9SortTriListIndices:
mov eax, 0AAAAAAABh
push offset _SortTriangles
mul dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 8]
push 6
shr edx, 1
push edx
push eax
call near ptr _qsort
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
