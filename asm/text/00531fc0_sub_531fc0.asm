.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858b34:byte
extern unk_858ca4:byte
extern unk_859030:byte
public sub_531fc0
public loc_531fda
public loc_531fe1
public loc_531fe8
public loc_531ff0
public loc_531ffc
.text segment byte public use32 'CODE'
sub_531fc0:
mov eax, dword ptr [esp + 4]
add eax, -0Ch
cmp eax, 8
db 077h,01Ch ; ja 0x531fe8
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x531ffc]
dd offset loc_531ffc
db 0FFh,024h,085h,0F0h,01Fh,053h,00h ; jmp dword ptr [eax*4 + 0x531ff0]
loc_531fda:
fld dword ptr ds:[unk_858b34]
ret
loc_531fe1:
fld dword ptr ds:[unk_858ca4]
ret
loc_531fe8:
fld dword ptr ds:[unk_859030]
ret
db 090h
loc_531ff0:
dd offset loc_531fda
db 0E1h,01Fh,053h,00h,0E8h,01Fh,053h,00h
loc_531ffc:
db 00h,02h,02h,02h,00h,00h,02h,02h,01h,090h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
