.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _GetPrimaryLen:near
extern _LcidFromHexString:near
extern _strlen:near
extern sub_82aad4:near
extern unk_8e31bc:byte
extern unk_c9af20:byte
extern unk_c9af24:byte
public sub_8308c9
public loc_83092c
public loc_830930
public loc_830933
.text segment byte public use32 'CODE'
sub_8308c9:
push ebp
mov ebp, esp
sub esp, 07Ch
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
push 078h
mov dword ptr [ebp - 4], eax
lea eax, [ebp - 07Ch]
push eax
mov eax, dword ptr [ebp + 8]
and eax, 03FFh
push 1
or eax, 0400h
push eax
call dword ptr ds:[unk_c9af24]
test eax, eax
je short loc_83092c
lea edx, [ebp - 07Ch]
call near ptr _LcidFromHexString
cmp dword ptr [ebp + 8], eax
je short loc_830930
cmp dword ptr [ebp + 0Ch], 0
je short loc_830930
push esi
push dword ptr ds:[unk_c9af20]
call near ptr _strlen
mov edx, dword ptr ds:[unk_c9af20]
pop ecx
mov esi, eax
call near ptr _GetPrimaryLen
cmp eax, esi
pop esi
jne short loc_830930
loc_83092c:
xor eax, eax
jmp short loc_830933
loc_830930:
xor eax, eax
inc eax
loc_830933:
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 4]
call near ptr sub_82aad4
leave
ret
.text ends
end
