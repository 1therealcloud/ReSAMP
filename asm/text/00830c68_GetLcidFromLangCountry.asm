.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _GetPrimaryLen:near
extern __imp__EnumSystemLocalesA@8:byte
extern _strlen:near
extern sub_830940:near
extern unk_c9af04:byte
extern unk_c9af08:byte
extern unk_c9af10:byte
extern unk_c9af14:byte
extern unk_c9af18:byte
extern unk_c9af1c:byte
extern unk_c9af20:byte
public _GetLcidFromLangCountry
public loc_830cb6
public loc_830cc6
public loc_830ce6
public loc_830ced
.text segment byte public use32 'CODE'
_GetLcidFromLangCountry:
push dword ptr ds:[unk_c9af20]
call near ptr _strlen
push dword ptr ds:[unk_c9af18]
sub eax, 3
neg eax
sbb eax, eax
inc eax
mov dword ptr ds:[unk_c9af10], eax
call near ptr _strlen
sub eax, 3
neg eax
sbb eax, eax
and dword ptr ds:[unk_c9af08], 0
inc eax
cmp dword ptr ds:[unk_c9af10], 0
pop ecx
pop ecx
mov dword ptr ds:[unk_c9af14], eax
je short loc_830cb6
mov dword ptr ds:[unk_c9af1c], 2
jmp short loc_830cc6
loc_830cb6:
mov edx, dword ptr ds:[unk_c9af20]
call near ptr _GetPrimaryLen
mov dword ptr ds:[unk_c9af1c], eax
loc_830cc6:
push 1
push offset sub_830940
call dword ptr ds:[__imp__EnumSystemLocalesA@8]
mov eax, dword ptr ds:[unk_c9af04]
test ah, 1
je short loc_830ce6
test ah, 2
je short loc_830ce6
test al, 7
jne short loc_830ced
loc_830ce6:
and dword ptr ds:[unk_c9af04], 0
loc_830ced:
ret
.text ends
end
