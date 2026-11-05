.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
extern unk_858970:byte
public CEventGunShot__m30
public loc_4ac6ee
.text segment byte public use32 'CODE'
CEventGunShot__m30:
mov al, byte ptr [ecx + 030h]
test al, al
je short loc_4ac6ee
fld dword ptr ds:[fZero]
ret
loc_4ac6ee:
fld dword ptr ds:[unk_858970]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
