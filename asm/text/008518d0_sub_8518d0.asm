.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_86d20c:byte
extern unk_c0e990:byte
public sub_8518d0
.text segment byte public use32 'CODE'
sub_8518d0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_86d20c]
fstp dword ptr ds:[unk_c0e990]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
