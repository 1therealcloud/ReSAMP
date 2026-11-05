.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_86c654:byte
extern unk_c098a4:byte
public sub_851070
.text segment byte public use32 'CODE'
sub_851070:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_86c654]
fstp dword ptr ds:[unk_c098a4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
