.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _controlledCraneNumber:byte
public _sub_4700D0
.text segment byte public use32 'CODE'
_sub_4700D0:
mov dword ptr ds:[_controlledCraneNumber], 3
ret
db 090h,090h,090h,090h,090h
.text ends
end
