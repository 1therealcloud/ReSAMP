.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17FindPlayerVehicleib:near
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN6CWorld6RemoveEP7CEntity:near
public _ZN6CTrain15RemoveAllTrainsEv
public loc_6f6ac4
public loc_6f6af0
public loc_6f6b02
public loc_6f6b10
public loc_6f6b22
public loc_6f6b41
public loc_6f6b49
public loc_6f6b54
.text segment byte public use32 'CODE'
_ZN6CTrain15RemoveAllTrainsEv:
sub esp, 8
mov ecx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
push ebp
mov ebp, dword ptr [ecx + 8]
test ebp, ebp
mov dword ptr [esp + 4], ecx
je near ptr loc_6f6b54
push ebx
mov eax, ebp
push esi
imul eax, eax, 0A18h
push edi
loc_6f6ac4:
mov edx, dword ptr [ecx + 4]
mov bl, byte ptr [edx + ebp*1 - 1]
dec ebp
sub eax, 0A18h
test bl, bl
mov dword ptr [esp + 014h], eax
js short loc_6f6b49
mov edi, dword ptr [ecx]
add edi, eax
je short loc_6f6b49
cmp dword ptr [edi + 0590h], 6
jne short loc_6f6b49
xor bl, bl
mov esi, edi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6f6af0:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp esi, eax
jne short loc_6f6b02
mov bl, 1
loc_6f6b02:
mov esi, dword ptr [esi + 05D0h]
test esi, esi
jne short loc_6f6af0
mov esi, edi
mov edi, edi
loc_6f6b10:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp esi, eax
jne short loc_6f6b22
mov bl, 1
loc_6f6b22:
mov esi, dword ptr [esi + 05D4h]
test esi, esi
jne short loc_6f6b10
test bl, bl
jne short loc_6f6b41
push edi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov eax, dword ptr [edi]
add esp, 4
push 1
mov ecx, edi
call dword ptr [eax]
loc_6f6b41:
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
loc_6f6b49:
test ebp, ebp
jne near ptr loc_6f6ac4
pop edi
pop esi
pop ebx
loc_6f6b54:
pop ebp
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
