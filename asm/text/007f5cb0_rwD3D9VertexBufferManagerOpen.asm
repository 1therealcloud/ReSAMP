.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9DynamicVertexBufferManagerCreate:near
extern __rwD3D9VertexBufferManagerClose:near
extern __rwFreeListCreate:near
extern unk_c97b80:byte
extern unk_c97b84:byte
extern unk_c97b88:byte
extern unk_c97b90:byte
public __rwD3D9VertexBufferManagerOpen
.text segment byte public use32 'CODE'
__rwD3D9VertexBufferManagerOpen:
call near ptr __rwD3D9VertexBufferManagerClose
push 040411h
push 4
push 010h
push 010h
call near ptr __rwFreeListCreate
push 040411h
push 4
push 064h
push 014h
mov dword ptr ds:[unk_c97b80], eax
call near ptr __rwFreeListCreate
push 040411h
push 4
push 064h
push 8
mov dword ptr ds:[unk_c97b84], eax
call near ptr __rwFreeListCreate
push 040411h
push 4
push 02Ah
push 014h
mov dword ptr ds:[unk_c97b88], eax
call near ptr __rwFreeListCreate
add esp, 040h
mov dword ptr ds:[unk_c97b90], eax
call near ptr _D3D9DynamicVertexBufferManagerCreate
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
