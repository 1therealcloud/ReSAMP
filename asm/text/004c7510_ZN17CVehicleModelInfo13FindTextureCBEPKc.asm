.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwTexDictionaryFindNamedTexture:near
extern _Z25RwTexDictionaryGetCurrentv:near
extern aRemap:byte
extern strncmp:near
extern vehicleTxd:byte
public _ZN17CVehicleModelInfo13FindTextureCBEPKc
public loc_4c7560
public loc_4c7588
public loc_4c758c
public loc_4c758e
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo13FindTextureCBEPKc:
mov eax, dword ptr ds:[vehicleTxd]
sub esp, 020h
push esi
mov esi, dword ptr [esp + 028h]
push edi
push esi
push eax
call near ptr _RwTexDictionaryFindNamedTexture
add esp, 8
test eax, eax
jne short loc_4c758e
push esi
call near ptr _Z25RwTexDictionaryGetCurrentv
push eax
call near ptr _RwTexDictionaryFindNamedTexture
push 5
push offset aRemap
push esi
mov edi, eax
call near ptr strncmp
add esp, 014h
test eax, eax
jne short loc_4c758c
test edi, edi
jne short loc_4c7588
lea edx, [esp + 8]
mov eax, esi
sub edx, esi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4c7560:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_4c7560
lea ecx, [esp + 8]
push ecx
mov byte ptr [esp + 0Ch], 023h
call near ptr _Z25RwTexDictionaryGetCurrentv
push eax
call near ptr _RwTexDictionaryFindNamedTexture
add esp, 8
pop edi
pop esi
add esp, 020h
ret
loc_4c7588:
mov byte ptr [edi + 010h], 023h
loc_4c758c:
mov eax, edi
loc_4c758e:
pop edi
pop esi
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
