.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __Strftime:near
public _strftime
.text segment byte public use32 'CODE'
_strftime:
push 0
push dword ptr [esp + 014h]
push dword ptr [esp + 014h]
push dword ptr [esp + 014h]
push dword ptr [esp + 014h]
call near ptr __Strftime
add esp, 014h
ret
db 0A1h,084h,037h,08Eh,00h,0C3h,0A1h,080h,037h,08Eh,00h,0C3h,0A1h,0BCh,037h,08Eh
db 00h,0C3h
.text ends
end
