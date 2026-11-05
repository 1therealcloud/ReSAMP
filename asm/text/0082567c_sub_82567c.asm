.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___crtGetStringTypeA:near
extern _free:near
extern _malloc:near
extern _memcmp:near
extern _strcmp:near
extern _strcpy_0:near
extern _strlen:near
extern aC_4:byte
extern aHH:byte
extern possibleCensoring?:near
extern sub_8266f0:near
extern sub_82aad4:near
extern unk_888188:byte
extern unk_8e2eb8:byte
extern unk_8e2f18:byte
extern unk_8e2f1c:byte
extern unk_8e2f38:byte
extern unk_8e2f3c:byte
extern unk_8e3054:byte
extern unk_8e3058:byte
extern unk_8e31bc:byte
extern unk_8e37c0:byte
extern unk_c9af28:byte
extern unk_c9af30:byte
extern unk_c9af40:byte
extern unk_c9af44:byte
extern unk_c9af4c:byte
public sub_82567c
public loc_8256ec
public loc_8256f3
public loc_82577a
public loc_8257a6
public loc_8257c9
public loc_825816
public loc_825818
public loc_82582b
public loc_825830
public loc_825835
public loc_825842
public loc_825870
public loc_825882
public loc_825888
public loc_82588a
.text segment byte public use32 'CODE'
sub_82567c:
push ebp
lea ebp, [esp - 074h]
sub esp, 01C0h
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 078h]
push esi
mov dword ptr [ebp + 070h], eax
lea eax, [ebp + 068h]
push eax
lea eax, [ebp + 048h]
push eax
lea eax, [ebp - 04Ch]
push eax
push dword ptr [ebp + 07Ch]
call near ptr possibleCensoring?
add esp, 014h
test eax, eax
je near ptr loc_82588a
push ebx
lea ebx, [esi + esi*2]
push edi
shl ebx, 2
push dword ptr [ebx + unk_8e3054]
lea eax, [ebp - 04Ch]
push eax
call near ptr _strcmp
test eax, eax
pop ecx
pop ecx
je near ptr loc_825882
lea eax, [ebp - 04Ch]
push eax
call near ptr _strlen
inc eax
push eax
call near ptr _malloc
test eax, eax
pop ecx
pop ecx
mov dword ptr [ebp + 060h], eax
jne short loc_8256f3
loc_8256ec:
xor eax, eax
jmp near ptr loc_825888
loc_8256f3:
mov eax, dword ptr [ebx + unk_8e3054]
mov dword ptr [ebp + 064h], eax
lea edi, [esi*4 + unk_c9af28]
mov eax, dword ptr [edi]
mov dword ptr [ebp + 050h], eax
lea eax, [esi + esi*2]
lea eax, [eax*2 + unk_c9af4c]
push 6
push eax
mov dword ptr [ebp + 06Ch], eax
lea eax, [ebp + 038h]
push eax
call near ptr sub_8266f0
mov eax, dword ptr ds:[unk_c9af40]
mov dword ptr [ebp + 05Ch], eax
lea eax, [ebp - 04Ch]
push eax
push dword ptr [ebp + 060h]
call near ptr _strcpy_0
mov dword ptr [ebx + unk_8e3054], eax
movzx eax, word ptr [ebp + 048h]
mov dword ptr [edi], eax
push 6
lea eax, [ebp + 048h]
push eax
push dword ptr [ebp + 06Ch]
call near ptr sub_8266f0
add esp, 020h
cmp esi, 2
jne near ptr loc_825835
mov eax, dword ptr [ebp + 068h]
mov ecx, dword ptr ds:[unk_8e2f38]
and dword ptr [ebp + 06Ch], 0
mov dword ptr ds:[unk_c9af40], eax
mov eax, dword ptr ds:[unk_8e2f3c]
mov dword ptr [ebp + 058h], eax
mov eax, offset unk_8e2f18
loc_82577a:
mov edx, dword ptr [ebp + 068h]
cmp edx, dword ptr [eax]
je short loc_8257a6
mov edx, dword ptr [eax]
inc dword ptr [ebp + 06Ch]
mov dword ptr [eax], ecx
mov ecx, dword ptr [ebp + 058h]
mov dword ptr [ebp + 040h], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [ebp + 040h]
add eax, 8
cmp eax, offset aC_4
mov dword ptr [ebp + 058h], edx
jl short loc_82577a
jmp short loc_8257c9
loc_8257a6:
mov eax, dword ptr [ebp + 06Ch]
lea eax, [eax*8 + unk_8e2f18]
mov edx, dword ptr [eax]
mov dword ptr ds:[unk_8e2f18], edx
mov edx, dword ptr [eax + 4]
mov dword ptr ds:[unk_8e2f1c], edx
mov dword ptr [eax], ecx
mov ecx, dword ptr [ebp + 058h]
mov dword ptr [eax + 4], ecx
loc_8257c9:
cmp dword ptr [ebp + 06Ch], 5
jne short loc_82582b
push 1
push dword ptr ds:[unk_c9af30]
lea eax, [ebp - 014Ch]
push dword ptr [ebp + 068h]
push eax
push 07Fh
push offset unk_888188
push 1
call near ptr ___crtGetStringTypeA
add esp, 01Ch
test eax, eax
je short loc_825816
push 0FEh
lea eax, [ebp - 014Ch]
push offset aHH
push eax
call near ptr _memcmp
add esp, 0Ch
neg eax
sbb eax, eax
inc eax
jmp short loc_825818
loc_825816:
xor eax, eax
loc_825818:
mov ecx, dword ptr ds:[unk_c9af40]
mov dword ptr ds:[unk_8e2f1c], eax
mov dword ptr ds:[unk_8e2f18], ecx
jmp short loc_825830
loc_82582b:
mov eax, dword ptr ds:[unk_8e2f1c]
loc_825830:
mov dword ptr ds:[unk_8e37c0], eax
loc_825835:
cmp esi, 1
jne short loc_825842
mov eax, dword ptr [ebp + 068h]
mov dword ptr ds:[unk_c9af44], eax
loc_825842:
call dword ptr [ebx + unk_8e3058]
test eax, eax
je short loc_825870
mov eax, dword ptr [ebp + 064h]
push dword ptr [ebp + 060h]
mov dword ptr [ebx + unk_8e3054], eax
call near ptr _free
mov eax, dword ptr [ebp + 050h]
mov dword ptr [edi], eax
mov eax, dword ptr [ebp + 05Ch]
pop ecx
mov dword ptr ds:[unk_c9af40], eax
jmp near ptr loc_8256ec
loc_825870:
cmp dword ptr [ebp + 064h], offset unk_8e2eb8
je short loc_825882
push dword ptr [ebp + 064h]
call near ptr _free
pop ecx
loc_825882:
mov eax, dword ptr [ebx + unk_8e3054]
loc_825888:
pop edi
pop ebx
loc_82588a:
mov ecx, dword ptr [ebp + 070h]
xor ecx, dword ptr [ebp + 078h]
call near ptr sub_82aad4
add ebp, 074h
leave
ret
.text ends
end
