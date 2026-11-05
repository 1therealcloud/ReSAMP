.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN5CFont28RemapCharacterWithoutGraphicEt
public loc_71965b
public loc_719661
.text segment byte public use32 'CODE'
_ZN5CFont28RemapCharacterWithoutGraphicEt:
mov al, byte ptr [esp + 4]
cmp al, 091h
jne short loc_71965b
mov al, 040h
ret
loc_71965b:
cmp al, 09Bh
jbe short loc_719661
xor al, al
loc_719661:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
