.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _FreeListCreate:near
public _RwFreeListCreateAndPreallocateSpace
.text segment byte public use32 'CODE'
_RwFreeListCreateAndPreallocateSpace:
jmp near ptr _FreeListCreate
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
