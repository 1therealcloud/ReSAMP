.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK7CWeapon11IsTypeMeleeEv:near
public sub_4bc3e0
public loc_4bc3f0
public loc_4bc41f
public loc_4bc423
public loc_4bc437
.text segment byte public use32 'CODE'
sub_4bc3e0:
mov eax, dword ptr [esp + 4]
cmp byte ptr [eax + 0484h], 2
jne short loc_4bc3f0
mov al, 1
ret
loc_4bc3f0:
movsx ecx, byte ptr [eax + 0718h]
imul ecx, ecx, 01Ch
lea ecx, [ecx + eax*1 + 05A0h]
mov eax, dword ptr [esp + 8]
movsx edx, byte ptr [eax + 0718h]
imul edx, edx, 01Ch
push esi
lea esi, [edx + eax*1 + 05A0h]
test esi, esi
je short loc_4bc437
test ecx, ecx
jne short loc_4bc423
loc_4bc41f:
xor al, al
pop esi
ret
loc_4bc423:
call near ptr _ZNK7CWeapon11IsTypeMeleeEv
test al, al
je short loc_4bc437
mov ecx, esi
call near ptr _ZNK7CWeapon11IsTypeMeleeEv
test al, al
je short loc_4bc41f
loc_4bc437:
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
