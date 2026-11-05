.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_864ff8:byte
extern unk_b9b7e8:byte
public sub_84eb00
.text segment byte public use32 'CODE'
sub_84eb00:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_864ff8]
fstp dword ptr ds:[unk_b9b7e8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
