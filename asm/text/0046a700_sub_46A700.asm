.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _controlledCraneNumber:byte
public _sub_46A700
.text segment byte public use32 'CODE'
_sub_46A700:
mov dword ptr ds:[_controlledCraneNumber], 2
ret
db 090h,090h,090h,090h,090h
.text ends
end
