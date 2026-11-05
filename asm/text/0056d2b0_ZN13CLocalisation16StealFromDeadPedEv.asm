.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CLocalisation9nastyGameE:byte
public _ZN13CLocalisation16StealFromDeadPedEv
.text segment byte public use32 'CODE'
_ZN13CLocalisation16StealFromDeadPedEv:
mov al, byte ptr ds:[_ZN13CLocalisation9nastyGameE]
test al, al
setne al
ret
db 090h,090h,090h,090h,090h
.text ends
end
