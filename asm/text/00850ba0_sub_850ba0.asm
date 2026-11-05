.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86c190:byte
extern unk_c091b8:byte
public sub_850ba0
.text segment byte public use32 'CODE'
sub_850ba0:
fld dword ptr ds:[unk_86c190]
fmul dword ptr ds:[unk_86c190]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c091b8]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
