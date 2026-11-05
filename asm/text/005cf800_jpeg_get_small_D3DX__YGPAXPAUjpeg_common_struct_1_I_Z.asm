.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr6MallocEj:near
public ?jpeg_get_small@D3DX@@YGPAXPAUjpeg_common_struct@1@I@Z
.text segment byte public use32 'CODE'
?jpeg_get_small@D3DX@@YGPAXPAUjpeg_common_struct@1@I@Z:
mov eax, dword ptr [esp + 8]
push 0
push eax
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 8
ret
.text ends
end
