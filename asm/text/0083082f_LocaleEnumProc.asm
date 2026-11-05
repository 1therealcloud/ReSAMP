.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _LcidFromHexString:near
extern _TestDefaultCountry:near
extern strcasecmp:near
extern sub_82aad4:near
extern unk_8e31bc:byte
extern unk_c9af04:byte
extern unk_c9af08:byte
extern unk_c9af0c:byte
extern unk_c9af14:byte
extern unk_c9af18:byte
extern unk_c9af24:byte
public LocaleEnumProc
public loc_830879
public loc_8308ac
public loc_8308b9
.text segment byte public use32 'CODE'
LocaleEnumProc:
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
jne short loc_830879
and dword ptr ds:[unk_c9af04], eax
inc eax
jmp short loc_8308b9
loc_830879:
lea eax, [ebp - 07Ch]
push eax
push dword ptr ds:[unk_c9af18]
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_8308ac
push esi
call near ptr _TestDefaultCountry
test eax, eax
pop ecx
je short loc_8308ac
or dword ptr ds:[unk_c9af04], 4
mov dword ptr ds:[unk_c9af0c], esi
mov dword ptr ds:[unk_c9af08], esi
loc_8308ac:
mov eax, dword ptr ds:[unk_c9af04]
shr eax, 2
not eax
and eax, 1
loc_8308b9:
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 4]
pop esi
call near ptr sub_82aad4
leave
ret 4
.text ends
end
