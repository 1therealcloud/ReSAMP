.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_866dac:byte
extern unk_bb420c:byte
public sub_84f940
.text segment byte public use32 'CODE'
sub_84f940:
fld dword ptr ds:[unk_866dac]
fmul dword ptr ds:[unk_866dac]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_bb420c]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
