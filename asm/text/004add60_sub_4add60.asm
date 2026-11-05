.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4add60
public loc_4add7d
public loc_4add8a
public loc_4add9a
public loc_4adda0
public loc_4addac
.text segment byte public use32 'CODE'
sub_4add60:
mov edx, dword ptr [esp + 4]
mov byte ptr [edx], 0
mov eax, dword ptr [ecx + 01Ch]
cmp eax, 034h
db 077h,02Bh ; ja 0x4add9a
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x4addac]
dd offset loc_4addac
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4adda0]
dd offset loc_4adda0
loc_4add7d:
mov al, byte ptr [ecx + 041h]
test al, al
je short loc_4add9a
mov byte ptr [edx], 1
ret 4
loc_4add8a:
mov al, byte ptr [ecx + 041h]
test al, al
je short loc_4add9a
cmp dword ptr [ecx + 020h], 9
jne short loc_4add9a
mov byte ptr [edx], 1
loc_4add9a:
ret 4
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4adda0:
dd offset loc_4add7d
dd offset loc_4add8a
dd offset loc_4add9a
loc_4addac:
db 00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h
db 02h,02h,02h,02h,02h,02h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,02h,02h,02h,01h,02h,02h,02h,02h,02h,02h,02h,00h,02h
db 02h,02h,02h,02h,01h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
