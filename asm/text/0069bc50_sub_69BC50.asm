.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_69BC50
public loc_69bc7a
public loc_69bc88
public loc_69bc8b
public loc_69bc90
public loc_69bc98
.text segment byte public use32 'CODE'
_sub_69BC50:
mov eax, dword ptr [esp + 4]
cmp eax, 0405h
db 07Fh,01Fh ; jg 0x69bc7a
cmp eax, 0404h
db 07Dh,029h ; jge 0x69bc8b
add eax, 0FFFFFC04h
cmp eax, 6
db 077h,01Ch ; ja 0x69bc88
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x69bc98]
dd offset loc_69bc98
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x69bc90]
dd offset loc_69bc90
loc_69bc7a:
cmp eax, 044Dh
je short loc_69bc8b
cmp eax, 05DEh
je short loc_69bc8b
loc_69bc88:
xor al, al
ret
loc_69bc8b:
mov al, 1
ret
mov edi, edi
loc_69bc90:
dd offset loc_69bc8b
dd offset loc_69bc88
loc_69bc98:
db 00h,01h,00h,00h,00h,01h,00h,090h
.text ends
end
