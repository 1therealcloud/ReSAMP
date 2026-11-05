.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CWeapon13ms_bTakePhotoE:byte
public _sub_53D680
.text segment byte public use32 'CODE'
_sub_53D680:
mov al, byte ptr ds:[_ZN7CWeapon13ms_bTakePhotoE]
test al, al
setne al
ret
db 090h,090h,090h,090h,090h
.text ends
end
