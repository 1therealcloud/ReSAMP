.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _rand:near
extern sub_591920:near
extern sub_599bb0:near
extern unk_858b14:byte
extern unk_859024:byte
extern unk_bb3de4:byte
public sub_599dc0
public loc_599dd7
public loc_599ddc
public loc_599e04
public loc_599e3c
public loc_599e46
public loc_599e4c
public loc_599e79
public loc_599e97
public loc_599eb5
public loc_599ecc
.text segment byte public use32 'CODE'
sub_599dc0:
mov eax, dword ptr [esp + 010h]
cmp eax, 2
push ebx
push ebp
push edi
mov edi, ecx
je short loc_599dd7
test eax, eax
mov eax, 2
jne short loc_599ddc
loc_599dd7:
mov eax, 1
loc_599ddc:
mov ebx, dword ptr [esp + 018h]
mov ebp, dword ptr [esp + 014h]
push 1
push eax
push ebx
push ebp
mov ecx, edi
call near ptr sub_591920
cmp eax, 1
mov dword ptr [esp + 014h], eax
jg short loc_599e04
pop edi
pop ebp
mov eax, 1
pop ebx
ret 010h
loc_599e04:
push esi
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 01Ch], eax
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_859024]
call near ptr __ftol2
mov esi, 2
sub esi, eax
mov eax, dword ptr [esp + 018h]
cmp eax, 3
jne short loc_599e3c
mov esi, eax
jmp short loc_599e4c
loc_599e3c:
mov ecx, eax
sub ecx, esi
jns short loc_599e46
mov esi, eax
jmp short loc_599e4c
loc_599e46:
cmp ecx, 1
jne short loc_599e4c
dec esi
loc_599e4c:
mov eax, dword ptr [esp + 014h]
cmp eax, -1
push esi
jne short loc_599ecc
mov eax, dword ptr ds:[unk_bb3de4]
cmp eax, 032h
jle short loc_599e79
mov eax, dword ptr [esp + 024h]
push eax
push ebx
push ebp
push 0
mov ecx, edi
call near ptr sub_599bb0
mov eax, esi
pop esi
pop edi
pop ebp
pop ebx
ret 010h
loc_599e79:
cmp eax, 019h
jle short loc_599e97
mov ecx, dword ptr [esp + 024h]
push ecx
push ebx
push ebp
push 3
mov ecx, edi
call near ptr sub_599bb0
mov eax, esi
pop esi
pop edi
pop ebp
pop ebx
ret 010h
loc_599e97:
cmp eax, 0Ah
mov ecx, edi
jle short loc_599eb5
mov edx, dword ptr [esp + 024h]
push edx
push ebx
push ebp
push 6
call near ptr sub_599bb0
mov eax, esi
pop esi
pop edi
pop ebp
pop ebx
ret 010h
loc_599eb5:
mov eax, dword ptr [esp + 024h]
push eax
push ebx
push ebp
push 9
call near ptr sub_599bb0
mov eax, esi
pop esi
pop edi
pop ebp
pop ebx
ret 010h
loc_599ecc:
mov ecx, dword ptr [esp + 024h]
push ecx
push ebx
push ebp
push eax
mov ecx, edi
call near ptr sub_599bb0
mov eax, esi
pop esi
pop edi
pop ebp
pop ebx
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
