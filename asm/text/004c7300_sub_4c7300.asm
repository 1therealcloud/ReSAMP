.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4c7300
public loc_4c7325
public loc_4c732b
public loc_4c7331
.text segment byte public use32 'CODE'
sub_4c7300:
push esi
mov si, word ptr [ecx + 03Eh]
test si, si
jl short loc_4c732b
mov ax, word ptr [ecx + 040h]
test ax, ax
jl short loc_4c732b
inc word ptr [ecx + 042h]
mov dx, word ptr [ecx + 042h]
cmp dx, ax
jg short loc_4c7325
cmp dx, si
jge short loc_4c7331
loc_4c7325:
mov word ptr [ecx + 042h], si
pop esi
ret
loc_4c732b:
mov word ptr [ecx + 042h], 0FFFFh
loc_4c7331:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
