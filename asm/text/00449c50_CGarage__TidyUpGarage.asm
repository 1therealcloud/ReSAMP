.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN7CGarage19IsPointInsideGarageE7CVector:near
extern unk_858b8c:byte
public CGarage__TidyUpGarage
public loc_449c77
public loc_449c95
public loc_449ca2
public loc_449cdf
public loc_449cf0
public loc_449cf4
public loc_449d03
.text segment byte public use32 'CODE'
CGarage__TidyUpGarage:
sub esp, 8
push ebx
push ebp
push esi
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
push edi
mov edi, dword ptr [ecx + 8]
dec edi
mov dword ptr [esp + 010h], ecx
je near ptr loc_449d03
mov ebx, edi
imul ebx, ebx, 0A18h
loc_449c77:
mov eax, dword ptr [ecx + 4]
cmp byte ptr [edi + eax*1], 0
js short loc_449cf4
mov esi, dword ptr [ecx]
add esi, ebx
je short loc_449cf4
mov eax, dword ptr [esi + 0590h]
test eax, eax
je short loc_449c95
cmp eax, 9
jne short loc_449cf4
loc_449c95:
mov edx, dword ptr [esi + 014h]
test edx, edx
lea eax, [edx + 030h]
jne short loc_449ca2
lea eax, [esi + 4]
loc_449ca2:
mov ebp, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], ebp
mov ebp, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], ebp
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [esp + 020h]
call near ptr _ZN7CGarage19IsPointInsideGarageE7CVector
test al, al
je short loc_449cf0
mov cl, byte ptr [esi + 036h]
and cl, 0F8h
cmp cl, 028h
je short loc_449cdf
fld dword ptr [edx + 028h]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 5
jp short loc_449cf0
loc_449cdf:
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov edx, dword ptr [esi]
add esp, 4
push 1
mov ecx, esi
call dword ptr [edx]
loc_449cf0:
mov ecx, dword ptr [esp + 010h]
loc_449cf4:
dec edi
sub ebx, 0A18h
test edi, edi
jne near ptr loc_449c77
loc_449d03:
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h
.text ends
end
