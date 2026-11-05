.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_86d218:byte
extern unk_c0fcd4:byte
public sub_851990
.text segment byte public use32 'CODE'
sub_851990:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_86d218]
fstp dword ptr ds:[unk_c0fcd4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
