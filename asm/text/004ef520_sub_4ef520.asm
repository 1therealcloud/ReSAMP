.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4ef520
public loc_4ef530
public loc_4ef54e
public loc_4ef562
.text segment byte public use32 'CODE'
sub_4ef520:
push ebx
push esi
mov si, word ptr [esp + 0Ch]
xor bl, bl
xor edx, edx
jmp short loc_4ef530
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4ef530:
movsx eax, dx
imul eax, eax, 074h
add eax, ecx
cmp word ptr [eax + 05Ch], 0
je short loc_4ef54e
cmp word ptr [eax + 4], si
jne short loc_4ef54e
cmp word ptr [eax + 062h], 0
jne short loc_4ef562
mov bl, 1
loc_4ef54e:
inc edx
cmp dx, 012Ch
jl short loc_4ef530
xor eax, eax
test bl, bl
pop esi
setne al
pop ebx
ret 4
loc_4ef562:
pop esi
mov ax, 2
pop ebx
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
