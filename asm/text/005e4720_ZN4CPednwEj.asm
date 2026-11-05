.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPool_CPed__allocate:near
extern _ZN6CPools11ms_pPedPoolE:byte
public _ZN4CPednwEj
.text segment byte public use32 'CODE'
_ZN4CPednwEj:
mov ecx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
jmp near ptr _CPool_CPed__allocate
db 090h,090h,090h,090h,090h
.text ends
end
