.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr4FreeEPv:near
public ?jpeg_free_small@D3DX@@YGXPAUjpeg_common_struct@1@PAXI@Z
.text segment byte public use32 'CODE'
?jpeg_free_small@D3DX@@YGXPAUjpeg_common_struct@1@PAXI@Z:
mov eax, dword ptr [esp + 8]
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
pop ecx
ret
db 090h,090h,090h,090h
.text ends
end
