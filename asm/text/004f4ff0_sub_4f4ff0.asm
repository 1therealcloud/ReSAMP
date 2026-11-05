.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cbcd0:byte
public sub_4f4ff0
public loc_4f5013
.text segment byte public use32 'CODE'
sub_4f4ff0:
mov al, byte ptr [ecx + 0B0h]
test al, al
jne short loc_4f5013
mov eax, dword ptr [esp + 4]
fld dword ptr [eax + 01Ch]
fcomp dword ptr ds:[unk_8cbcd0]
fnstsw ax
test ah, 5
jp short loc_4f5013
mov al, 1
ret 4
loc_4f5013:
xor al, al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
