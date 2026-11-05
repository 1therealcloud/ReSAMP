.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86c658:byte
extern unk_c098a8:byte
public sub_851090
.text segment byte public use32 'CODE'
sub_851090:
fld dword ptr ds:[unk_86c658]
fmul dword ptr ds:[unk_86c658]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c098a8]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
