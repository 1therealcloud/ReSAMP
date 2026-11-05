.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4e4600
public loc_4e461b
public loc_4e4620
public loc_4e4628
public loc_4e4630
.text segment byte public use32 'CODE'
sub_4e4600:
movsx eax, word ptr [esp + 4]
add eax, -0Dh
cmp eax, 072h
db 077h,013h ; ja 0x4e4620
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x4e4630]
dd offset loc_4e4630
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4e4628]
dd offset loc_4e4628
loc_4e461b:
mov al, 1
ret 4
loc_4e4620:
xor al, al
ret 4
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4e4628:
dd offset loc_4e461b
dd offset loc_4e4620
loc_4e4630:
db 00h,01h,00h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 00h,00h,00h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
