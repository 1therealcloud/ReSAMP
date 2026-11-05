.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPool_CQuadTreeNode__allocate:near
extern _ZN13CQuadTreeNode20ms_pQuadTreeNodePoolE:byte
public _ZN13CQuadTreeNodenwEj
.text segment byte public use32 'CODE'
_ZN13CQuadTreeNodenwEj:
mov ecx, dword ptr ds:[_ZN13CQuadTreeNode20ms_pQuadTreeNodePoolE]
jmp near ptr _CPool_CQuadTreeNode__allocate
db 090h,090h,090h,090h,090h
.text ends
end
