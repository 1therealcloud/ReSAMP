.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11RwV3dLengthPK5RwV3d:near
extern unk_863e18:byte
public _sub_617F30
public loc_617f8a
public loc_617fae
.text segment byte public use32 'CODE'
_sub_617F30:
sub esp, 018h
push esi
mov esi, ecx
fld dword ptr [esi + 048h]
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax]
add ecx, 06Ch
mov edx, dword ptr [ecx]
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 4], edx
fsub dword ptr [esp + 4]
mov dword ptr [esp + 8], eax
mov dword ptr [esp + 0Ch], ecx
fstp dword ptr [esp + 010h]
fld dword ptr [esi + 04Ch]
lea edx, [esp + 010h]
fsub dword ptr [esp + 8]
push edx
fstp dword ptr [esp + 018h]
fld dword ptr [esi + 050h]
fsub dword ptr [esp + 010h]
fstp dword ptr [esp + 01Ch]
call near ptr _Z11RwV3dLengthPK5RwV3d
mov eax, dword ptr [esp + 028h]
add esp, 4
test eax, eax
je short loc_617f8a
fst dword ptr [eax]
loc_617f8a:
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 041h
jp short loc_617fae
fld dword ptr [esi + 018h]
fcomp dword ptr ds:[unk_863e18]
fnstsw ax
test ah, 041h
jne short loc_617fae
mov al, 1
pop esi
add esp, 018h
ret 8
loc_617fae:
xor al, al
pop esi
add esp, 018h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
