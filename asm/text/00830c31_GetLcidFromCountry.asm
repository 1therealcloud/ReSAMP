.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern LocaleEnumProc:near
extern __imp__EnumSystemLocalesA@8:byte
extern _strlen:near
extern unk_c9af04:byte
extern unk_c9af14:byte
extern unk_c9af18:byte
public _GetLcidFromCountry
public loc_830c67
.text segment byte public use32 'CODE'
_GetLcidFromCountry:
push dword ptr ds:[unk_c9af18]
call near ptr _strlen
sub eax, 3
neg eax
pop ecx
sbb eax, eax
push 1
inc eax
push offset LocaleEnumProc
mov dword ptr ds:[unk_c9af14], eax
call dword ptr ds:[__imp__EnumSystemLocalesA@8]
test byte ptr ds:[unk_c9af04], 4
jne short loc_830c67
and dword ptr ds:[unk_c9af04], 0
loc_830c67:
ret
.text ends
end
