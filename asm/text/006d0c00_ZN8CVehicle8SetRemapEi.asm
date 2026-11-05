.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN9CTxdStore9RemoveRefEi:near
public _ZN8CVehicle8SetRemapEi
public loc_6d0c45
public loc_6d0c86
public loc_6d0c8d
public loc_6d0c8e
.text segment byte public use32 'CODE'
_ZN8CVehicle8SetRemapEi:
mov eax, dword ptr [esp + 4]
cmp eax, -1
push esi
mov esi, ecx
jne short loc_6d0c45
mov ax, word ptr [esi + 0598h]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je short loc_6d0c8e
movsx eax, ax
push eax
mov dword ptr [esi + 059Ch], 0
call near ptr _ZN9CTxdStore9RemoveRefEi
add esp, 4
mov word ptr [esi + 0598h], 0FFFFh
mov word ptr [esi + 059Ah], 0FFFFh
pop esi
ret 4
loc_6d0c45:
movsx ecx, word ptr [esi + 022h]
movsx edx, ax
mov eax, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
push edi
movsx edi, word ptr [eax + edx*2 + 02FAh]
movsx eax, word ptr [esi + 0598h]
cmp edi, eax
je short loc_6d0c8d
cmp edi, -1
jne short loc_6d0c86
push eax
mov dword ptr [esi + 059Ch], 0
call near ptr _ZN9CTxdStore9RemoveRefEi
add esp, 4
mov word ptr [esi + 0598h], di
loc_6d0c86:
mov word ptr [esi + 059Ah], di
loc_6d0c8d:
pop edi
loc_6d0c8e:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
