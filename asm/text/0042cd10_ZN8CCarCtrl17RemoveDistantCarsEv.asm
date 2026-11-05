.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z23FindPlayerCentreOfWorldi:near
extern _ZN11CRoadBlocks27GenerateRoadBlockPedsForCarEP8CVehiclei8ePedType:near
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN8CCarCtrl21PossiblyRemoveVehicleEP8CVehicle:near
extern _ZNK8CVehicle23IsLawEnforcementVehicleEv:near
extern unk_858ff4:byte
public _ZN8CCarCtrl17RemoveDistantCarsEv
public loc_42cd34
public loc_42cd9f
public loc_42cdac
public loc_42cdf2
public loc_42cdf7
public loc_42cdfc
public loc_42ce06
public loc_42ce1d
public loc_42ce21
public loc_42ce2b
.text segment byte public use32 'CODE'
_ZN8CCarCtrl17RemoveDistantCarsEv:
sub esp, 010h
push ebp
push edi
mov edi, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov ebp, dword ptr [edi + 8]
test ebp, ebp
mov dword ptr [esp + 8], edi
je near ptr loc_42ce2b
push ebx
mov ebx, ebp
push esi
imul ebx, ebx, 0A18h
loc_42cd34:
mov eax, dword ptr [edi + 4]
mov cl, byte ptr [eax + ebp*1 - 1]
dec ebp
sub ebx, 0A18h
test cl, cl
js near ptr loc_42ce21
mov esi, dword ptr [edi]
add esi, ebx
je near ptr loc_42ce21
push esi
call near ptr _ZN8CCarCtrl21PossiblyRemoveVehicleEP8CVehicle
mov al, byte ptr [esi + 042Ah]
add esp, 4
test al, 010h
je near ptr loc_42ce21
movzx ecx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
push ecx
call near ptr _Z23FindPlayerCentreOfWorldi
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 018h], edx
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [esi + 014h]
add esp, 4
test eax, eax
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 01Ch], edx
lea edi, [eax + 030h]
jne short loc_42cdf2
lea edi, [esi + 4]
lea edx, [esi + 4]
loc_42cd9f:
test eax, eax
lea ecx, [eax + 030h]
jne short loc_42cdf7
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_42cdac:
fld dword ptr [eax + 4]
fsub dword ptr [esp + 018h]
fld dword ptr [ecx + 4]
fsub dword ptr [esp + 018h]
fmulp st(1), st(0)
fld dword ptr [edx]
fsub dword ptr [esp + 014h]
fld dword ptr [edi]
fsub dword ptr [esp + 014h]
fmulp st(1), st(0)
faddp st(1), st(0)
fsqrt
fcomp dword ptr ds:[unk_858ff4]
fnstsw ax
test ah, 5
jp short loc_42ce1d
mov ecx, esi
call near ptr _ZNK8CVehicle23IsLawEnforcementVehicleEv
test al, al
je short loc_42cdfc
movzx eax, byte ptr [esi + 04ADh]
push 6
push eax
jmp short loc_42ce06
loc_42cdf2:
lea edx, [eax + 030h]
jmp short loc_42cd9f
loc_42cdf7:
add eax, 030h
jmp short loc_42cdac
loc_42cdfc:
movzx ecx, byte ptr [esi + 04ADh]
push 7
push ecx
loc_42ce06:
push esi
call near ptr _ZN11CRoadBlocks27GenerateRoadBlockPedsForCarEP8CVehiclei8ePedType
mov al, byte ptr [esi + 042Ah]
add esp, 0Ch
and al, 0EFh
mov byte ptr [esi + 042Ah], al
loc_42ce1d:
mov edi, dword ptr [esp + 010h]
loc_42ce21:
test ebp, ebp
jne near ptr loc_42cd34
pop esi
pop ebx
loc_42ce2b:
pop edi
pop ebp
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
