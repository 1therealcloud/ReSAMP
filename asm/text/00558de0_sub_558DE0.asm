.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aStat_f_D:byte
extern aStat_i_D:byte
extern gString:byte
extern sprintf:near
public _sub_558DE0
public loc_558e07
.text segment byte public use32 'CODE'
_sub_558DE0:
mov ax, word ptr [esp + 4]
db 066h,03Dh,052h,00h ; cmp ax, 0x52
jae short loc_558e07
movzx eax, ax
push eax
push offset aStat_f_D
push offset gString
call near ptr sprintf
add esp, 0Ch
mov eax, offset gString
ret
loc_558e07:
movzx ecx, ax
push ecx
push offset aStat_i_D
push offset gString
call near ptr sprintf
add esp, 0Ch
mov eax, offset gString
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
