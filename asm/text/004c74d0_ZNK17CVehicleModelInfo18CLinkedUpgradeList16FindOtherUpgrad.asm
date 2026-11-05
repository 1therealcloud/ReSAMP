.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK17CVehicleModelInfo18CLinkedUpgradeList16FindOtherUpgradeEs
public loc_4c74e0
public loc_4c74f2
public loc_4c74f9
public loc_4c7501
.text segment byte public use32 'CODE'
_ZNK17CVehicleModelInfo18CLinkedUpgradeList16FindOtherUpgradeEs:
mov eax, dword ptr [ecx + 078h]
test eax, eax
je short loc_4c74f2
mov dx, word ptr [esp + 4]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4c74e0:
dec eax
cmp word ptr [ecx + eax*2], dx
je short loc_4c74f9
cmp word ptr [ecx + eax*2 + 03Ch], dx
je short loc_4c7501
test eax, eax
jne short loc_4c74e0
loc_4c74f2:
db 066h,0Dh,0FFh,0FFh ; or ax, 0xffff
ret 4
loc_4c74f9:
mov ax, word ptr [ecx + eax*2 + 03Ch]
ret 4
loc_4c7501:
mov ax, word ptr [ecx + eax*2]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
