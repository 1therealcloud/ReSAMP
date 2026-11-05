.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_86b95c:byte
extern unk_c02b8c:byte
public sub_8505a0
.text segment byte public use32 'CODE'
sub_8505a0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_86b95c]
fstp dword ptr ds:[unk_c02b8c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
