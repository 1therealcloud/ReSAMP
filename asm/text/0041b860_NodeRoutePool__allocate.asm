.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPool_CNodeRoute__allocate:near
extern _NodeRoutePool:byte
public _NodeRoutePool__allocate
.text segment byte public use32 'CODE'
_NodeRoutePool__allocate:
mov ecx, dword ptr ds:[_NodeRoutePool]
jmp near ptr _CPool_CNodeRoute__allocate
db 090h,090h,090h,090h,090h
.text ends
end
