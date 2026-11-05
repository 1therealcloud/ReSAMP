.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPool_CPatrolRoute__allocate:near
extern _ZN6CPools19ms_pPatrolRoutePoolE:byte
public _ZN12CPatrolRoutenwEj
.text segment byte public use32 'CODE'
_ZN12CPatrolRoutenwEj:
mov ecx, dword ptr ds:[_ZN6CPools19ms_pPatrolRoutePoolE]
jmp near ptr _CPool_CPatrolRoute__allocate
db 090h,090h,090h,090h,090h
.text ends
end
