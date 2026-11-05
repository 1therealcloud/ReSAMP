.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _VideoMemoryRastersFreeList:byte
extern __rwFreeListCreate:near
public __rwD3D9RasterOpen
.text segment byte public use32 'CODE'
__rwD3D9RasterOpen:
push 030411h
push 4
push 07Fh
push 8
call near ptr __rwFreeListCreate
add esp, 010h
mov dword ptr ds:[_VideoMemoryRastersFreeList], eax
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
