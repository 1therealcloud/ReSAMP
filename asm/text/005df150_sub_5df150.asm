.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5df150
public loc_5df160
public loc_5df163
.text segment byte public use32 'CODE'
sub_5df150:
movzx eax, byte ptr [ecx + 0484h]
dec eax
je short loc_5df163
dec eax
je short loc_5df160
dec eax
jne short loc_5df163
loc_5df160:
xor al, al
ret
loc_5df163:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
