.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_8689a0:byte
extern unk_bc401c:byte
public sub_850020
.text segment byte public use32 'CODE'
sub_850020:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_8689a0]
fstp dword ptr ds:[unk_bc401c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
