.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CCollision19ProcessVerticalLineERK8CColLineRK7CMatrixR9CColModelR9CColPointRfbbP15CStoredCollPoly:near
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN6CWorld13pIgnoreEntityE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN7CEntity11GetColModelEv:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern unk_9655d0:byte
extern unk_b7cd60:byte
public _ZN6CWorld29ProcessVerticalLineSectorListER8CPtrListRK8CColLineR9CColPointRfRP7CEntitybP15CStoredCollPoly
public loc_5632d1
public loc_56330f
public loc_563357
public loc_563366
public loc_56337e
.text segment byte public use32 'CODE'
_ZN6CWorld29ProcessVerticalLineSectorListER8CPtrListRK8CColLineR9CColPointRfRP7CEntitybP15CStoredCollPoly:
push ecx
mov edx, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [ecx]
push ebp
mov ebp, dword ptr [edx]
test ebp, ebp
mov dword ptr [esp + 4], eax
je near ptr loc_563366
push ebx
mov ebx, dword ptr [esp + 028h]
push esi
push edi
loc_5632d1:
mov esi, dword ptr [ebp]
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [esi + 02Ch], ax
mov ebp, dword ptr [ebp + 4]
je short loc_563357
test byte ptr [esi + 01Ch], 1
je short loc_563357
cmp esi, dword ptr ds:[_ZN6CWorld13pIgnoreEntityE]
je short loc_563357
mov word ptr [esi + 02Ch], ax
mov eax, dword ptr [esi + 014h]
test eax, eax
jne short loc_56330f
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_56330f:
mov ecx, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 020h]
mov edi, dword ptr [esi + 014h]
push ebx
push 0
push ecx
lea edx, [esp + 01Ch]
push edx
push eax
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
mov ecx, dword ptr [esp + 030h]
push eax
push edi
push ecx
call near ptr _ZN10CCollision19ProcessVerticalLineERK8CColLineRK7CMatrixR9CColModelR9CColPointRfbbP15CStoredCollPoly
add esp, 020h
test al, al
je short loc_563357
mov edx, dword ptr [esp + 028h]
mov dword ptr [edx], esi
mov ecx, dword ptr ds:[unk_b7cd60]
mov eax, dword ptr ds:[unk_9655d0]
add ecx, eax
mov dword ptr ds:[unk_b7cd60], ecx
loc_563357:
test ebp, ebp
jne near ptr loc_5632d1
mov ecx, dword ptr [esp + 024h]
pop edi
pop esi
pop ebx
loc_563366:
fld dword ptr [esp + 4]
pop ebp
fcomp dword ptr [ecx]
fnstsw ax
test ah, 5
jp short loc_56337e
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
mov dword ptr [ecx], edx
mov al, 1
pop ecx
ret
loc_56337e:
xor al, al
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
