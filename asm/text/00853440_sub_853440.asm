.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_870f54:byte
extern unk_c1b33c:byte
public sub_853440
.text segment byte public use32 'CODE'
sub_853440:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_870f54]
fstp dword ptr ds:[unk_c1b33c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
