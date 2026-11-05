.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_872344:byte
extern unk_c2b9bc:byte
public sub_854390
.text segment byte public use32 'CODE'
sub_854390:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_872344]
fstp dword ptr ds:[unk_c2b9bc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
