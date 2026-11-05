.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c170d4:byte
public _sub_61C1E0
.text segment byte public use32 'CODE'
_sub_61C1E0:
fld dword ptr ds:[unk_c170d4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
