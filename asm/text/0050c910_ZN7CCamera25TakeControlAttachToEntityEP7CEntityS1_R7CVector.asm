.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern fZero:byte
extern sub_509760:near
public _ZN7CCamera25TakeControlAttachToEntityEP7CEntityS1_R7CVectorS3_fsi
public loc_50c92c
public loc_50c95c
public loc_50c973
public loc_50c998
public loc_50c9a8
public loc_50c9d6
public loc_50ca08
public loc_50ca37
public loc_50ca4f
public loc_50ca81
public loc_50ca9d
public loc_50cad3
.text segment byte public use32 'CODE'
_ZN7CCamera25TakeControlAttachToEntityEP7CEntityS1_R7CVectorS3_fsi:
mov eax, dword ptr [esp + 01Ch]
sub esp, 0Ch
cmp eax, 2
push esi
mov esi, ecx
jne short loc_50c92c
cmp dword ptr [esi + 0B0h], 1
je near ptr loc_50cad3
loc_50c92c:
mov dword ptr [esi + 0B0h], eax
mov eax, dword ptr [esp + 018h]
test eax, eax
jne short loc_50c973
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_50c95c
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
mov dword ptr [esp + 018h], eax
jmp short loc_50c973
loc_50c95c:
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
mov ecx, dword ptr [eax + _ZN6CWorld7PlayersE]
mov dword ptr [esp + 018h], ecx
loc_50c973:
push ebx
mov ebx, dword ptr [esp + 020h]
push ebp
mov ebp, dword ptr [esp + 01Ch]
test ebp, ebp
push edi
je short loc_50c9a8
mov ecx, dword ptr [esi + 0958h]
test ecx, ecx
lea edi, [esi + 0958h]
je short loc_50c998
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_50c998:
push edi
mov ecx, ebp
mov dword ptr [edi], ebp
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov byte ptr [esi + 02Ch], 0
jmp short loc_50ca08
loc_50c9a8:
mov edi, dword ptr [esp + 02Ch]
push ebx
push edi
mov byte ptr [esi + 02Ch], 1
call near ptr sub_509760
add esp, 8
test al, al
je short loc_50c9d6
mov eax, dword ptr [edi]
lea edx, [esi + 0944h]
mov dword ptr [edx], eax
mov ecx, dword ptr [edi + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [edi + 8]
mov dword ptr [edx + 8], eax
jmp short loc_50ca08
loc_50c9d6:
mov dword ptr [esp + 010h], 0
mov edx, dword ptr [esp + 010h]
lea ecx, [esi + 0944h]
mov dword ptr [ecx], edx
mov dword ptr [esp + 014h], 0
mov eax, dword ptr [esp + 014h]
mov dword ptr [esp + 018h], 0
mov edx, dword ptr [esp + 018h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
loc_50ca08:
fld dword ptr [ebx]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_50ca37
fld dword ptr [ebx + 4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_50ca37
fld dword ptr [ebx + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_50ca4f
loc_50ca37:
mov ecx, dword ptr [ebx]
lea eax, [esi + 0938h]
mov dword ptr [eax], ecx
mov edx, dword ptr [ebx + 4]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [ebx + 8]
mov dword ptr [eax + 8], ecx
jmp short loc_50ca81
loc_50ca4f:
mov dword ptr [esp + 010h], 0
mov eax, dword ptr [esp + 010h]
lea edx, [esi + 0938h]
mov dword ptr [edx], eax
mov dword ptr [esp + 014h], 0
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esp + 018h], 040000000h
mov eax, dword ptr [esp + 018h]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
loc_50ca81:
mov ecx, dword ptr [esp + 030h]
lea edi, [esi + 095Ch]
mov dword ptr [esi + 0950h], ecx
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_50ca9d
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_50ca9d:
mov ecx, dword ptr [esp + 024h]
push edi
mov dword ptr [edi], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov dx, word ptr [esp + 034h]
push -1
mov word ptr [esi + 0C38h], 02Fh
mov word ptr [esi + 0C3Ch], dx
mov byte ptr [esi + 02Bh], 0
mov byte ptr [esi + 032h], 1
call near ptr _Z13FindPlayerPedi
add esp, 4
pop edi
pop ebp
pop ebx
loc_50cad3:
pop esi
add esp, 0Ch
ret 01Ch
db 090h,090h,090h,090h,090h,090h
.text ends
end
