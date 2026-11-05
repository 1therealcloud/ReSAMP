.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e2a08:byte
extern unk_8e2a0c:byte
public sub_8192b0
public loc_8192bf
public loc_8192df
public loc_8192ff
public loc_81931f
public loc_81933f
public loc_81935f
public loc_81937f
.text segment byte public use32 'CODE'
sub_8192b0:
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_8192bf
call dword ptr ds:[unk_8e2a08]
loc_8192bf:
mov eax, 0150034h
jmp dword ptr ds:[unk_8e2a0c]
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0A1h,08h,02Ah,08Eh,00h,0Bh,0C0h,074h,06h,0FFh
db 015h,08h,02Ah,08Eh,00h
loc_8192df:
db 0B8h,036h,00h,015h,00h,0FFh,025h,0Ch,02Ah,08Eh,00h,0CCh,0CCh,0CCh,0CCh,0CCh
db 0CCh,0A1h,08h,02Ah,08Eh,00h,0Bh,0C0h,074h,06h,0FFh,015h,08h,02Ah,08Eh,00h
loc_8192ff:
db 0B8h,038h,00h,015h,00h,0FFh,025h,0Ch,02Ah,08Eh,00h,0CCh,0CCh,0CCh,0CCh,0CCh
db 0CCh,0A1h,08h,02Ah,08Eh,00h,0Bh,0C0h,074h,06h,0FFh,015h,08h,02Ah,08Eh,00h
loc_81931f:
db 0B8h,03Bh,00h,015h,00h,0FFh,025h,0Ch,02Ah,08Eh,00h,0CCh,0CCh,0CCh,0CCh,0CCh
db 0CCh,0A1h,08h,02Ah,08Eh,00h,0Bh,0C0h,074h,06h,0FFh,015h,08h,02Ah,08Eh,00h
loc_81933f:
db 0B8h,03Ch,00h,015h,00h,0FFh,025h,0Ch,02Ah,08Eh,00h,0CCh,0CCh,0CCh,0CCh,0CCh
db 0CCh,0A1h,08h,02Ah,08Eh,00h,0Bh,0C0h,074h,06h,0FFh,015h,08h,02Ah,08Eh,00h
loc_81935f:
db 0B8h,03Dh,00h,015h,00h,0FFh,025h,0Ch,02Ah,08Eh,00h,0CCh,0CCh,0CCh,0CCh,0CCh
db 0CCh,0A1h,08h,02Ah,08Eh,00h,0Bh,0C0h,074h,06h,0FFh,015h,08h,02Ah,08Eh,00h
loc_81937f:
db 0B8h,03Eh,00h,015h,00h,0FFh,025h,0Ch,02Ah,08Eh,00h,0CCh,0CCh,0CCh,0CCh,0CCh
db 0CCh
.text ends
end
