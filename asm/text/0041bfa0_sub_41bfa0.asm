.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z16FindPlayerWantedi:near
extern _ZN10CCullZones8NoPoliceEv:near
extern _ZN8CCarCtrl21JoinCarWithRoadSystemEP8CVehicle:near
public sub_41bfa0
public loc_41bfe9
public loc_41bfeb
public loc_41c00d
public loc_41c043
.text segment byte public use32 'CODE'
sub_41bfa0:
push esi
mov esi, dword ptr [esp + 8]
test byte ptr [esi + 0428h], 1
je near ptr loc_41c043
push -1
call near ptr _Z16FindPlayerWantedi
mov cl, byte ptr [eax + 01Eh]
add esp, 4
test cl, 4
jne short loc_41c00d
test byte ptr [esi + 0428h], 1
je near ptr loc_41c043
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
add esp, 4
test eax, eax
je short loc_41bfe9
mov eax, dword ptr [eax]
jmp short loc_41bfeb
loc_41bfe9:
xor eax, eax
loc_41bfeb:
mov ecx, dword ptr [eax + 02Ch]
test ecx, ecx
je short loc_41c00d
push -1
call near ptr _Z16FindPlayerWantedi
mov cl, byte ptr [eax + 01Eh]
add esp, 4
test cl, 7
jne short loc_41c00d
call near ptr _ZN10CCullZones8NoPoliceEv
test al, al
je short loc_41c043
loc_41c00d:
push esi
call near ptr _ZN8CCarCtrl21JoinCarWithRoadSystemEP8CVehicle
mov dl, byte ptr [esi + 042Dh]
and dl, 07Fh
add esp, 4
mov byte ptr [esi + 03BAh], 1
mov byte ptr [esi + 03B9h], 0
mov byte ptr [esi + 042Dh], dl
call near ptr _ZN10CCullZones8NoPoliceEv
test al, al
je short loc_41c043
mov byte ptr [esi + 03BAh], 0
loc_41c043:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
