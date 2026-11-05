.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b7c538:byte
public _sub_712F40
.text segment byte public use32 'CODE'
_sub_712F40:
fld dword ptr ds:[unk_b7c538]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
