.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _LcidFromHexString:near
extern strcasecmp:near
extern strncasecmp:near
extern sub_82aad4:near
extern sub_8308c9:near
extern unk_8e31bc:byte
extern unk_c9af04:byte
extern unk_c9af08:byte
extern unk_c9af0c:byte
extern unk_c9af10:byte
extern unk_c9af1c:byte
extern unk_c9af20:byte
extern unk_c9af24:byte
public sub_830b60
public loc_830baa
public loc_830bcb
public loc_830bf5
public loc_830c01
public loc_830c14
public loc_830c21
.text segment byte public use32 'CODE'
sub_830b60:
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
mov eax, dword ptr ds:[unk_c9af10]
neg eax
sbb eax, eax
and eax, 0FFFFF002h
add eax, 01001h
push eax
push esi
call dword ptr ds:[unk_c9af24]
test eax, eax
jne short loc_830baa
and dword ptr ds:[unk_c9af04], eax
inc eax
jmp short loc_830c21
loc_830baa:
lea eax, [ebp - 07Ch]
push eax
push dword ptr ds:[unk_c9af20]
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_830bcb
cmp dword ptr ds:[unk_c9af10], eax
jne short loc_830c01
push 1
jmp short loc_830bf5
loc_830bcb:
cmp dword ptr ds:[unk_c9af10], 0
jne short loc_830c14
mov eax, dword ptr ds:[unk_c9af1c]
test eax, eax
je short loc_830c14
push eax
lea eax, [ebp - 07Ch]
push eax
push dword ptr ds:[unk_c9af20]
call near ptr strncasecmp
add esp, 0Ch
test eax, eax
jne short loc_830c14
push eax
loc_830bf5:
push esi
call near ptr sub_8308c9
test eax, eax
pop ecx
pop ecx
je short loc_830c14
loc_830c01:
or dword ptr ds:[unk_c9af04], 4
mov dword ptr ds:[unk_c9af0c], esi
mov dword ptr ds:[unk_c9af08], esi
loc_830c14:
mov eax, dword ptr ds:[unk_c9af04]
shr eax, 2
not eax
and eax, 1
loc_830c21:
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 4]
pop esi
call near ptr sub_82aad4
leave
ret 4
.text ends
end
