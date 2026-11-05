.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CTxdStore9RemoveRefEi:near
public _ZN8CVehicle21SetRemapTexDictionaryEi
public loc_6d0bf2
public loc_6d0bf9
.text segment byte public use32 'CODE'
_ZN8CVehicle21SetRemapTexDictionaryEi:
push esi
mov esi, ecx
movsx eax, word ptr [esi + 0598h]
push edi
mov edi, dword ptr [esp + 0Ch]
cmp edi, eax
je short loc_6d0bf9
cmp edi, -1
jne short loc_6d0bf2
push eax
mov dword ptr [esi + 059Ch], 0
call near ptr _ZN9CTxdStore9RemoveRefEi
add esp, 4
mov word ptr [esi + 0598h], di
loc_6d0bf2:
mov word ptr [esi + 059Ah], di
loc_6d0bf9:
pop edi
pop esi
ret 4
db 090h,090h
.text ends
end
