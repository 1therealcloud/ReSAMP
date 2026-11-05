.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10CGameLogic17IsCoopGameGoingOnEv:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZNK12CTaskManager21GetSimplestActiveTaskEv:near
extern sub_6d1e20:near
extern unk_8ccc80:byte
public _ZN7CCamera18UpdateTargetEntityEv
public loc_50c3ba
public loc_50c3d5
public loc_50c3ec
public loc_50c408
public loc_50c41c
public loc_50c426
public loc_50c42d
public loc_50c43c
public loc_50c497
public loc_50c4a3
public loc_50c4b9
public loc_50c4c5
public loc_50c518
public loc_50c51f
public loc_50c547
public loc_50c573
public loc_50c578
public loc_50c5c1
public loc_50c5ff
public loc_50c643
public loc_50c64b
public loc_50c672
public loc_50c694
public loc_50c6b5
public loc_50c6de
public loc_50c6f2
public loc_50c71a
public loc_50c72e
public loc_50c756
public loc_50c76a
public loc_50c7a2
public loc_50c7b6
.text segment byte public use32 'CODE'
_ZN7CCamera18UpdateTargetEntityEv:
push ecx
push ebx
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + 0958h]
lea esi, [edi + 0958h]
xor bl, bl
test eax, eax
mov byte ptr [esp + 0Fh], bl
mov byte ptr [edi + 027h], bl
je short loc_50c3ba
mov cl, byte ptr [eax + 036h]
and cl, 7
cmp cl, 2
jne short loc_50c3ba
fld dword ptr [eax + 04Ch]
fld dword ptr [eax + 048h]
fld dword ptr [eax + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_8ccc80]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_50c3ba
mov byte ptr [edi + 027h], 1
loc_50c3ba:
cmp dword ptr [edi + 0B0h], 2
jne short loc_50c41c
mov eax, dword ptr [edi + 0C34h]
cmp eax, 8
mov bl, 1
je short loc_50c3d5
cmp eax, 7
jne short loc_50c41c
loc_50c3d5:
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 0530h]
add esp, 4
cmp ecx, 03Fh
je short loc_50c3ec
xor bl, bl
loc_50c3ec:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
jne short loc_50c41c
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_50c408
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_50c408:
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
push esi
mov ecx, eax
mov dword ptr [esi], eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_50c41c:
cmp byte ptr [edi + 02Bh], 1
je short loc_50c426
test bl, bl
je short loc_50c42d
loc_50c426:
mov al, byte ptr [edi + 058h]
test al, al
je short loc_50c43c
loc_50c42d:
cmp dword ptr [esi], 0
je short loc_50c43c
cmp byte ptr [edi + 034h], 1
jne near ptr loc_50c7b6
loc_50c43c:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_50c4b9
call near ptr _ZN10CGameLogic17IsCoopGameGoingOnEv
test al, al
jne short loc_50c497
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 047Ch]
add esp, 4
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
test eax, eax
je short loc_50c497
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 047Ch]
add esp, 4
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 03FEh
je short loc_50c4b9
loc_50c497:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_50c4a3
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_50c4a3:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
mov dword ptr [esi], eax
push esi
mov ecx, eax
jmp near ptr loc_50c573
loc_50c4b9:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_50c4c5
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_50c4c5:
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
push esi
mov ecx, eax
mov dword ptr [esi], eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 0530h]
add esp, 4
cmp ecx, 03Bh
je short loc_50c518
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 0530h]
add esp, 4
cmp ecx, 039h
je short loc_50c518
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 0530h]
add esp, 4
cmp ecx, 035h
jne short loc_50c51f
loc_50c518:
mov byte ptr [esp + 0Fh], 1
jmp short loc_50c578
loc_50c51f:
movzx eax, byte ptr [edi + 059h]
mov edx, dword ptr [esi]
imul eax, eax, 0238h
mov ecx, dword ptr [eax + edi*1 + 0390h]
cmp edx, ecx
lea eax, [eax + edi*1 + 0390h]
je short loc_50c578
test ecx, ecx
je short loc_50c547
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_50c547:
movzx ecx, byte ptr [edi + 059h]
mov edx, dword ptr [esi]
imul ecx, ecx, 0238h
mov dword ptr [ecx + edi*1 + 0390h], edx
movzx eax, byte ptr [edi + 059h]
imul eax, eax, 0238h
mov ecx, dword ptr [eax + edi*1 + 0390h]
lea eax, [eax + edi*1 + 0390h]
push eax
loc_50c573:
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_50c578:
movzx ecx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul ecx, ecx, 0190h
mov eax, dword ptr [ecx + _ZN6CWorld7PlayersE]
test eax, eax
mov bl, 1
je short loc_50c5c1
mov ecx, dword ptr [eax + 058Ch]
test ecx, ecx
je short loc_50c5c1
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
push eax
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 058Ch]
add esp, 4
call near ptr sub_6d1e20
test al, al
je short loc_50c5c1
xor bl, bl
loc_50c5c1:
movzx edx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul edx, edx, 0190h
mov eax, dword ptr [edx + _ZN6CWorld7PlayersE]
cmp dword ptr [eax + 0530h], 03Bh
jne short loc_50c64b
test bl, bl
jne short loc_50c64b
mov al, byte ptr [esp + 0Fh]
test al, al
jne short loc_50c64b
mov eax, dword ptr [edi + 0B4h]
test eax, eax
je short loc_50c64b
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_50c5ff
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_50c5ff:
movzx ecx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul ecx, ecx, 0190h
mov edx, dword ptr [ecx + _ZN6CWorld7PlayersE]
mov eax, dword ptr [edx + 058Ch]
mov dword ptr [esi], eax
movzx ecx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul ecx, ecx, 0190h
mov edx, dword ptr [ecx + _ZN6CWorld7PlayersE]
mov eax, dword ptr [edx + 058Ch]
test eax, eax
jne short loc_50c643
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov dword ptr [esi], eax
loc_50c643:
mov ecx, dword ptr [esi]
push esi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_50c64b:
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
mov ecx, dword ptr [eax + _ZN6CWorld7PlayersE]
mov eax, dword ptr [ecx + 0530h]
cmp eax, 039h
je short loc_50c672
cmp eax, 035h
jne near ptr loc_50c6f2
loc_50c672:
test bl, bl
jne short loc_50c6f2
mov al, byte ptr [esp + 0Fh]
test al, al
jne short loc_50c6b5
mov eax, dword ptr [edi + 0B4h]
test eax, eax
je short loc_50c6b5
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_50c694
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_50c694:
movzx edx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul edx, edx, 0190h
mov eax, dword ptr [edx + _ZN6CWorld7PlayersE]
mov ecx, dword ptr [eax + 058Ch]
push esi
mov dword ptr [esi], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_50c6b5:
movzx ecx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul ecx, ecx, 0190h
mov edx, dword ptr [ecx + _ZN6CWorld7PlayersE]
mov eax, dword ptr [edx + 058Ch]
test eax, eax
jne short loc_50c6f2
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_50c6de
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_50c6de:
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
push esi
mov ecx, eax
mov dword ptr [esi], eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_50c6f2:
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
mov ecx, dword ptr [eax + _ZN6CWorld7PlayersE]
cmp dword ptr [ecx + 0530h], 03Dh
jne short loc_50c72e
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_50c71a
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_50c71a:
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
push esi
mov ecx, eax
mov dword ptr [esi], eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_50c72e:
movzx edx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul edx, edx, 0190h
mov eax, dword ptr [edx + _ZN6CWorld7PlayersE]
cmp dword ptr [eax + 0530h], 03Ah
jne short loc_50c76a
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_50c756
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_50c756:
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
push esi
mov ecx, eax
mov dword ptr [esi], eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_50c76a:
mov ecx, dword ptr [esi]
mov dl, byte ptr [ecx + 036h]
and dl, 7
cmp dl, 2
jne short loc_50c7b6
mov eax, dword ptr [edi + 0B4h]
test eax, eax
jne short loc_50c7b6
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 0530h]
add esp, 4
cmp ecx, 03Fh
jne short loc_50c7b6
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_50c7a2
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_50c7a2:
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
push esi
mov ecx, eax
mov dword ptr [esi], eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_50c7b6:
pop edi
pop esi
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h
.text ends
end
