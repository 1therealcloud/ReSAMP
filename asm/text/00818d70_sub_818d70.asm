.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e2a08:byte
extern unk_8e2a0c:byte
public sub_818d70
public loc_818d7f
public loc_818d9f
.text segment byte public use32 'CODE'
sub_818d70:
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_818d7f
call dword ptr ds:[unk_8e2a08]
loc_818d7f:
mov eax, 0150006h
jmp dword ptr ds:[unk_8e2a0c]
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0A1h,08h,02Ah,08Eh,00h,0Bh,0C0h,074h,06h,0FFh
db 015h,08h,02Ah,08Eh,00h
loc_818d9f:
db 0B8h,07h,00h,015h,00h,0FFh,025h,0Ch,02Ah,08Eh,00h,0CCh,0CCh,0CCh,0CCh,0CCh
db 0CCh
.text ends
end
