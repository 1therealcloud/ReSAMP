.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5b9340
public loc_5b9360
public loc_5b9373
public loc_5b937b
.text segment byte public use32 'CODE'
sub_5b9340:
push esi
mov si, word ptr [esp + 8]
cmp si, word ptr [ecx + 08Ch]
ja short loc_5b9373
cmp si, 1
jb short loc_5b9373
xor eax, eax
jmp short loc_5b9360
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5b9360:
movzx edx, word ptr [ecx + eax*2 + 090h]
test edx, edx
jle short loc_5b937b
add eax, edx
cmp eax, 040h
jl short loc_5b9360
loc_5b9373:
db 066h,0Dh,0FFh,0FFh ; or ax, 0xffff
pop esi
ret 4
loc_5b937b:
mov word ptr [ecx + eax*2 + 090h], si
sub word ptr [ecx + 08Ch], si
pop esi
ret 4
db 090h,090h
.text ends
end
