.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPool_CTask__allocate:near
extern _ZN6CPools12ms_pTaskPoolE:byte
public _ZN5CTasknwEj
.text segment byte public use32 'CODE'
_ZN5CTasknwEj:
mov ecx, dword ptr ds:[_ZN6CPools12ms_pTaskPoolE]
jmp near ptr _CPool_CTask__allocate
db 090h,090h,090h,090h,090h
.text ends
end
