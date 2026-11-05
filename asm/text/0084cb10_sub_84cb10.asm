.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_85f360:byte
extern unk_b61d68:byte
public sub_84cb10
.text segment byte public use32 'CODE'
sub_84cb10:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_85f360]
fstp dword ptr ds:[unk_b61d68]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
