.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_872758:byte
extern unk_c6a190:byte
public sub_854b40
.text segment byte public use32 'CODE'
sub_854b40:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_872758]
fstp dword ptr ds:[unk_c6a190]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
