.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN4CPed19SetPedPositionInCarEv:near
extern fZero:byte
extern sub_648330:near
extern sub_6513a0:near
public CTask_86EF0C__m20
public loc_64c10f
public loc_64c121
public loc_64c140
public loc_64c17c
public loc_64c184
.text segment byte public use32 'CODE'
CTask_86EF0C__m20:
sub esp, 8
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
je near ptr loc_64c184
mov al, byte ptr [esi + 8]
test al, al
jne short loc_64c121
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_64c10f
fld dword ptr [eax + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_64c121
loc_64c10f:
mov ecx, dword ptr [esp + 010h]
call near ptr _ZN4CPed19SetPedPositionInCarEv
mov al, 1
pop esi
add esp, 8
ret 4
loc_64c121:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_64c140
push eax
mov eax, dword ptr [esp + 014h]
push ecx
mov ecx, dword ptr [esi + 01Ch]
push eax
call near ptr sub_6513a0
mov al, 1
pop esi
add esp, 8
ret 4
loc_64c140:
push edi
lea ecx, [esp + 8]
push ecx
lea edx, [esp + 010h]
push edx
mov ecx, esi
call near ptr sub_648330
mov eax, dword ptr [esp + 8]
mov edi, dword ptr [esp + 014h]
mov ecx, dword ptr [edi + 018h]
push eax
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
mov dword ptr [esi + 0Ch], eax
je short loc_64c17c
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [esi + 01Ch]
push eax
push edx
push edi
call near ptr sub_6513a0
loc_64c17c:
mov dword ptr [esi + 0Ch], 0
pop edi
loc_64c184:
mov al, 1
pop esi
add esp, 8
ret 4
db 090h,090h,090h
.text ends
end
