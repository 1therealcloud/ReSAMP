.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cbc68:byte
extern unk_b6b9d4:byte
extern unk_b6ba34:byte
public sub_84ced0
.text segment byte public use32 'CODE'
sub_84ced0:
fld dword ptr ds:[unk_b6b9d4]
fsub dword ptr ds:[unk_8cbc68]
fstp dword ptr ds:[unk_b6ba34]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
