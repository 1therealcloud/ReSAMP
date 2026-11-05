.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN6CStats13DecrementStatEtf:near
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN6CStats30DisplayScriptStatUpdateMessageEhjf:near
extern _ZNK19CPedGroupMembership8IsMemberEPK4CPed:near
extern unk_c09928:byte
public _ZN7CDarkel23RegisterKillNotByPlayerEPK4CPed11eWeaponType
public loc_43d27b
public loc_43d2a7
public loc_43d2bc
public loc_43d2d1
public loc_43d2d4
public loc_43d2dc
.text segment byte public use32 'CODE'
_ZN7CDarkel23RegisterKillNotByPlayerEPK4CPed11eWeaponType:
push esi
push -1
call near ptr _Z13FindPlayerPedi
mov esi, dword ptr [esp + 0Ch]
add esp, 4
cmp esi, eax
je short loc_43d27b
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
add esp, 4
push esi
add ecx, offset unk_c09928
call near ptr _ZNK19CPedGroupMembership8IsMemberEPK4CPed
test al, al
je short loc_43d27b
push 040000000h
push 044h
call near ptr _ZN6CStats13DecrementStatEtf
push 03F800000h
push 0A3h
call near ptr _ZN6CStats13IncrementStatEtf
push 03F800000h
push 0150h
push 0
call near ptr _ZN6CStats30DisplayScriptStatUpdateMessageEhjf
add esp, 01Ch
loc_43d27b:
push 03F800000h
push 078h
call near ptr _ZN6CStats13IncrementStatEtf
mov esi, dword ptr [esi + 0598h]
lea eax, [esi - 7]
add esp, 8
cmp eax, 9
pop esi
db 077h,038h ; ja 0x43d2d1
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x43d2dc]
dd offset loc_43d2dc
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x43d2d4]
dd offset loc_43d2d4
loc_43d2a7:
mov dword ptr [esp + 4], 0EFh
mov dword ptr [esp + 8], 03F800000h
jmp near ptr _ZN6CStats13IncrementStatEtf
loc_43d2bc:
mov dword ptr [esp + 4], 0F0h
mov dword ptr [esp + 8], 03F800000h
jmp near ptr _ZN6CStats13IncrementStatEtf
loc_43d2d1:
ret
mov edi, edi
loc_43d2d4:
dd offset loc_43d2a7
dd offset loc_43d2bc
loc_43d2dc:
db 00h,01h,00h,00h,00h,00h,00h,00h,00h,00h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
