.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public unknown_libname_76
public loc_82a78f
public loc_82a7b7
public loc_82a7b8
.text segment byte public use32 'CODE'
unknown_libname_76:
fldln2
fxch st(1)
ftst
wait
fnstsw word ptr [ebp - 0A0h]
wait
test byte ptr [ebp - 09Fh], 041h
db 075h,0D2h ; jne 0x82a743
fyl2x
ret
db 0C6h,085h,070h,0FFh,0FFh,0FFh,02h,0DDh,0D8h,0DBh,02Dh,06Ah,031h,08Eh,00h,0C3h
db 0Ah,0C9h,075h,053h,0C3h,0D9h,0ECh,0EBh,02h,0D9h,0EDh
loc_82a78f:
db 0D9h,0C9h,0Ah,0C9h,075h,0AEh,0D9h,0F1h,0C3h,0E9h,02Eh,0E6h,0FFh,0FFh,0E8h,0CFh
db 00h,00h,00h,0DDh,0D8h,0DDh,0D8h,0Ah,0C9h,075h,0Eh,0D9h,0EEh,083h,0F8h,01h
db 075h,06h,0Ah,0EDh,074h,02h,0D9h,0E0h
loc_82a7b7:
db 0C3h
loc_82a7b8:
db 0C6h,085h,070h,0FFh,0FFh,0FFh,02h,0DBh,02Dh,060h,031h,08Eh,00h,083h,0F8h,01h
db 075h,0EDh,0Ah,0EDh,074h,0E9h,0D9h,0E0h,0EBh,0E5h,0DDh,0D8h
.text ends
end
