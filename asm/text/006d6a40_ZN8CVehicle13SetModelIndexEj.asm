.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN17CVehicleModelInfo12ms_compsUsedE:byte
extern _ZN17CVehicleModelInfo45GetMaximumNumberOfPassengersFromNumberOfDoorsEi:near
extern _ZN7CEntity13SetModelIndexEj:near
extern _ZN8CVehicle28CustomCarPlate_TextureCreateEP17CVehicleModelInfo:near
extern unk_b4e479:byte
public _ZN8CVehicle13SetModelIndexEj
public loc_6d6aa1
public loc_6d6aab
public loc_6d6ab3
public loc_6d6ad2
public loc_6d6ade
public loc_6d6aea
public loc_6d6af1
public loc_6d6af8
public loc_6d6b00
public loc_6d6b7c
public loc_6d6b8c
.text segment byte public use32 'CODE'
_ZN8CVehicle13SetModelIndexEj:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
mov esi, ecx
call near ptr _ZN7CEntity13SetModelIndexEj
mov eax, dword ptr [edi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
push eax
mov ecx, esi
call near ptr _ZN8CVehicle28CustomCarPlate_TextureCreateEP17CVehicleModelInfo
mov cl, byte ptr ds:[_ZN17CVehicleModelInfo12ms_compsUsedE]
mov byte ptr [esi + 0438h], cl
mov dl, byte ptr ds:[unk_b4e479]
push edi
mov byte ptr [esi + 0439h], dl
call near ptr _ZN17CVehicleModelInfo45GetMaximumNumberOfPassengersFromNumberOfDoorsEi
movsx ecx, word ptr [esi + 022h]
mov byte ptr [esi + 0488h], al
lea eax, [ecx - 01B9h]
add esp, 4
cmp eax, 07Bh
db 077h,018h ; ja 0x6d6aab
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x6d6b00]
dd offset loc_6d6b00
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6d6af8]
dd offset loc_6d6af8
loc_6d6aa1:
mov al, byte ptr [esi + 042Ch]
or al, 080h
jmp short loc_6d6ab3
loc_6d6aab:
mov al, byte ptr [esi + 042Ch]
and al, 07Fh
loc_6d6ab3:
mov byte ptr [esi + 042Ch], al
lea eax, [ecx - 01DCh]
cmp eax, 064h
db 077h,02Dh ; ja 0x6d6af1
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x6d6b8c]
dd offset loc_6d6b8c
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x6d6b7c]
dd offset loc_6d6b7c
loc_6d6ad2:
pop edi
mov byte ptr [esi + 0513h], 1
pop esi
ret 4
loc_6d6ade:
pop edi
mov byte ptr [esi + 0513h], 2
pop esi
ret 4
loc_6d6aea:
mov byte ptr [esi + 0513h], 3
loc_6d6af1:
pop edi
pop esi
ret 4
mov edi, edi
loc_6d6af8:
dd offset loc_6d6aa1
dd offset loc_6d6aab
loc_6d6b00:
db 00h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,00h,00h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,00h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,00h
loc_6d6b7c:
dd offset loc_6d6ad2
dd offset loc_6d6ade
dd offset loc_6d6aea
dd offset loc_6d6af1
loc_6d6b8c:
db 00h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,01h,03h,00h,03h,03h,03h,03h,03h,03h,02h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,02h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
