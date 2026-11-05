.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __unlock_fhandle:near
public sub_8363b7
public loc_8363bf
public loc_8363cd
.text segment byte public use32 'CODE'
sub_8363b7:
push ebx
call near ptr __unlock_fhandle
pop ecx
ret
loc_8363bf:
db 0E8h,0BDh,04Dh,0FFh,0FFh,0C7h,00h,09h,00h,00h,00h,083h,0C8h,0FFh
loc_8363cd:
db 0E8h,049h,023h,0FFh,0FFh,0C3h
.text ends
end
