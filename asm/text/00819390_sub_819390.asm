.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e2a08:byte
extern unk_8e2a0c:byte
public sub_819390
public loc_81939f
public loc_8193bf
public loc_8193df
public loc_8193ff
public loc_81941f
public loc_81943f
public loc_81945f
public loc_81947f
public loc_81949f
.text segment byte public use32 'CODE'
sub_819390:
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81939f
call dword ptr ds:[unk_8e2a08]
loc_81939f:
mov eax, 015003Fh
jmp dword ptr ds:[unk_8e2a0c]
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0A1h,08h,02Ah,08Eh,00h,0Bh,0C0h,074h,06h,0FFh
db 015h,08h,02Ah,08Eh,00h
loc_8193bf:
db 0B8h,045h,00h,015h,00h,0FFh,025h,0Ch,02Ah,08Eh,00h,0CCh,0CCh,0CCh,0CCh,0CCh
db 0CCh,0A1h,08h,02Ah,08Eh,00h,0Bh,0C0h,074h,06h,0FFh,015h,08h,02Ah,08Eh,00h
loc_8193df:
db 0B8h,046h,00h,015h,00h,0FFh,025h,0Ch,02Ah,08Eh,00h,0CCh,0CCh,0CCh,0CCh,0CCh
db 0CCh,0A1h,08h,02Ah,08Eh,00h,0Bh,0C0h,074h,06h,0FFh,015h,08h,02Ah,08Eh,00h
loc_8193ff:
db 0B8h,047h,00h,015h,00h,0FFh,025h,0Ch,02Ah,08Eh,00h,0CCh,0CCh,0CCh,0CCh,0CCh
db 0CCh,0A1h,08h,02Ah,08Eh,00h,0Bh,0C0h,074h,06h,0FFh,015h,08h,02Ah,08Eh,00h
loc_81941f:
db 0B8h,05Bh,00h,015h,00h,0FFh,025h,0Ch,02Ah,08Eh,00h,0CCh,0CCh,0CCh,0CCh,0CCh
db 0CCh,0A1h,08h,02Ah,08Eh,00h,0Bh,0C0h,074h,06h,0FFh,015h,08h,02Ah,08Eh,00h
loc_81943f:
db 0B8h,05Ch,00h,015h,00h,0FFh,025h,0Ch,02Ah,08Eh,00h,0CCh,0CCh,0CCh,0CCh,0CCh
db 0CCh,0A1h,08h,02Ah,08Eh,00h,0Bh,0C0h,074h,06h,0FFh,015h,08h,02Ah,08Eh,00h
loc_81945f:
db 0B8h,05Dh,00h,015h,00h,0FFh,025h,0Ch,02Ah,08Eh,00h,0CCh,0CCh,0CCh,0CCh,0CCh
db 0CCh,0A1h,08h,02Ah,08Eh,00h,0Bh,0C0h,074h,06h,0FFh,015h,08h,02Ah,08Eh,00h
loc_81947f:
db 0B8h,05Eh,00h,015h,00h,0FFh,025h,0Ch,02Ah,08Eh,00h,0CCh,0CCh,0CCh,0CCh,0CCh
db 0CCh,0A1h,08h,02Ah,08Eh,00h,0Bh,0C0h,074h,06h,0FFh,015h,08h,02Ah,08Eh,00h
loc_81949f:
db 0B8h,05Fh,00h,015h,00h,0FFh,025h,0Ch,02Ah,08Eh,00h,0CCh,0CCh,0CCh,0CCh,0CCh
db 0CCh
.text ends
end
