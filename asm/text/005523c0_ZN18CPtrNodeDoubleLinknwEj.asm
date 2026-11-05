.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPool_CPtrNodeDouble__allocate:near
extern _ZN6CPools25ms_pPtrNodeDoubleLinkPoolE:byte
public _ZN18CPtrNodeDoubleLinknwEj
.text segment byte public use32 'CODE'
_ZN18CPtrNodeDoubleLinknwEj:
mov ecx, dword ptr ds:[_ZN6CPools25ms_pPtrNodeDoubleLinkPoolE]
jmp near ptr _CPool_CPtrNodeDouble__allocate
db 090h,090h,090h,090h,090h
.text ends
end
