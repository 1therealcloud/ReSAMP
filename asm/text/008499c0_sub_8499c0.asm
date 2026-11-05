.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_85907c:byte
extern unk_9691a8:byte
public sub_8499c0
.text segment byte public use32 'CODE'
sub_8499c0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_85907c]
fstp dword ptr ds:[unk_9691a8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
