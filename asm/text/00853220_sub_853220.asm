.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_870e1c:byte
extern unk_c1a314:byte
public sub_853220
.text segment byte public use32 'CODE'
sub_853220:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_870e1c]
fstp dword ptr ds:[unk_c1a314]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
