.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _rand:near
extern unk_858628:byte
extern unk_858b14:byte
extern unk_858b18:byte
extern unk_858b3c:byte
public sub_6e4040
public loc_6e408f
public loc_6e40c2
.text segment byte public use32 'CODE'
sub_6e4040:
push ecx
call near ptr _rand
and eax, 0FFFFh
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
cmp eax, 050h
jge short loc_6e408f
call near ptr _rand
and eax, 0FFFFh
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858b3c]
add esp, 4
jmp near ptr __ftol2
loc_6e408f:
cmp eax, 05Ah
jge short loc_6e40c2
call near ptr _rand
and eax, 0FFFFh
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858b18]
call near ptr __ftol2
mov ecx, 3
sub ecx, eax
mov eax, ecx
pop ecx
ret
loc_6e40c2:
xor edx, edx
cmp eax, 061h
setge dl
add edx, 5
mov eax, edx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
