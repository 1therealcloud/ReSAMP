.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_822e2f:near
extern unk_887eac:byte
public sub_822ebf
.text segment byte public use32 'CODE'
sub_822ebf:
mov dword ptr [ecx], offset unk_887eac
jmp near ptr sub_822e2f
db 056h,0FFh,074h,024h,08h,08Bh,0F1h,0E8h,0B8h,0FFh,0FFh,0FFh,0C7h,06h,0B8h,07Eh
db 088h,00h,08Bh,0C6h,05Eh,0C2h,04h,00h,056h,0FFh,074h,024h,08h,08Bh,0F1h,0E8h
db 0B9h,0FFh,0FFh,0FFh,0C7h,06h,0B8h,07Eh,088h,00h,08Bh,0C6h,05Eh,0C2h,04h,00h
.text ends
end
