.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _GetLcidFromCountry:near
extern _GetLcidFromDefault:near
extern _GetLcidFromLangCountry:near
extern _GetLcidFromLanguage:near
extern _TranslateName:near
extern __imp__GetLocaleInfoA@16:byte
extern __imp__IsValidCodePage@4:byte
extern __imp__IsValidLocale@8:byte
extern __itoa:near
extern _crtGetLocaleInfoA@16:near
extern _strcpy_0:near
extern aNorwegianNynor:byte
extern sub_830660:near
extern unk_88ce38:byte
extern unk_88cfe8:byte
extern unk_c9ac08:byte
extern unk_c9af04:byte
extern unk_c9af08:byte
extern unk_c9af0c:byte
extern unk_c9af18:byte
extern unk_c9af20:byte
extern unk_c9af24:byte
public ___get_qualified_locale
public loc_830d64
public loc_830d6e
public loc_830db1
public loc_830dce
public loc_830dd3
public loc_830e07
public loc_830e0e
public loc_830e1d
public loc_830e22
public loc_830e31
public loc_830e8f
public loc_830ead
public loc_830ec0
public loc_830eed
public loc_830ef2
public loc_830ef4
public loc_830ef5
.text segment byte public use32 'CODE'
___get_qualified_locale:
push ebx
xor ebx, ebx
cmp dword ptr ds:[unk_c9af24], ebx
push esi
jne short loc_830d6e
cmp dword ptr ds:[unk_c9ac08], 2
jne short loc_830d64
mov eax, dword ptr ds:[__imp__GetLocaleInfoA@16]
mov dword ptr ds:[unk_c9af24], eax
jmp short loc_830d6e
loc_830d64:
mov dword ptr ds:[unk_c9af24], offset _crtGetLocaleInfoA@16
loc_830d6e:
mov esi, dword ptr [esp + 0Ch]
cmp esi, ebx
je near ptr loc_830e1d
lea eax, [esi + 040h]
cmp eax, ebx
mov ecx, esi
mov dword ptr ds:[unk_c9af20], ecx
mov dword ptr ds:[unk_c9af18], eax
je short loc_830db1
cmp byte ptr [eax], bl
je short loc_830db1
push offset unk_c9af18
push 016h
push offset unk_88ce38
call near ptr _TranslateName
mov ecx, dword ptr ds:[unk_c9af20]
mov eax, dword ptr ds:[unk_c9af18]
add esp, 0Ch
loc_830db1:
cmp ecx, ebx
mov dword ptr ds:[unk_c9af04], ebx
je short loc_830e0e
cmp byte ptr [ecx], bl
je short loc_830e0e
cmp eax, ebx
je short loc_830dce
cmp byte ptr [eax], bl
je short loc_830dce
call near ptr _GetLcidFromLangCountry
jmp short loc_830dd3
loc_830dce:
call near ptr _GetLcidFromLanguage
loc_830dd3:
cmp dword ptr ds:[unk_c9af04], ebx
jne short loc_830e31
push offset unk_c9af20
push 040h
push offset unk_88cfe8
call near ptr _TranslateName
add esp, 0Ch
test eax, eax
je short loc_830e22
mov eax, dword ptr ds:[unk_c9af18]
cmp eax, ebx
je short loc_830e07
cmp byte ptr [eax], bl
je short loc_830e07
call near ptr _GetLcidFromLangCountry
jmp short loc_830e22
loc_830e07:
call near ptr _GetLcidFromLanguage
jmp short loc_830e22
loc_830e0e:
cmp eax, ebx
je short loc_830e1d
cmp byte ptr [eax], bl
je short loc_830e1d
call near ptr _GetLcidFromCountry
jmp short loc_830e22
loc_830e1d:
call near ptr _GetLcidFromDefault
loc_830e22:
cmp dword ptr ds:[unk_c9af04], ebx
jne short loc_830e31
xor eax, eax
jmp near ptr loc_830ef5
loc_830e31:
push edi
lea ecx, [esi + 080h]
call near ptr sub_830660
mov edi, eax
cmp edi, ebx
je near ptr loc_830ef2
movzx eax, di
push eax
call dword ptr ds:[__imp__IsValidCodePage@4]
test eax, eax
je near ptr loc_830ef2
push 1
push dword ptr ds:[unk_c9af08]
call dword ptr ds:[__imp__IsValidLocale@8]
test eax, eax
je near ptr loc_830ef2
mov eax, dword ptr [esp + 014h]
cmp eax, ebx
mov ecx, dword ptr ds:[unk_c9af08]
je short loc_830e8f
mov dx, word ptr ds:[unk_c9af0c]
mov word ptr [eax], cx
mov word ptr [eax + 2], dx
mov word ptr [eax + 4], di
loc_830e8f:
mov esi, dword ptr [esp + 018h]
cmp esi, ebx
je short loc_830eed
cmp word ptr [eax], 0814h
jne short loc_830ead
push offset aNorwegianNynor
push esi
call near ptr _strcpy_0
pop ecx
pop ecx
jmp short loc_830ec0
loc_830ead:
push 040h
push esi
push 01001h
push ecx
call dword ptr ds:[unk_c9af24]
test eax, eax
je short loc_830ef2
loc_830ec0:
push 040h
lea eax, [esi + 040h]
push eax
push 01002h
push dword ptr ds:[unk_c9af0c]
call dword ptr ds:[unk_c9af24]
test eax, eax
je short loc_830ef2
push 0Ah
add esi, 080h
push esi
push edi
call near ptr __itoa
add esp, 0Ch
loc_830eed:
xor eax, eax
inc eax
jmp short loc_830ef4
loc_830ef2:
xor eax, eax
loc_830ef4:
pop edi
loc_830ef5:
pop esi
pop ebx
ret
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
