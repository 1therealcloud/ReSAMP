.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_40EFF0
.text segment byte public use32 'CODE'
_sub_40EFF0:
mov eax, dword ptr [esp + 4]
add eax, 3
and eax, 0FFFFFFFCh
ret
db 090h,090h,090h,090h,090h
.text ends
end
