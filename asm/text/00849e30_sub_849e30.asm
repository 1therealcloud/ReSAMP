.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859984:byte
extern unk_96c038:byte
public sub_849e30
.text segment byte public use32 'CODE'
sub_849e30:
fld dword ptr ds:[unk_859984]
fmul dword ptr ds:[unk_859984]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_96c038]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
