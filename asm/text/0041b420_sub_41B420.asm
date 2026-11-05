.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _NodeRoutePool:byte
public _sub_41B420
.text segment byte public use32 'CODE'
_sub_41B420:
mov eax, dword ptr ds:[_NodeRoutePool]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
