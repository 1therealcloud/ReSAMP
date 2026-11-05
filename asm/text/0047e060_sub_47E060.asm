.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _animationStyleCount:byte
public _sub_47E060
.text segment byte public use32 'CODE'
_sub_47E060:
mov eax, dword ptr ds:[_animationStyleCount]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
