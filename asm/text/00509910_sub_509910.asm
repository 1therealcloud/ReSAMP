.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b7c50c:byte
public _sub_509910
.text segment byte public use32 'CODE'
_sub_509910:
fld dword ptr ds:[unk_b7c50c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
