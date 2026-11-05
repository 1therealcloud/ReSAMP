.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _strcpy_0
.text segment byte public use32 'CODE'
_strcpy_0:
push edi
mov edi, dword ptr [esp + 8]
db 0EBh,06Eh ; jmp 0x826605
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
.text ends
end
