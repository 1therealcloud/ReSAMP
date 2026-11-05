.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_859f5c:byte
extern unk_a957a8:byte
public sub_84ae80
.text segment byte public use32 'CODE'
sub_84ae80:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_859f5c]
fstp dword ptr ds:[unk_a957a8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
