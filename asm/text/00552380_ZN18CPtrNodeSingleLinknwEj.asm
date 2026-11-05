.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern $CPool_CPtrNodeSingle__allocate:near
extern _ZN6CPools25ms_pPtrNodeSingleLinkPoolE:byte
public _ZN18CPtrNodeSingleLinknwEj
.text segment byte public use32 'CODE'
_ZN18CPtrNodeSingleLinknwEj:
mov ecx, dword ptr ds:[_ZN6CPools25ms_pPtrNodeSingleLinkPoolE]
jmp near ptr $CPool_CPtrNodeSingle__allocate
db 090h,090h,090h,090h,090h
.text ends
end
