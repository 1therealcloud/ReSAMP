.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _GetPrimaryLen:near
extern __imp__EnumSystemLocalesA@8:byte
extern _strlen:near
extern sub_830b60:near
extern unk_c9af04:byte
extern unk_c9af10:byte
extern unk_c9af1c:byte
extern unk_c9af20:byte
public _GetLcidFromLanguage
public loc_830d15
public loc_830d25
public loc_830d42
.text segment byte public use32 'CODE'
_GetLcidFromLanguage:
push dword ptr ds:[unk_c9af20]
call near ptr _strlen
sub eax, 3
neg eax
sbb eax, eax
inc eax
pop ecx
mov dword ptr ds:[unk_c9af10], eax
je short loc_830d15
mov dword ptr ds:[unk_c9af1c], 2
jmp short loc_830d25
loc_830d15:
mov edx, dword ptr ds:[unk_c9af20]
call near ptr _GetPrimaryLen
mov dword ptr ds:[unk_c9af1c], eax
loc_830d25:
push 1
push offset sub_830b60
call dword ptr ds:[__imp__EnumSystemLocalesA@8]
test byte ptr ds:[unk_c9af04], 4
jne short loc_830d42
and dword ptr ds:[unk_c9af04], 0
loc_830d42:
ret
.text ends
end
