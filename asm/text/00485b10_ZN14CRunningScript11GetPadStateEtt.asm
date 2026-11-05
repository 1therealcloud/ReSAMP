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
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x485bc4]
dd offset loc_485bc4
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
dd offset loc_485b39
dd offset loc_485b40
dd offset loc_485b47
dd offset loc_485b4e
dd offset loc_485b55
dd offset loc_485b5c
dd offset loc_485b63
dd offset loc_485b6a
dd offset loc_485b71
dd offset loc_485b78
dd offset loc_485b7f
dd offset loc_485b86
dd offset loc_485b8d
dd offset loc_485b94
dd offset loc_485b9b
dd offset loc_485ba2
dd offset loc_485ba9
dd offset loc_485bb0
dd offset loc_485bb7
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
