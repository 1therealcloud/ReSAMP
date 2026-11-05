.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_86bb0c:byte
extern unk_c02bbc:byte
public sub_850720
.text segment byte public use32 'CODE'
sub_850720:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_86bb0c]
fstp dword ptr ds:[unk_c02bbc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
