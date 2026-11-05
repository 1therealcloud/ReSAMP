.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_86c18c:byte
extern unk_c091b4:byte
public sub_850b80
.text segment byte public use32 'CODE'
sub_850b80:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_86c18c]
fstp dword ptr ds:[unk_c091b4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
