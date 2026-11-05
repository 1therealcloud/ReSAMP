.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern relatedToWeapon:byte
extern unk_872ce4:byte
public shitWeapon
.text segment byte public use32 'CODE'
shitWeapon:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_872ce4]
fstp dword ptr ds:[relatedToWeapon]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
