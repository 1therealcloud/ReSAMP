.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPool_CPointRoute__allocate:near
extern _ZN6CPools18ms_pPointRoutePoolE:byte
public _ZN11CPointRoutenwEj
.text segment byte public use32 'CODE'
_ZN11CPointRoutenwEj:
mov ecx, dword ptr ds:[_ZN6CPools18ms_pPointRoutePoolE]
jmp near ptr _CPool_CPointRoute__allocate
db 090h,090h,090h,090h,090h
.text ends
end
