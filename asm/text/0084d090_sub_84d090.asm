.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cbd64:byte
extern unk_8cbd68:byte
extern unk_b6ba70:byte
public sub_84d090
.text segment byte public use32 'CODE'
sub_84d090:
fld dword ptr ds:[unk_8cbd68]
fsub dword ptr ds:[unk_8cbd64]
fstp dword ptr ds:[unk_b6ba70]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
