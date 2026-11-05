.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c97b94:byte
extern unk_c97b98:byte
extern unk_c97b9c:byte
extern unk_c97ba0:byte
extern unk_c97ba4:byte
public __rwD3D9DynamicVertexBufferManagerForceDiscard
public loc_7f5830
.text segment byte public use32 'CODE'
__rwD3D9DynamicVertexBufferManagerForceDiscard:
xor eax, eax
mov dword ptr ds:[unk_c97b98], eax
mov dword ptr ds:[unk_c97b9c], eax
mov dword ptr ds:[unk_c97ba0], eax
mov dword ptr ds:[unk_c97ba4], eax
mov eax, dword ptr ds:[unk_c97b94]
inc eax
cmp eax, 4
mov dword ptr ds:[unk_c97b94], eax
jb short loc_7f5830
mov dword ptr ds:[unk_c97b94], 0
loc_7f5830:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
