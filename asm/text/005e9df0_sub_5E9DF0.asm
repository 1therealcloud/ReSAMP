.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
public _sub_5E9DF0
.text segment byte public use32 'CODE'
_sub_5E9DF0:
mov eax, dword ptr [esp + 4]
lea eax, [eax + eax*2]
shl eax, 2
push eax
call near ptr _Znwj
add esp, 4
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
