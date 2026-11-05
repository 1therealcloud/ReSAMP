.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _LcidFromHexString:near
extern _TestDefaultCountry:near
extern _strlen:near
extern strcasecmp:near
extern strncasecmp:near
extern sub_82aad4:near
extern sub_8308c9:near
extern unk_8e31bc:byte
extern unk_c9af04:byte
extern unk_c9af05:byte
extern unk_c9af08:byte
extern unk_c9af0c:byte
extern unk_c9af10:byte
extern unk_c9af14:byte
extern unk_c9af18:byte
extern unk_c9af1c:byte
extern unk_c9af20:byte
extern unk_c9af24:byte
public sub_830940
public loc_83098d
public loc_8309d1
public loc_8309e0
public loc_830a06
public loc_830a58
public loc_830a73
public loc_830a79
public loc_830af7
public loc_830b20
public loc_830b2c
public loc_830b41
public loc_830b4e
public loc_830b50
.text segment byte public use32 'CODE'
sub_830940:
push ebp
mov ebp, esp
sub esp, 07Ch
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
mov edx, dword ptr [ebp + 8]
push esi
mov dword ptr [ebp - 4], eax
call near ptr _LcidFromHexString
mov esi, eax
push 078h
lea eax, [ebp - 07Ch]
push eax
mov eax, dword ptr ds:[unk_c9af14]
neg eax
sbb eax, eax
and eax, 0FFFFF005h
add eax, 01002h
push eax
push esi
call dword ptr ds:[unk_c9af24]
test eax, eax
jne short loc_83098d
and dword ptr ds:[unk_c9af04], eax
inc eax
jmp near ptr loc_830b50
loc_83098d:
push ebx
push edi
lea eax, [ebp - 07Ch]
push eax
push dword ptr ds:[unk_c9af18]
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
mov ebx, 0FFFFF002h
mov edi, 01001h
jne near ptr loc_830a79
push 078h
lea eax, [ebp - 07Ch]
push eax
mov eax, dword ptr ds:[unk_c9af10]
neg eax
sbb eax, eax
and eax, ebx
add eax, edi
push eax
push esi
call dword ptr ds:[unk_c9af24]
test eax, eax
jne short loc_8309e0
loc_8309d1:
and dword ptr ds:[unk_c9af04], 0
xor eax, eax
inc eax
jmp near ptr loc_830b4e
loc_8309e0:
lea eax, [ebp - 07Ch]
push eax
push dword ptr ds:[unk_c9af20]
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_830a06
or word ptr ds:[unk_c9af04], 0304h
mov dword ptr ds:[unk_c9af08], esi
jmp short loc_830a73
loc_830a06:
test byte ptr ds:[unk_c9af04], 2
jne short loc_830a79
mov eax, dword ptr ds:[unk_c9af1c]
test eax, eax
je short loc_830a58
push eax
lea eax, [ebp - 07Ch]
push eax
push dword ptr ds:[unk_c9af20]
call near ptr strncasecmp
add esp, 0Ch
test eax, eax
jne short loc_830a58
push dword ptr ds:[unk_c9af20]
or dword ptr ds:[unk_c9af04], 2
mov dword ptr ds:[unk_c9af0c], esi
call near ptr _strlen
cmp eax, dword ptr ds:[unk_c9af1c]
pop ecx
jne short loc_830a79
mov dword ptr ds:[unk_c9af08], esi
jmp short loc_830a79
loc_830a58:
test byte ptr ds:[unk_c9af04], 1
jne short loc_830a79
push esi
call near ptr _TestDefaultCountry
test eax, eax
pop ecx
je short loc_830a79
or dword ptr ds:[unk_c9af04], 1
loc_830a73:
mov dword ptr ds:[unk_c9af0c], esi
loc_830a79:
mov ecx, dword ptr ds:[unk_c9af04]
mov eax, 0300h
and ecx, eax
cmp ecx, eax
je near ptr loc_830b41
push 078h
lea eax, [ebp - 07Ch]
push eax
mov eax, dword ptr ds:[unk_c9af10]
neg eax
sbb eax, eax
and eax, ebx
add eax, edi
push eax
push esi
call dword ptr ds:[unk_c9af24]
test eax, eax
je near ptr loc_8309d1
lea eax, [ebp - 07Ch]
push eax
push dword ptr ds:[unk_c9af20]
call near ptr strcasecmp
pop ecx
xor edi, edi
test eax, eax
pop ecx
jne short loc_830af7
or byte ptr ds:[unk_c9af05], 2
cmp dword ptr ds:[unk_c9af10], edi
jne short loc_830b2c
cmp dword ptr ds:[unk_c9af1c], edi
je short loc_830b2c
push dword ptr ds:[unk_c9af20]
call near ptr _strlen
cmp eax, dword ptr ds:[unk_c9af1c]
pop ecx
jne short loc_830b2c
push 1
jmp short loc_830b20
loc_830af7:
cmp dword ptr ds:[unk_c9af10], edi
jne short loc_830b41
mov eax, dword ptr ds:[unk_c9af1c]
cmp eax, edi
je short loc_830b41
push eax
lea eax, [ebp - 07Ch]
push eax
push dword ptr ds:[unk_c9af20]
call near ptr strncasecmp
add esp, 0Ch
test eax, eax
jne short loc_830b41
push edi
loc_830b20:
push esi
call near ptr sub_8308c9
test eax, eax
pop ecx
pop ecx
je short loc_830b41
loc_830b2c:
or byte ptr ds:[unk_c9af05], 1
cmp dword ptr ds:[unk_c9af08], edi
jne short loc_830b41
mov dword ptr ds:[unk_c9af08], esi
loc_830b41:
mov eax, dword ptr ds:[unk_c9af04]
shr eax, 2
not eax
and eax, 1
loc_830b4e:
pop edi
pop ebx
loc_830b50:
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 4]
pop esi
call near ptr sub_82aad4
leave
ret 4
.text ends
end
