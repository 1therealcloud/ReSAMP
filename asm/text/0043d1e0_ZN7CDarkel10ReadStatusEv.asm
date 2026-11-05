.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CDarkel6StatusE:byte
public _ZN7CDarkel10ReadStatusEv
.text segment byte public use32 'CODE'
_ZN7CDarkel10ReadStatusEv:
mov ax, word ptr ds:[_ZN7CDarkel6StatusE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
