.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN8CClothes20GetTextureDependencyEi
public loc_5a7eb7
public loc_5a7eba
public loc_5a7ec0
public loc_5a7ec6
public loc_5a7ecc
public loc_5a7ed2
public loc_5a7ed8
public loc_5a7ede
public loc_5a7ee4
public loc_5a7eea
public loc_5a7ef0
public loc_5a7f18
.text segment byte public use32 'CODE'
_ZN8CClothes20GetTextureDependencyEi:
mov eax, dword ptr [esp + 4]
cmp eax, 011h
db 077h,041h ; ja 0x5a7eea
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x5a7f18]
dd offset loc_5a7f18
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x5a7ef0]
dd offset loc_5a7ef0
loc_5a7eb7:
xor eax, eax
ret
loc_5a7eba:
mov eax, 1
ret
loc_5a7ec0:
mov eax, 9
ret
loc_5a7ec6:
mov eax, 3
ret
loc_5a7ecc:
mov eax, 4
ret
loc_5a7ed2:
mov eax, 5
ret
loc_5a7ed8:
mov eax, 6
ret
loc_5a7ede:
mov eax, 7
ret
loc_5a7ee4:
mov eax, 8
ret
loc_5a7eea:
mov eax, 0Ah
ret
loc_5a7ef0:
dd offset loc_5a7eb7
dd offset loc_5a7eba
dd offset loc_5a7ec6
dd offset loc_5a7ecc
dd offset loc_5a7eea
dd offset loc_5a7ed2
dd offset loc_5a7ed8
dd offset loc_5a7ede
dd offset loc_5a7ee4
dd offset loc_5a7ec0
loc_5a7f18:
db 00h,01h,02h,03h,04h,04h,04h,04h,04h,04h,04h,04h,04h,05h,06h,07h
db 08h,09h,090h,090h,090h,090h,090h,090h
.text ends
end
