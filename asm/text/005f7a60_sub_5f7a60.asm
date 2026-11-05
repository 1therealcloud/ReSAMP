.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK7CWeapon11IsTypeMeleeEv:near
public sub_5f7a60
public loc_5f7a8c
public loc_5f7a90
public loc_5f7a96
public loc_5f7ab6
public loc_5f7ac4
.text segment byte public use32 'CODE'
sub_5f7a60:
push esi
mov esi, dword ptr [esp + 8]
cmp byte ptr [esi + 02D0h], 1
je short loc_5f7a8c
mov eax, dword ptr [esp + 0Ch]
movsx ecx, byte ptr [eax + 0718h]
imul ecx, ecx, 01Ch
lea ecx, [ecx + eax*1 + 05A0h]
call near ptr _ZNK7CWeapon11IsTypeMeleeEv
test al, al
je short loc_5f7a90
loc_5f7a8c:
mov al, 1
pop esi
ret
loc_5f7a90:
push edi
xor edi, edi
add esi, 0Ch
loc_5f7a96:
mov eax, dword ptr [esi]
test eax, eax
je short loc_5f7ab6
movsx edx, byte ptr [eax + 0718h]
imul edx, edx, 01Ch
lea ecx, [edx + eax*1 + 05A0h]
call near ptr _ZNK7CWeapon11IsTypeMeleeEv
test al, al
je short loc_5f7ac4
loc_5f7ab6:
inc edi
add esi, 4
cmp edi, 8
jl short loc_5f7a96
pop edi
xor al, al
pop esi
ret
loc_5f7ac4:
pop edi
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
