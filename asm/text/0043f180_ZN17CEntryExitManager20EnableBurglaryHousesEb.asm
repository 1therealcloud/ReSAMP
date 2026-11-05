.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CEntryExitManager17mp_poolEntryExitsE:byte
extern _ZN17CEntryExitManager25ms_bBurglaryHousesEnabledE:byte
public _ZN17CEntryExitManager20EnableBurglaryHousesEb
public loc_43f1a0
public loc_43f1a5
public loc_43f1d0
public loc_43f1d5
public loc_43f1d9
public loc_43f1df
.text segment byte public use32 'CODE'
_ZN17CEntryExitManager20EnableBurglaryHousesEb:
mov dl, byte ptr [esp + 4]
mov eax, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
push esi
mov byte ptr ds:[_ZN17CEntryExitManager25ms_bBurglaryHousesEnabledE], dl
mov esi, dword ptr [eax + 8]
test esi, esi
je short loc_43f1df
push ebx
push edi
mov edi, esi
imul edi, edi, 03Ch
jmp short loc_43f1a5
loc_43f1a0:
mov eax, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
loc_43f1a5:
mov ecx, dword ptr [eax + 4]
mov bl, byte ptr [ecx + esi*1 - 1]
dec esi
sub edi, 03Ch
test bl, bl
js short loc_43f1d9
mov ecx, dword ptr [eax]
add ecx, edi
je short loc_43f1d9
xor eax, eax
mov ax, word ptr [ecx + 030h]
test ah, 010h
je short loc_43f1d9
test dl, dl
je short loc_43f1d0
or eax, 04000h
jmp short loc_43f1d5
loc_43f1d0:
and eax, 0BFFFh
loc_43f1d5:
mov word ptr [ecx + 030h], ax
loc_43f1d9:
test esi, esi
jne short loc_43f1a0
pop edi
pop ebx
loc_43f1df:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
