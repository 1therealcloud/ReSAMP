.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_870c18:byte
extern unk_c196e4:byte
public sub_852ef0
.text segment byte public use32 'CODE'
sub_852ef0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_870c18]
fstp dword ptr ds:[unk_c196e4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
