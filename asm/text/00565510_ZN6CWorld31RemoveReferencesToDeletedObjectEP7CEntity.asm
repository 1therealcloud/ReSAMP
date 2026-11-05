.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern sub_544280:near
public _ZN6CWorld31RemoveReferencesToDeletedObjectEP7CEntity
public loc_565530
public loc_56556e
public loc_565572
public loc_565587
public loc_5655bf
public loc_5655c3
public loc_5655d8
public loc_5655fe
public loc_565602
.text segment byte public use32 'CODE'
_ZN6CWorld31RemoveReferencesToDeletedObjectEP7CEntity:
push ebx
mov ebx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
push ebp
push esi
push edi
mov edi, dword ptr [ebx + 8]
test edi, edi
je short loc_565572
mov ebp, edi
imul ebp, ebp, 07C4h
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_565530:
mov eax, dword ptr [ebx + 4]
mov cl, byte ptr [edi + eax*1 - 1]
dec edi
sub ebp, 07C4h
test cl, cl
js short loc_56556e
mov esi, dword ptr [ebx]
add esi, ebp
je short loc_56556e
mov eax, dword ptr [esp + 014h]
cmp esi, eax
je short loc_56556e
push eax
mov ecx, esi
call near ptr sub_544280
mov ecx, dword ptr [esp + 014h]
cmp dword ptr [esi + 0568h], ecx
jne short loc_56556e
mov dword ptr [esi + 0568h], 0
loc_56556e:
test edi, edi
jne short loc_565530
loc_565572:
mov ebp, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov edi, dword ptr [ebp + 8]
test edi, edi
je short loc_5655c3
mov ebx, edi
imul ebx, ebx, 0A18h
loc_565587:
mov edx, dword ptr [ebp + 4]
mov al, byte ptr [edi + edx*1 - 1]
dec edi
sub ebx, 0A18h
test al, al
js short loc_5655bf
mov esi, dword ptr [ebp]
add esi, ebx
je short loc_5655bf
mov eax, dword ptr [esp + 014h]
cmp esi, eax
je short loc_5655bf
push eax
mov ecx, esi
call near ptr sub_544280
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esi]
push ecx
mov ecx, esi
call dword ptr [eax + 0A0h]
loc_5655bf:
test edi, edi
jne short loc_565587
loc_5655c3:
mov ebx, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
mov esi, dword ptr [ebx + 8]
test esi, esi
je short loc_565602
mov edi, esi
imul edi, edi, 019Ch
loc_5655d8:
mov edx, dword ptr [ebx + 4]
mov al, byte ptr [esi + edx*1 - 1]
dec esi
sub edi, 019Ch
test al, al
js short loc_5655fe
mov ecx, dword ptr [ebx]
add ecx, edi
je short loc_5655fe
mov eax, dword ptr [esp + 014h]
cmp ecx, eax
je short loc_5655fe
push eax
call near ptr sub_544280
loc_5655fe:
test esi, esi
jne short loc_5655d8
loc_565602:
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
