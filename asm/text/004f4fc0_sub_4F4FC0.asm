.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858c80:byte
public _sub_4F4FC0
public loc_4f4fe0
.text segment byte public use32 'CODE'
_sub_4F4FC0:
mov ecx, dword ptr [esp + 4]
fld dword ptr [ecx + 040h]
fcomp dword ptr ds:[unk_858c80]
fnstsw ax
test ah, 041h
je short loc_4f4fe0
mov al, byte ptr [ecx + 046h]
test al, al
je short loc_4f4fe0
xor al, al
ret 4
loc_4f4fe0:
mov al, 1
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
