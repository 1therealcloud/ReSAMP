.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _rand:near
extern sub_594970:near
extern unk_858628:byte
extern unk_858b14:byte
extern unk_86e630:byte
extern unk_870214:byte
public sub_675300
public loc_675310
public loc_675320
public loc_675325
public loc_675368
public loc_675396
public loc_6753c7
.text segment byte public use32 'CODE'
sub_675300:
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
push esi
mov ebp, ecx
push edi
lea edi, [ebp + 014h]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_675310:
mov eax, dword ptr [edi]
test eax, eax
je short loc_675320
cmp byte ptr [eax], 6
mov esi, 7
je short loc_675325
loc_675320:
mov esi, 6
loc_675325:
mov ecx, dword ptr [ebp + 0Ch]
lea eax, [ebp + 010h]
push eax
push edi
push esi
call near ptr sub_594970
cmp esi, 6
jne short loc_675396
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
cmp eax, 014h
jle short loc_675368
mov dword ptr [ebx], 0FFFFFFFFh
jmp short loc_6753c7
loc_675368:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_870214]
call near ptr __ftol2
mov ecx, 01388h
sub ecx, eax
mov dword ptr [ebx], ecx
jmp short loc_6753c7
loc_675396:
cmp esi, 7
jne short loc_6753c7
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_86e630]
call near ptr __ftol2
mov edx, 01388h
sub edx, eax
mov dword ptr [ebx], edx
loc_6753c7:
cmp dword ptr [edi], 0
je near ptr loc_675310
pop edi
pop esi
pop ebp
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
