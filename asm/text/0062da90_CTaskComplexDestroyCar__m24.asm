.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK7CWeapon11IsTypeMeleeEv:near
extern sub_6287a0:near
public CTaskComplexDestroyCar__m24
public loc_62daae
public loc_62dad8
public loc_62db04
.text segment byte public use32 'CODE'
CTaskComplexDestroyCar__m24:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 010h]
test eax, eax
mov byte ptr [esi + 0Ch], 0
jne short loc_62daae
push 0
push 0516h
call near ptr sub_6287a0
pop esi
ret 4
loc_62daae:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [eax + 058Ch]
test ecx, ecx
je short loc_62dad8
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_62dad8
push eax
push 02C0h
mov ecx, esi
call near ptr sub_6287a0
pop esi
ret 4
loc_62dad8:
movsx ecx, byte ptr [eax + 0718h]
imul ecx, ecx, 01Ch
lea ecx, [ecx + eax*1 + 05A0h]
call near ptr _ZNK7CWeapon11IsTypeMeleeEv
test al, al
push 0
je short loc_62db04
push 03ECh
mov ecx, esi
call near ptr sub_6287a0
pop esi
ret 4
loc_62db04:
push 03EDh
mov ecx, esi
call near ptr sub_6287a0
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
