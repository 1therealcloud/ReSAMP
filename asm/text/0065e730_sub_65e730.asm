.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _miCjBearBottle:byte
extern _miCjCiggy:byte
extern _rand:near
extern dummy_65E710:near
extern random:near
extern unk_858b14:byte
extern unk_85b320:byte
public sub_65e730
public loc_65e76e
public loc_65e774
public loc_65e786
public loc_65e7ab
public loc_65e7bd
public loc_65e7e9
.text segment byte public use32 'CODE'
sub_65e730:
mov eax, dword ptr [esp + 8]
test eax, eax
je near ptr loc_65e7bd
movsx eax, word ptr [eax + 022h]
movzx ecx, word ptr ds:[_miCjBearBottle]
cmp eax, ecx
jne short loc_65e786
call near ptr _rand
cmp eax, 03FFFh
jge short loc_65e774
mov edx, dword ptr [esp + 4]
movsx eax, word ptr [edx + 022h]
sub eax, 067h
je short loc_65e76e
sub eax, 2
mov eax, 012Bh
jne short loc_65e7e9
loc_65e76e:
mov eax, 012Dh
ret
loc_65e774:
push 4
push 0
call near ptr random
add esp, 8
add eax, 0117h
ret
loc_65e786:
movzx ecx, word ptr ds:[_miCjCiggy]
cmp eax, ecx
jne short loc_65e7bd
call near ptr _rand
cmp eax, 03FFFh
jge short loc_65e7ab
mov edx, dword ptr [esp + 4]
push edx
call near ptr dummy_65E710
add esp, 4
ret
loc_65e7ab:
push 8
push 0
call near ptr random
add esp, 8
add eax, 0117h
ret
loc_65e7bd:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_85b320]
call near ptr __ftol2
mov ecx, 0117h
sub ecx, eax
mov eax, ecx
loc_65e7e9:
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
