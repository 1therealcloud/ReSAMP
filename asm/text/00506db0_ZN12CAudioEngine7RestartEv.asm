.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESoundManager:byte
extern _ZN15CAESoundManager13PauseManuallyEh:near
public _ZN12CAudioEngine7RestartEv
.text segment byte public use32 'CODE'
_ZN12CAudioEngine7RestartEv:
push 0
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager13PauseManuallyEh
ret
db 090h,090h,090h
.text ends
end
