.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CPed14GetWeaponSkillEv:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern sub_628c80:near
extern sub_628da0:near
public CTaskComplexDestroyCarArmed__m24
public loc_62e0b0
public loc_62e117
public loc_62e127
public loc_62e137
.text segment byte public use32 'CODE'
CTaskComplexDestroyCarArmed__m24:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 010h]
test eax, eax
jne short loc_62e0b0
xor eax, eax
pop esi
ret 4
loc_62e0b0:
push ebx
push edi
mov edi, dword ptr [esp + 010h]
mov byte ptr [esi + 0Ch], 0
movsx eax, byte ptr [edi + 0718h]
imul eax, eax, 01Ch
mov ebx, dword ptr [eax + edi*1 + 05A0h]
mov ecx, edi
call near ptr _ZN4CPed14GetWeaponSkillEv
push eax
push ebx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
add esp, 8
push edi
mov ecx, esi
call near ptr sub_628c80
fld dword ptr [esi + 048h]
fcomp dword ptr [esi + 040h]
fnstsw ax
test ah, 041h
jne short loc_62e137
test dword ptr [edi + 046Ch], 0200000h
push edi
mov ecx, esi
jne short loc_62e127
mov al, byte ptr [esi + 050h]
test al, al
je short loc_62e117
push 0387h
call near ptr sub_628da0
pop edi
pop ebx
pop esi
ret 4
loc_62e117:
push 038Bh
call near ptr sub_628da0
pop edi
pop ebx
pop esi
ret 4
loc_62e127:
push 0CAh
call near ptr sub_628da0
pop edi
pop ebx
pop esi
ret 4
loc_62e137:
mov ecx, dword ptr [esi + 018h]
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esi + 024h]
push ecx
mov ecx, dword ptr [esi + 020h]
push edx
push eax
push ecx
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fstp dword ptr [edi + 055Ch]
add esp, 010h
push edi
push 03FCh
mov ecx, esi
call near ptr sub_628da0
pop edi
pop ebx
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
