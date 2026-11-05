.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e30a0:byte
extern unknown_libname_84:near
public unknown_libname_37
public loc_825de6
public loc_825df3
public loc_825df8
.text segment byte public use32 'CODE'
unknown_libname_37:
mov edx, offset unk_8e30a0
jmp near ptr unknown_libname_84
db 0D9h,0C9h
loc_825de6:
db 083h,03Dh,00h,0ACh,0C9h,00h,01h,074h,04h,0D9h,0F8h,0EBh,05h
loc_825df3:
db 0E8h,054h,0C1h,00h,00h
loc_825df8:
db 09Bh,0DFh,0E0h,09Bh,09Eh,07Ah,0E7h,0DDh,0D9h,0C3h,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
