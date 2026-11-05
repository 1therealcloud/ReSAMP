.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859b58:byte
extern unk_c0fcb5:byte
public dummy_611B60
public loc_611b70
.text segment byte public use32 'CODE'
dummy_611B60:
mov al, byte ptr ds:[unk_c0fcb5]
test al, al
je short loc_611b70
fld dword ptr ds:[unk_859b58]
ret
loc_611b70:
fld dword ptr ds:[fOne]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
