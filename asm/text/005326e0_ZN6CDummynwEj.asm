.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPool_CDummy__allocate:near
extern _ZN6CPools13ms_pDummyPoolE:byte
public _ZN6CDummynwEj
.text segment byte public use32 'CODE'
_ZN6CDummynwEj:
mov ecx, dword ptr ds:[_ZN6CPools13ms_pDummyPoolE]
jmp near ptr _CPool_CDummy__allocate
db 090h,090h,090h,090h,090h
.text ends
end
