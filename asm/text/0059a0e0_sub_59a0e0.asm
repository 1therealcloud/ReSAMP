.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _rand:near
extern unk_858628:byte
extern unk_858b14:byte
public sub_59a0e0
public loc_59a10d
public loc_59a119
.text segment byte public use32 'CODE'
sub_59a0e0:
push ecx
call near ptr _rand
and eax, 0FFFFh
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
cmp eax, 032h
jle short loc_59a10d
xor eax, eax
pop ecx
ret
loc_59a10d:
cmp eax, 019h
jle short loc_59a119
mov eax, 3
pop ecx
ret
loc_59a119:
xor ecx, ecx
cmp eax, 0Ah
setle cl
dec ecx
and ecx, 0FFFFFFFDh
add ecx, 9
mov eax, ecx
pop ecx
ret
db 090h,090h,090h,090h
.text ends
end
