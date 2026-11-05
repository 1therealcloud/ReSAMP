.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_8701a0:byte
extern unk_c18f70:byte
public sub_852930
.text segment byte public use32 'CODE'
sub_852930:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_8701a0]
fstp dword ptr ds:[unk_c18f70]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
