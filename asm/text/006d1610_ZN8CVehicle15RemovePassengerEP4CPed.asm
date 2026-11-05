.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _ZN8CVehicle15RemovePassengerEP4CPed
public loc_6d1630
public loc_6d1642
public loc_6d1654
public loc_6d166c
public loc_6d1684
public loc_6d1690
public loc_6d1691
.text segment byte public use32 'CODE'
_ZN8CVehicle15RemovePassengerEP4CPed:
mov edx, dword ptr [esp + 4]
test edx, edx
push esi
mov esi, ecx
je short loc_6d1691
cmp dword ptr [esi + 0590h], 6
push edi
jne short loc_6d1642
xor eax, eax
lea ecx, [esi + 0464h]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6d1630:
cmp dword ptr [ecx], edx
je short loc_6d166c
inc eax
add ecx, 4
cmp eax, 8
jl short loc_6d1630
pop edi
pop esi
ret 4
loc_6d1642:
mov cl, byte ptr [esi + 0488h]
xor eax, eax
test cl, cl
jbe short loc_6d1690
lea ecx, [esi + 0464h]
loc_6d1654:
cmp dword ptr [ecx], edx
je short loc_6d166c
movzx edi, byte ptr [esi + 0488h]
inc eax
add ecx, 4
cmp eax, edi
jl short loc_6d1654
pop edi
pop esi
ret 4
loc_6d166c:
mov ecx, dword ptr [esi + eax*4 + 0464h]
test ecx, ecx
lea edi, [esi + eax*4 + 0464h]
je short loc_6d1684
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_6d1684:
mov dword ptr [edi], 0
dec byte ptr [esi + 0484h]
loc_6d1690:
pop edi
loc_6d1691:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
