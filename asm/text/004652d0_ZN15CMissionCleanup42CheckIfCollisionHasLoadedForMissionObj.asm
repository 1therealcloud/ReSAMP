.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CAutomobile19PlaceOnRoadProperlyEv:near
extern _ZN5CBike19PlaceOnRoadProperlyEv:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN9CColStore18HasCollisionLoadedERK7CVectori:near
extern _ZN9CIplStore14HaveIplsLoadedERK7CVectori:near
extern _ZN9CPhysical15AddToMovingListEv:near
extern dummy_4633E0:near
public _ZN15CMissionCleanup42CheckIfCollisionHasLoadedForMissionObjectsEv
public loc_4652ec
public loc_46532e
public loc_465350
public loc_465353
public loc_46538b
public loc_4653ac
public loc_4653af
public loc_4653d3
public loc_465412
public loc_465415
public loc_465435
public loc_465438
public loc_465463
public loc_465478
public loc_46547f
public loc_465497
.text segment byte public use32 'CODE'
_ZN15CMissionCleanup42CheckIfCollisionHasLoadedForMissionObjectsEv:
push ecx
push ebx
push ebp
push esi
push edi
lea edi, [ecx + 4]
mov dword ptr [esp + 010h], 04Bh
mov ebp, 040000h
mov ebx, 0FFFBFFFFh
lea ebx, [ebx]
loc_4652ec:
mov al, byte ptr [edi - 4]
test al, al
je near ptr loc_46547f
movzx eax, al
dec eax
je near ptr loc_4653d3
dec eax
je near ptr loc_46538b
dec eax
jne near ptr loc_46547f
mov eax, dword ptr [edi]
mov ecx, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
mov edx, dword ptr [ecx + 4]
mov esi, eax
sar esi, 8
cmp byte ptr [edx + esi*1], al
jne near ptr loc_46547f
imul esi, esi, 019Ch
loc_46532e:
add esi, dword ptr [ecx]
test esi, esi
je near ptr loc_46547f
test dword ptr [esi + 01Ch], ebp
je near ptr loc_46547f
mov eax, dword ptr [esi + 014h]
test eax, eax
mov cl, byte ptr [esi + 02Fh]
je short loc_4653ac
add eax, 030h
jmp short loc_4653af
loc_465350:
lea eax, [esi + 4]
loc_465353:
movzx edx, cl
push edx
push eax
call near ptr _ZN9CIplStore14HaveIplsLoadedERK7CVectori
add esp, 8
test al, al
je near ptr loc_46547f
mov edx, dword ptr [esi + 01Ch]
and edx, ebx
mov ecx, esi
mov dword ptr [esi + 01Ch], edx
call near ptr dummy_4633E0
test al, al
jne near ptr loc_46547f
mov ecx, esi
call near ptr _ZN9CPhysical15AddToMovingListEv
jmp near ptr loc_46547f
loc_46538b:
mov eax, dword ptr [edi]
mov ecx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov edx, dword ptr [ecx + 4]
mov esi, eax
sar esi, 8
cmp byte ptr [edx + esi*1], al
jne near ptr loc_46547f
imul esi, esi, 07C4h
jmp short loc_46532e
loc_4653ac:
lea eax, [esi + 4]
loc_4653af:
movzx ecx, cl
push ecx
push eax
call near ptr _ZN9CColStore18HasCollisionLoadedERK7CVectori
add esp, 8
test al, al
je near ptr loc_46547f
mov eax, dword ptr [esi + 014h]
test eax, eax
mov cl, byte ptr [esi + 02Fh]
je short loc_465350
add eax, 030h
jmp short loc_465353
loc_4653d3:
mov eax, dword ptr [edi]
mov ecx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov edx, dword ptr [ecx + 4]
mov esi, eax
sar esi, 8
cmp byte ptr [edx + esi*1], al
jne near ptr loc_46547f
mov edx, dword ptr [ecx]
imul esi, esi, 0A18h
add esi, edx
test esi, esi
je near ptr loc_46547f
test dword ptr [esi + 01Ch], ebp
je short loc_46547f
mov eax, dword ptr [esi + 014h]
test eax, eax
mov cl, byte ptr [esi + 02Fh]
je short loc_465412
add eax, 030h
jmp short loc_465415
loc_465412:
lea eax, [esi + 4]
loc_465415:
movzx ecx, cl
push ecx
push eax
call near ptr _ZN9CColStore18HasCollisionLoadedERK7CVectori
add esp, 8
test al, al
je short loc_46547f
mov eax, dword ptr [esi + 014h]
test eax, eax
mov cl, byte ptr [esi + 02Fh]
je short loc_465435
add eax, 030h
jmp short loc_465438
loc_465435:
lea eax, [esi + 4]
loc_465438:
movzx edx, cl
push edx
push eax
call near ptr _ZN9CIplStore14HaveIplsLoadedERK7CVectori
add esp, 8
test al, al
je short loc_46547f
mov edx, dword ptr [esi + 01Ch]
and edx, ebx
mov ecx, esi
mov dword ptr [esi + 01Ch], edx
call near ptr dummy_4633E0
test al, al
jne short loc_465463
mov ecx, esi
call near ptr _ZN9CPhysical15AddToMovingListEv
loc_465463:
mov eax, dword ptr [esi + 0590h]
sub eax, 0
je short loc_465478
sub eax, 9
je short loc_465497
sub eax, 2
jne short loc_46547f
loc_465478:
mov ecx, esi
call near ptr _ZN11CAutomobile19PlaceOnRoadProperlyEv
loc_46547f:
mov eax, dword ptr [esp + 010h]
add edi, 8
dec eax
mov dword ptr [esp + 010h], eax
jne near ptr loc_4652ec
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_465497:
mov ecx, esi
call near ptr _ZN5CBike19PlaceOnRoadProperlyEv
jmp short loc_46547f
db 0B5h,0B7h,0F9h,0FFh,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
