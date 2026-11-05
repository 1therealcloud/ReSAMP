.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_859f8c:byte
extern unk_a957c0:byte
public sub_84af40
.text segment byte public use32 'CODE'
sub_84af40:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_859f8c]
fstp dword ptr ds:[unk_a957c0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
