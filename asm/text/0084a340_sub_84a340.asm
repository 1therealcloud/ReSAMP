.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_859bc4:byte
extern unk_97f63c:byte
public sub_84a340
.text segment byte public use32 'CODE'
sub_84a340:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_859bc4]
fstp dword ptr ds:[unk_97f63c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
