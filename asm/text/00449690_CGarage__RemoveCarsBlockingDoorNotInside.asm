.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN7CGarage18IsEntityTouching3DEP7CEntity:near
extern _ZN7CGarage19IsPointInsideGarageE7CVector:near
extern _ZNK8CVehicle12CanBeDeletedEv:near
public CGarage__RemoveCarsBlockingDoorNotInside
public loc_4496b2
public loc_4496e5
public loc_4496e8
public loc_44971e
public loc_449728
public loc_449739
.text segment byte public use32 'CODE'
CGarage__RemoveCarsBlockingDoorNotInside:
push ecx
push ebx
push ebp
mov ebp, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
push esi
push edi
mov edi, dword ptr [ebp + 8]
test edi, edi
mov dword ptr [esp + 010h], ecx
je near ptr loc_449739
mov ebx, edi
imul ebx, ebx, 0A18h
loc_4496b2:
mov eax, dword ptr [ebp + 4]
mov cl, byte ptr [edi + eax*1 - 1]
dec edi
sub ebx, 0A18h
test cl, cl
js short loc_44971e
mov esi, dword ptr [ebp]
add esi, ebx
je short loc_44971e
mov ecx, dword ptr [esp + 010h]
push esi
call near ptr _ZN7CGarage18IsEntityTouching3DEP7CEntity
test al, al
je short loc_44971e
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_4496e5
add eax, 030h
jmp short loc_4496e8
loc_4496e5:
lea eax, [esi + 4]
loc_4496e8:
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [esp + 01Ch]
call near ptr _ZN7CGarage19IsPointInsideGarageE7CVector
test al, al
jne short loc_44971e
test byte ptr [esi + 0428h], 8
jne short loc_44971e
mov ecx, esi
call near ptr _ZNK8CVehicle12CanBeDeletedEv
test al, al
jne short loc_449728
loc_44971e:
test edi, edi
jne short loc_4496b2
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_449728:
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov edx, dword ptr [esi]
add esp, 4
push 1
mov ecx, esi
call dword ptr [edx]
loc_449739:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h
.text ends
end
