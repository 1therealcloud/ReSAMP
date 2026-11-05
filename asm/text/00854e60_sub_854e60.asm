.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_87293c:byte
extern unk_c71be4:byte
public sub_854e60
.text segment byte public use32 'CODE'
sub_854e60:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_87293c]
fstp dword ptr ds:[unk_c71be4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
