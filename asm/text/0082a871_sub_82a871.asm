.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e3192:byte
public sub_82a871
public loc_82a896
public loc_82a897
public loc_82a89e
public loc_82a8d6
.text segment byte public use32 'CODE'
sub_82a871:
fld st(0)
frndint
fcomp st(1)
wait
fnstsw ax
sahf
jne short loc_82a897
fld st(0)
fmul qword ptr ds:[unk_8e3192]
fld st(0)
frndint
fcompp
wait
fnstsw ax
sahf
je short loc_82a89e
mov eax, 1
loc_82a896:
ret
loc_82a897:
mov eax, 0
jmp short loc_82a896
loc_82a89e:
mov eax, 2
jmp short loc_82a896
db 056h,083h,0ECh,074h,08Bh,0F4h,056h,083h,0ECh,08h,0DDh,01Ch,024h,083h,0ECh,08h
db 0DDh,01Ch,024h,09Bh,0DDh,076h,08h,0E8h,080h,00h,00h,00h,083h,0C4h,014h,0DDh
db 066h,08h,0DDh,06h,083h,0C4h,074h,05Eh,085h,0C0h,074h,05h,0E9h,0A3h,0E5h,0FFh
db 0FFh
loc_82a8d6:
db 0C3h
.text ends
end
