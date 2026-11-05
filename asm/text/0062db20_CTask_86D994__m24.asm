.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern sub_6289f0:near
extern sub_628a70:near
public CTask_86D994__m24
public loc_62db5e
public loc_62db6d
public loc_62db70
public loc_62dbc7
public loc_62dbd7
public loc_62dbe4
public loc_62dc14
.text segment byte public use32 'CODE'
CTask_86D994__m24:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
mov esi, ecx
mov byte ptr [esi + 0Dh], 0
movsx eax, byte ptr [edi + 0718h]
imul eax, eax, 01Ch
mov ecx, dword ptr [eax + edi*1 + 05A0h]
push 1
push ecx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
add esp, 8
push edi
mov ecx, esi
call near ptr sub_6289f0
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
lea ebx, [ecx + 030h]
jne short loc_62db5e
lea ebx, [edi + 4]
loc_62db5e:
mov eax, dword ptr [esi + 010h]
mov edx, dword ptr [eax + 014h]
test edx, edx
je short loc_62db6d
lea eax, [edx + 030h]
jmp short loc_62db70
loc_62db6d:
add eax, 4
loc_62db70:
fld dword ptr [eax]
fsub dword ptr [ebx]
fld dword ptr [eax + 4]
fsub dword ptr [ebx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ebx + 8]
fld dword ptr [esi + 028h]
fld st(1)
fmul st(0), st(2)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
fcompp
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_62dbd7
test dword ptr [edi + 046Ch], 0200000h
mov ecx, esi
push edi
jne short loc_62dbc7
push 038Bh
call near ptr sub_628a70
pop edi
pop esi
pop ebx
ret 4
loc_62dbc7:
push 0CAh
call near ptr sub_628a70
pop edi
pop esi
pop ebx
ret 4
loc_62dbd7:
test ecx, ecx
lea edx, [ecx + 030h]
jne short loc_62dc14
lea edx, [edi + 4]
lea eax, [edi + 4]
loc_62dbe4:
mov edx, dword ptr [edx + 4]
mov eax, dword ptr [eax]
mov ecx, dword ptr [esi + 018h]
push edx
mov edx, dword ptr [esi + 014h]
push eax
push ecx
push edx
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fstp dword ptr [edi + 055Ch]
add esp, 010h
push edi
push 03FBh
mov ecx, esi
call near ptr sub_628a70
pop edi
pop esi
pop ebx
ret 4
loc_62dc14:
lea eax, [ecx + 030h]
jmp short loc_62dbe4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
