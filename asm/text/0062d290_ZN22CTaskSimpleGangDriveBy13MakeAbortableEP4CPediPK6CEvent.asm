.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlayerPed29GetPlayerInfoForThisPlayerPedEv:near
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_:near
extern _ZN22CTaskSimpleGangDriveBy10ManageAnimEP4CPed:near
extern _ZNK4CPed8IsPlayerEv:near
extern fZero:byte
public _ZN22CTaskSimpleGangDriveBy13MakeAbortableEP4CPediPK6CEvent
public loc_62d2b3
public loc_62d2d6
public loc_62d2df
public loc_62d30a
public loc_62d316
public loc_62d324
public loc_62d33c
public loc_62d378
public loc_62d37f
public loc_62d395
.text segment byte public use32 'CODE'
_ZN22CTaskSimpleGangDriveBy13MakeAbortableEP4CPediPK6CEvent:
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
mov ebx, 1
cmp ebp, ebx
push esi
mov esi, ecx
je short loc_62d2b3
cmp ebp, 2
je short loc_62d2b3
mov byte ptr [esi + 0Fh], 6
pop esi
pop ebp
xor al, al
pop ebx
ret 0Ch
loc_62d2b3:
push edi
mov edi, dword ptr [esp + 01Ch]
test edi, edi
je short loc_62d2df
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 4]
cmp eax, 9
jne short loc_62d2df
mov al, byte ptr [edi + 040h]
test al, al
je short loc_62d2d6
mov al, byte ptr [edi + 0Ch]
test al, al
jne short loc_62d2df
loc_62d2d6:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret 0Ch
loc_62d2df:
mov edi, dword ptr [esp + 014h]
push edi
mov ecx, esi
mov byte ptr [esi + 0Fh], 7
call near ptr _ZN22CTaskSimpleGangDriveBy10ManageAnimEP4CPed
test al, al
je short loc_62d316
cmp ebp, 2
mov cl, byte ptr [esi + 0Fh]
mov byte ptr [esi + 010h], cl
jne short loc_62d30a
mov edx, dword ptr [esi + 02Ch]
mov dword ptr [edx + 01Ch], 0C47A0000h
jmp short loc_62d316
loc_62d30a:
mov eax, dword ptr [esi + 02Ch]
test byte ptr [eax + 02Eh], bl
jne short loc_62d316
or word ptr [eax + 02Eh], bx
loc_62d316:
mov eax, dword ptr [edi + 0480h]
test eax, eax
je short loc_62d324
or dword ptr [eax + 034h], 8
loc_62d324:
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_62d33c
mov ecx, edi
call near ptr _ZN10CPlayerPed29GetPlayerInfoForThisPlayerPedEv
mov byte ptr [eax + 0153h], bl
loc_62d33c:
mov ecx, dword ptr [esi + 02Ch]
test ecx, ecx
je short loc_62d395
test byte ptr [ecx + 02Eh], bl
jne short loc_62d37f
fld dword ptr [ecx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_62d378
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_62d37f
fld dword ptr [ecx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_62d37f
loc_62d378:
mov dword ptr [ecx + 01Ch], 0C1000000h
loc_62d37f:
mov ecx, dword ptr [esi + 02Ch]
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
mov dword ptr [esi + 02Ch], 0
loc_62d395:
pop edi
mov byte ptr [esi + 8], bl
pop esi
pop ebp
mov al, bl
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
