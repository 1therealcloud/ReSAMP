.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4d0350:near
extern unk_859044:byte
public sub_4d0650
public loc_4d065f
public loc_4d0682
public loc_4d0694
public loc_4d0697
.text segment byte public use32 'CODE'
sub_4d0650:
push ecx
mov eax, dword ptr [ecx + 010h]
cmp word ptr [eax + 6], 1
jge short loc_4d065f
xor al, al
pop ecx
ret
loc_4d065f:
xor edx, edx
mov word ptr [ecx + 8], 1
mov word ptr [ecx + 0Ah], dx
cmp word ptr [eax + 6], 1
jne short loc_4d0682
mov word ptr [ecx + 8], dx
mov dword ptr [ecx + 0Ch], edx
call near ptr sub_4d0350
mov al, 1
pop ecx
ret
loc_4d0682:
mov dl, byte ptr [eax + 4]
mov eax, dword ptr [eax + 8]
shr dl, 1
test dl, 1
je short loc_4d0694
add eax, 010h
jmp short loc_4d0697
loc_4d0694:
add eax, 0Ah
loc_4d0697:
movsx eax, word ptr [eax + 8]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_859044]
fstp dword ptr [ecx + 0Ch]
call near ptr sub_4d0350
mov al, 1
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
