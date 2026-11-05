.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c812fc:byte
public _sub_7136D0
.text segment byte public use32 'CODE'
_sub_7136D0:
fld dword ptr ds:[unk_c812fc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
