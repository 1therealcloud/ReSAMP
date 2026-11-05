.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CCamera16GetLookDirectionEv
public loc_50aebb
public loc_50aec6
public loc_50aecb
.text segment byte public use32 'CODE'
_ZN7CCamera16GetLookDirectionEv:
movzx eax, byte ptr [ecx + 059h]
imul eax, eax, 0238h
add ecx, eax
mov ax, word ptr [ecx + 0180h]
db 066h,03Dh,012h,00h ; cmp ax, 0x12
je short loc_50aebb
db 066h,03Dh,010h,00h ; cmp ax, 0x10
je short loc_50aebb
db 066h,03Dh,016h,00h ; cmp ax, 0x16
je short loc_50aebb
db 066h,03Dh,04h,00h ; cmp ax, 4
jne short loc_50aec6
loc_50aebb:
mov eax, dword ptr [ecx + 019Ch]
cmp eax, 3
jne short loc_50aecb
loc_50aec6:
mov eax, 3
loc_50aecb:
ret
db 090h,090h,090h,090h
.text ends
end
