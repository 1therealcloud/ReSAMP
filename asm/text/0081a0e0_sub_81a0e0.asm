.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e2a08:byte
extern unk_8e2a0c:byte
public sub_81a0e0
public loc_81a0ef
public loc_81a10f
public loc_81a12f
public loc_81a14f
public loc_81a16f
.text segment byte public use32 'CODE'
sub_81a0e0:
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81a0ef
call dword ptr ds:[unk_8e2a08]
loc_81a0ef:
mov eax, 020062h
jmp dword ptr ds:[unk_8e2a0c]
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0A1h,08h,02Ah,08Eh,00h,0Bh,0C0h,074h,06h,0FFh
db 015h,08h,02Ah,08Eh,00h
loc_81a10f:
db 0B8h,066h,00h,02h,00h,0FFh,025h,0Ch,02Ah,08Eh,00h,0CCh,0CCh,0CCh,0CCh,0CCh
db 0CCh,0A1h,08h,02Ah,08Eh,00h,0Bh,0C0h,074h,06h,0FFh,015h,08h,02Ah,08Eh,00h
loc_81a12f:
db 0B8h,067h,00h,02h,00h,0FFh,025h,0Ch,02Ah,08Eh,00h,0CCh,0CCh,0CCh,0CCh,0CCh
db 0CCh,0A1h,08h,02Ah,08Eh,00h,0Bh,0C0h,074h,06h,0FFh,015h,08h,02Ah,08Eh,00h
loc_81a14f:
db 0B8h,068h,00h,02h,00h,0FFh,025h,0Ch,02Ah,08Eh,00h,0CCh,0CCh,0CCh,0CCh,0CCh
db 0CCh,0A1h,08h,02Ah,08Eh,00h,0Bh,0C0h,074h,06h,0FFh,015h,08h,02Ah,08Eh,00h
loc_81a16f:
db 0B8h,069h,00h,02h,00h,0FFh,025h,0Ch,02Ah,08Eh,00h,0CCh,0CCh,0CCh,0CCh,0CCh
db 0CCh
.text ends
end
