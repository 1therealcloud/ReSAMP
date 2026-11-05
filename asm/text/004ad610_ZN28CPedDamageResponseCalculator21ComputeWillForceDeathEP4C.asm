.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CLocalisation8KillPedsEv:near
extern _ZNK16CPedIntelligence15GetTaskFightingEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern _rand:near
extern fOne:byte
public _ZN28CPedDamageResponseCalculator21ComputeWillForceDeathEP4CPedR18CPedDamageResponse
public loc_4ad631
public loc_4ad64f
public loc_4ad6bd
public loc_4ad6c9
public loc_4ad6f8
public loc_4ad6fc
public loc_4ad701
public loc_4ad72c
public loc_4ad763
public loc_4ad767
public loc_4ad76d
public loc_4ad7a0
public loc_4ad7a2
public loc_4ad7a7
public loc_4ad7b4
public loc_4ad7c4
.text segment byte public use32 'CODE'
_ZN28CPedDamageResponseCalculator21ComputeWillForceDeathEP4CPedR18CPedDamageResponse:
push ecx
push esi
mov esi, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi + 0470h]
test ah, 010h
push edi
mov edi, ecx
mov byte ptr [esp + 0Bh], 0
je short loc_4ad631
pop edi
xor al, al
pop esi
pop ecx
ret 8
loc_4ad631:
mov eax, dword ptr [edi + 0Ch]
add eax, -8
cmp eax, 02Ch
push ebp
db 0Fh,087h,066h,01h,00h,00h ; ja 0x4ad7a7
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x4ad7c4]
dd offset loc_4ad7c4
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4ad7b4]
dd offset loc_4ad7b4
loc_4ad64f:
mov ecx, dword ptr [edi]
test ecx, ecx
je near ptr loc_4ad7a7
mov dl, byte ptr [ecx + 036h]
and dl, 7
cmp dl, 3
jne near ptr loc_4ad7a7
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_4ad7a7
mov esi, dword ptr [edi]
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence15GetTaskFightingEv
test eax, eax
je near ptr loc_4ad7a7
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence15GetTaskFightingEv
cmp byte ptr [eax + 024h], 0Bh
jne near ptr loc_4ad7a7
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence15GetTaskFightingEv
cmp byte ptr [eax + 025h], 2
jne short loc_4ad6bd
call near ptr _rand
test al, 1
jne near ptr loc_4ad7a2
loc_4ad6bd:
call near ptr _rand
test al, 7
jmp near ptr loc_4ad7a0
loc_4ad6c9:
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_4ad6fc
mov eax, dword ptr [esi + 0470h]
test ah, 010h
jne short loc_4ad6fc
mov eax, dword ptr [edi + 0Ch]
cmp eax, 022h
je short loc_4ad6f8
cmp eax, 021h
je short loc_4ad6f8
call near ptr _rand
mov ebp, eax
and ebp, 7
jmp short loc_4ad701
loc_4ad6f8:
xor ebp, ebp
jmp short loc_4ad701
loc_4ad6fc:
mov ebp, 1
loc_4ad701:
mov eax, dword ptr [esi + 046Ch]
test ah, 1
je short loc_4ad72c
mov eax, dword ptr [esi + 058Ch]
test eax, eax
je short loc_4ad72c
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_4ad72c
mov eax, dword ptr [esi + 0470h]
test ah, 010h
je short loc_4ad767
loc_4ad72c:
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_4ad763
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_4ad763
mov al, byte ptr [ecx + 036h]
and al, 7
cmp al, 3
jne short loc_4ad763
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_4ad763
mov ecx, dword ptr [edi]
mov eax, dword ptr [ecx + 0480h]
cmp dword ptr [eax + 070h], 5
je short loc_4ad767
test byte ptr [eax + 034h], 8
jne short loc_4ad767
loc_4ad763:
test ebp, ebp
jne short loc_4ad7a7
loc_4ad767:
cmp dword ptr [edi + 8], 9
jmp short loc_4ad7a0
loc_4ad76d:
call near ptr _ZN13CLocalisation8KillPedsEv
test al, al
je short loc_4ad7a7
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_4ad7a7
mov eax, dword ptr [esi + 046Ch]
test ah, 1
jne short loc_4ad7a7
fld dword ptr [edi + 4]
fadd dword ptr ds:[fOne]
fcomp dword ptr [esi + 0540h]
fnstsw ax
test ah, 041h
loc_4ad7a0:
jne short loc_4ad7a7
loc_4ad7a2:
mov byte ptr [esp + 0Fh], 1
loc_4ad7a7:
mov al, byte ptr [esp + 0Fh]
pop ebp
pop edi
pop esi
pop ecx
ret 8
mov edi, edi
loc_4ad7b4:
dd offset loc_4ad64f
dd offset loc_4ad76d
dd offset loc_4ad6c9
dd offset loc_4ad7a7
loc_4ad7c4:
db 00h,03h,03h,03h,03h,03h,03h,03h,01h,03h,03h,03h,03h,03h,02h,02h
db 02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,01h,01h,03h,02h,01h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,01h,02h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
