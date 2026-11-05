.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CLocalisation10GermanGameEv:near
public _ZN6CStats18SafeToShowThisStatEh
public loc_5595b6
public loc_5595b9
public loc_5595bc
public loc_5595c4
.text segment byte public use32 'CODE'
_ZN6CStats18SafeToShowThisStatEh:
call near ptr _ZN13CLocalisation10GermanGameEv
test al, al
db 074h,020h ; je 0x5595b9
movzx eax, byte ptr [esp + 4]
add eax, 0FFFFFF59h
cmp eax, 02Ah
db 077h,011h ; ja 0x5595b9
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x5595c4]
dd offset loc_5595c4
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x5595bc]
dd offset loc_5595bc
loc_5595b6:
xor al, al
ret
loc_5595b9:
mov al, 1
ret
loc_5595bc:
dd offset loc_5595b6
dd offset loc_5595b9
loc_5595c4:
db 00h,00h,01h,01h,01h,01h,01h,01h,01h,01h,00h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,00h,00h,00h,00h,00h,090h
.text ends
end
