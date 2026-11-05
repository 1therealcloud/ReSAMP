.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aUnknownException:byte
public unknown_libname_32
public loc_822e51
.text segment byte public use32 'CODE'
unknown_libname_32:
mov eax, dword ptr [ecx + 4]
test eax, eax
jne short loc_822e51
mov eax, offset aUnknownException
loc_822e51:
ret
db 056h,08Dh,044h,024h,08h,050h,08Bh,0F1h,0E8h,049h,0FFh,0FFh,0FFh,0C7h,06h,0A0h
db 07Eh,088h,00h,08Bh,0C6h,05Eh,0C2h,04h,00h,056h,0FFh,074h,024h,08h,08Bh,0F1h
db 0E8h,06Eh,0FFh,0FFh,0FFh,0C7h,06h,0A0h,07Eh,088h,00h,08Bh,0C6h,05Eh,0C2h,04h
db 00h
.text ends
end
