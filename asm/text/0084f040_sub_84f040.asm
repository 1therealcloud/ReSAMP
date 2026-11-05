.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_866964:byte
extern unk_ba86c8:byte
public sub_84f040
.text segment byte public use32 'CODE'
sub_84f040:
fld dword ptr ds:[unk_866964]
fmul dword ptr ds:[unk_866964]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_ba86c8]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
