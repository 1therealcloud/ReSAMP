.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _NodeRoutePool__release:near
public _sub_6694C0
public loc_6694d3
.text segment byte public use32 'CODE'
_sub_6694C0:
test byte ptr [esp + 4], 1
push esi
mov esi, ecx
je short loc_6694d3
push esi
call near ptr _NodeRoutePool__release
add esp, 4
loc_6694d3:
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
