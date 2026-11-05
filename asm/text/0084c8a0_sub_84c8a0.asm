.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8ae68c:byte
extern unk_8ae690:byte
extern unk_b613c8:byte
public sub_84c8a0
.text segment byte public use32 'CODE'
sub_84c8a0:
fld dword ptr ds:[unk_8ae690]
fsub dword ptr ds:[unk_8ae68c]
fstp dword ptr ds:[unk_b613c8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
