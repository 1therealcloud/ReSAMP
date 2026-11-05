.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e2a08:byte
extern unk_8e2a0c:byte
public sub_818cd0
public loc_818cdf
public loc_818cff
public loc_818d1f
public loc_818d3f
public loc_818d5f
.text segment byte public use32 'CODE'
sub_818cd0:
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_818cdf
call dword ptr ds:[unk_8e2a08]
loc_818cdf:
mov eax, 0170010h
jmp dword ptr ds:[unk_8e2a0c]
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0A1h,08h,02Ah,08Eh,00h,0Bh,0C0h,074h,06h,0FFh
db 015h,08h,02Ah,08Eh,00h
loc_818cff:
db 0B8h,011h,00h,017h,00h,0FFh,025h,0Ch,02Ah,08Eh,00h,0CCh,0CCh,0CCh,0CCh,0CCh
db 0CCh,0A1h,08h,02Ah,08Eh,00h,0Bh,0C0h,074h,06h,0FFh,015h,08h,02Ah,08Eh,00h
loc_818d1f:
db 0B8h,012h,00h,017h,00h,0FFh,025h,0Ch,02Ah,08Eh,00h,0CCh,0CCh,0CCh,0CCh,0CCh
db 0CCh,0A1h,08h,02Ah,08Eh,00h,0Bh,0C0h,074h,06h,0FFh,015h,08h,02Ah,08Eh,00h
loc_818d3f:
db 0B8h,02h,00h,015h,00h,0FFh,025h,0Ch,02Ah,08Eh,00h,0CCh,0CCh,0CCh,0CCh,0CCh
db 0CCh,0A1h,08h,02Ah,08Eh,00h,0Bh,0C0h,074h,06h,0FFh,015h,08h,02Ah,08Eh,00h
loc_818d5f:
db 0B8h,03h,00h,015h,00h,0FFh,025h,0Ch,02Ah,08Eh,00h,0CCh,0CCh,0CCh,0CCh,0CCh
db 0CCh
.text ends
end
