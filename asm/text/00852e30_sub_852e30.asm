.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_870a60:byte
extern unk_c196cc:byte
public sub_852e30
.text segment byte public use32 'CODE'
sub_852e30:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_870a60]
fstp dword ptr ds:[unk_c196cc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
