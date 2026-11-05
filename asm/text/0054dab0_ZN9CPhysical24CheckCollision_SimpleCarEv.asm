.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN9CPhysical36ProcessCollisionSectorList_SimpleCarEP13CRepeatSector:near
public _ZN9CPhysical24CheckCollision_SimpleCarEv
public loc_54dacc
public loc_54dada
public loc_54dae4
public loc_54dafa
public loc_54daff
.text segment byte public use32 'CODE'
_ZN9CPhysical24CheckCollision_SimpleCarEv:
push esi
push edi
mov edi, ecx
and dword ptr [edi + 01Ch], 0FFFFFFFDh
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
jae short loc_54dacc
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_54dada
loc_54dacc:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_54dada:
mov esi, dword ptr [edi + 0B0h]
test esi, esi
je short loc_54dafa
loc_54dae4:
mov eax, dword ptr [esi + 8]
push eax
mov ecx, edi
call near ptr _ZN9CPhysical36ProcessCollisionSectorList_SimpleCarEP13CRepeatSector
test al, al
jne short loc_54daff
mov esi, dword ptr [esi + 010h]
test esi, esi
jne short loc_54dae4
loc_54dafa:
pop edi
xor al, al
pop esi
ret
loc_54daff:
pop edi
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
