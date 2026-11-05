.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_421fe0
public loc_422000
public loc_422003
public loc_422008
public loc_422010
.text segment byte public use32 'CODE'
sub_421fe0:
mov eax, dword ptr [esp + 4]
movsx eax, word ptr [eax + 022h]
add eax, 0FFFFFE6Dh
cmp eax, 079h
db 077h,011h ; ja 0x422003
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x422010]
dd offset loc_422010
db 0FFh,024h,08Dh,08h,020h,042h,00h ; jmp dword ptr [ecx*4 + 0x422008]
loc_422000:
mov al, 1
ret
loc_422003:
xor al, al
ret
db 08Bh,0FFh
loc_422008:
dd offset loc_422000
db 03h,020h,042h,00h
loc_422010:
db 00h,01h,01h,00h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,00h,01h,01h,01h
db 01h,01h,00h,01h,01h,01h,01h,01h,00h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,00h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,00h
db 00h,01h,01h,01h,01h,01h,01h,01h,01h,00h,090h,090h,090h,090h,090h,090h
.text ends
end
