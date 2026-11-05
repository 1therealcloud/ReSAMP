.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwTexDictionaryFindNamedTexture:near
extern _Z25RwTexDictionaryGetCurrentv:near
extern _pl253F2F5_TK:byte
public _ZN9CTxdStore14TxdStoreFindCBEPKc
public loc_731731
public loc_73174b
public loc_73174d
.text segment byte public use32 'CODE'
_ZN9CTxdStore14TxdStoreFindCBEPKc:
push esi
push edi
call near ptr _Z25RwTexDictionaryGetCurrentv
mov esi, eax
test esi, esi
je short loc_73174b
mov edi, dword ptr [esp + 0Ch]
loc_731731:
push edi
push esi
call near ptr _RwTexDictionaryFindNamedTexture
add esp, 8
test eax, eax
jne short loc_73174d
mov eax, dword ptr ds:[_pl253F2F5_TK]
mov esi, dword ptr [eax + esi*1]
test esi, esi
jne short loc_731731
loc_73174b:
xor eax, eax
loc_73174d:
pop edi
pop esi
ret
.text ends
end
