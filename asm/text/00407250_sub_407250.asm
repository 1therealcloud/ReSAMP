.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
public _sub_407250
.text segment byte public use32 'CODE'
_sub_407250:
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
