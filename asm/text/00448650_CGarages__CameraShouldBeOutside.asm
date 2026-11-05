.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CGarages19bCamShouldBeOutsideE:byte
public CGarages__CameraShouldBeOutside
.text segment byte public use32 'CODE'
CGarages__CameraShouldBeOutside:
mov al, byte ptr ds:[_ZN8CGarages19bCamShouldBeOutsideE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
