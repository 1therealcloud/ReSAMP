.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3DDevice:byte
extern __rwD3D9LastIndexBufferUsed:byte
public __rwD3D9SetIndices
public loc_7fa1e3
.text segment byte public use32 'CODE'
__rwD3D9SetIndices:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[__rwD3D9LastIndexBufferUsed]
cmp ecx, eax
je short loc_7fa1e3
mov ecx, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[__rwD3D9LastIndexBufferUsed], eax
push eax
push ecx
mov edx, dword ptr [ecx]
call dword ptr [edx + 01A0h]
loc_7fa1e3:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
