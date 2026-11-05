.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_86f0f4:byte
extern unk_c18c38:byte
public sub_852360
.text segment byte public use32 'CODE'
sub_852360:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_86f0f4]
fstp dword ptr ds:[unk_c18c38]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
