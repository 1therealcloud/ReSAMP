.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad23NewMouseControllerStateE:byte
public _sub_45AF70
.text segment byte public use32 'CODE'
_sub_45AF70:
mov al, byte ptr ds:[_ZN4CPad23NewMouseControllerStateE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
