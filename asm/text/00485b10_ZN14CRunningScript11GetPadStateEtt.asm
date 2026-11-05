.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad6GetPadEi:near
public _ZN14CRunningScript11GetPadStateEtt
public loc_485b33
public loc_485b39
public loc_485b40
public loc_485b47
public loc_485b4e
public loc_485b55
public loc_485b5c
public loc_485b63
public loc_485b6a
public loc_485b71
public loc_485b78
public loc_485b7f
public loc_485b86
public loc_485b8d
public loc_485b94
public loc_485b9b
public loc_485ba2
public loc_485ba9
public loc_485bb0
public loc_485bb7
public loc_485bbe
public loc_485bc4
.text segment byte public use32 'CODE'
_ZN14CRunningScript11GetPadStateEtt:
movzx eax, word ptr [esp + 4]
push eax
call near ptr _ZN4CPad6GetPadEi
movzx ecx, word ptr [esp + 0Ch]
add esp, 4
cmp ecx, 013h
db 0Fh,087h,092h,00h,00h,00h ; ja 0x485bbe
db 0FFh,024h,08Dh,0C4h,05Bh,048h,00h ; jmp dword ptr [ecx*4 + 0x485bc4]
loc_485b33:
mov ax, word ptr [eax]
ret 8
loc_485b39:
mov ax, word ptr [eax + 2]
ret 8
loc_485b40:
mov ax, word ptr [eax + 4]
ret 8
loc_485b47:
mov ax, word ptr [eax + 6]
ret 8
loc_485b4e:
mov ax, word ptr [eax + 8]
ret 8
loc_485b55:
mov ax, word ptr [eax + 0Ah]
ret 8
loc_485b5c:
mov ax, word ptr [eax + 0Ch]
ret 8
loc_485b63:
mov ax, word ptr [eax + 0Eh]
ret 8
loc_485b6a:
mov ax, word ptr [eax + 010h]
ret 8
loc_485b71:
mov ax, word ptr [eax + 012h]
ret 8
loc_485b78:
mov ax, word ptr [eax + 014h]
ret 8
loc_485b7f:
mov ax, word ptr [eax + 016h]
ret 8
loc_485b86:
mov ax, word ptr [eax + 018h]
ret 8
loc_485b8d:
mov ax, word ptr [eax + 01Ah]
ret 8
loc_485b94:
mov ax, word ptr [eax + 01Ch]
ret 8
loc_485b9b:
mov ax, word ptr [eax + 01Eh]
ret 8
loc_485ba2:
mov ax, word ptr [eax + 020h]
ret 8
loc_485ba9:
mov ax, word ptr [eax + 022h]
ret 8
loc_485bb0:
mov ax, word ptr [eax + 024h]
ret 8
loc_485bb7:
mov ax, word ptr [eax + 026h]
ret 8
loc_485bbe:
xor ax, ax
ret 8
loc_485bc4:
dd offset loc_485b33
db 039h,05Bh,048h,00h,040h,05Bh,048h,00h,047h,05Bh,048h,00h,04Eh,05Bh,048h,00h
db 055h,05Bh,048h,00h,05Ch,05Bh,048h,00h,063h,05Bh,048h,00h,06Ah,05Bh,048h,00h
db 071h,05Bh,048h,00h,078h,05Bh,048h,00h,07Fh,05Bh,048h,00h,086h,05Bh,048h,00h
db 08Dh,05Bh,048h,00h,094h,05Bh,048h,00h,09Bh,05Bh,048h,00h,0A2h,05Bh,048h,00h
db 0A9h,05Bh,048h,00h,0B0h,05Bh,048h,00h,0B7h,05Bh,048h,00h,090h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
