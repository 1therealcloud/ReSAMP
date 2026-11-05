.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats12GetStatValueEt:near
extern _ZN6CTrain13aStationCoorsE:byte
extern _ZN6CTrain34FindNextStationPositionInDirectionEbfPfPi:near
extern _ZN9CTheZones20GetLevelFromPositionEPK7CVector:near
extern fOne:byte
public _ZN6CTrain20IsNextStationAllowedEPS_
public loc_6f7270
public loc_6f727c
public loc_6f72ec
.text segment byte public use32 'CODE'
_ZN6CTrain20IsNextStationAllowedEPS_:
push ecx
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [eax + 05D0h]
test ecx, ecx
je short loc_6f727c
nop
loc_6f7270:
mov eax, ecx
mov ecx, dword ptr [eax + 05D0h]
test ecx, ecx
jne short loc_6f7270
loc_6f727c:
mov ecx, dword ptr [eax + 05A8h]
movzx eax, byte ptr [eax + 05B8h]
shr al, 6
mov dword ptr [esp + 8], ecx
db 08Dh,054h,024h,00h ; lea edx, [esp]
push edx
mov edx, dword ptr [esp + 0Ch]
lea ecx, [esp + 0Ch]
push ecx
push edx
and eax, 0FFFFFF01h
push eax
call near ptr _ZN6CTrain34FindNextStationPositionInDirectionEbfPfPi
mov eax, dword ptr [esp + 010h]
lea ecx, [eax + eax*2]
lea edx, [ecx*4 + _ZN6CTrain13aStationCoorsE]
push edx
call near ptr _ZN9CTheZones20GetLevelFromPositionEPK7CVector
mov dword ptr [esp + 01Ch], eax
fild dword ptr [esp + 01Ch]
push 0B5h
fstp dword ptr [esp + 020h]
call near ptr _ZN6CStats12GetStatValueEt
fadd dword ptr ds:[fOne]
add esp, 018h
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 1
jne short loc_6f72ec
mov al, 1
pop ecx
ret
loc_6f72ec:
xor al, al
pop ecx
ret
.text ends
end
