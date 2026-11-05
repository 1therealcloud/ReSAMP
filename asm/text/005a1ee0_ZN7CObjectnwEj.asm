.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPool_CObject__allocate:near
extern _ZN6CPools14ms_pObjectPoolE:byte
public _ZN7CObjectnwEj
.text segment byte public use32 'CODE'
_ZN7CObjectnwEj:
mov ecx, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
jmp near ptr _CPool_CObject__allocate
db 090h,090h,090h,090h,090h
.text ends
end
