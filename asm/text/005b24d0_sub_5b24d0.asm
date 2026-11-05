.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CFileLoader8LoadLineEi:near
extern _Znwj:near
extern _atof:near
extern _strtok:near
extern aD:byte
extern sscanf:near
extern sub_5b24a0:near
extern unk_868b10:byte
public sub_5b24d0
public loc_5b2510
public loc_5b2569
public loc_5b2574
public loc_5b258f
public loc_5b2598
public loc_5b25b3
public loc_5b25d1
public loc_5b25e6
public loc_5b25e7
.text segment byte public use32 'CODE'
sub_5b24d0:
push ecx
push ebx
push ebp
push esi
mov esi, ecx
call near ptr sub_5b24a0
mov eax, dword ptr [esp + 014h]
push eax
or ebp, 0FFFFFFFFh
mov bl, 1
mov dword ptr [esp + 010h], 0
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 4
test eax, eax
je near ptr loc_5b25e7
push edi
lea edi, [esi + 095Ch]
mov esi, dword ptr [esp + 018h]
jmp short loc_5b2510
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5b2510:
mov cl, byte ptr [eax]
cmp cl, 023h
je near ptr loc_5b25d1
test cl, cl
je near ptr loc_5b25d1
mov edx, dword ptr [esp + 010h]
test edx, edx
jne short loc_5b2598
test bl, bl
je short loc_5b258f
inc ebp
add edi, 4
cmp ebp, 3
jg near ptr loc_5b25e6
lea ecx, [esp + 010h]
push ecx
push offset aD
push eax
call near ptr sscanf
add esp, 0Ch
test ebp, ebp
je short loc_5b2569
cmp ebp, 1
je short loc_5b2569
mov eax, dword ptr [esp + 010h]
lea edx, [eax + eax*4]
lea eax, [edx*8 + 4]
push eax
jmp short loc_5b2574
loc_5b2569:
mov ecx, dword ptr [esp + 010h]
shl ecx, 4
add ecx, 4
push ecx
loc_5b2574:
call near ptr _Znwj
mov dword ptr [edi], eax
fild dword ptr [esp + 014h]
mov edx, eax
add esp, 4
fstp dword ptr [edx]
mov esi, dword ptr [edi]
add esi, 4
xor bl, bl
jmp short loc_5b25d1
loc_5b258f:
cmp cl, 03Bh
jne short loc_5b25d1
mov bl, 1
jmp short loc_5b25d1
loc_5b2598:
mov ecx, dword ptr [esp + 010h]
dec ecx
push offset unk_868b10
push eax
mov dword ptr [esp + 018h], ecx
call near ptr _strtok
add esp, 8
test eax, eax
je short loc_5b25d1
loc_5b25b3:
push eax
call near ptr _atof
fstp dword ptr [esi]
push offset unk_868b10
push 0
add esi, 4
call near ptr _strtok
add esp, 0Ch
test eax, eax
jne short loc_5b25b3
loc_5b25d1:
mov eax, dword ptr [esp + 018h]
push eax
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 4
test eax, eax
jne near ptr loc_5b2510
loc_5b25e6:
pop edi
loc_5b25e7:
pop esi
pop ebp
pop ebx
pop ecx
ret 4
db 090h,090h
.text ends
end
