.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?CCarCtrl__JoinCarWithRoadSystemGotoCoors:near
extern _Z15FindPlayerCoorsi:near
extern _ZN8CCarCtrl21JoinCarWithRoadSystemEP8CVehicle:near
public _ZN8CCarCtrl33JoinCarWithRoadAccordingToMissionEP8CVehicle
public loc_432cd6
public loc_432ce4
public loc_432d0f
public loc_432d31
public loc_432d4d
public loc_432d50
public loc_432d63
public loc_432d68
public loc_432d7c
.text segment byte public use32 'CODE'
_ZN8CCarCtrl33JoinCarWithRoadAccordingToMissionEP8CVehicle:
sub esp, 0Ch
push esi
mov esi, dword ptr [esp + 014h]
movsx eax, byte ptr [esi + 03BAh]
cmp eax, 044h
db 0Fh,087h,09Bh,00h,00h,00h ; ja 0x432d63
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x432d7c]
dd offset loc_432d7c
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x432d68]
dd offset loc_432d68
loc_432cd6:
push esi
call near ptr _ZN8CCarCtrl21JoinCarWithRoadSystemEP8CVehicle
add esp, 4
pop esi
add esp, 0Ch
ret
loc_432ce4:
cmp dword ptr [esi + 0594h], 5
sete cl
lea edx, [esp + 4]
push ecx
push 1
push -1
push edx
call near ptr _Z15FindPlayerCoorsi
add esp, 8
push eax
push esi
call near ptr ?CCarCtrl__JoinCarWithRoadSystemGotoCoors
add esp, 010h
pop esi
add esp, 0Ch
ret
loc_432d0f:
cmp dword ptr [esi + 0594h], 5
sete al
lea ecx, [esi + 03ECh]
push eax
push 1
push ecx
push esi
call near ptr ?CCarCtrl__JoinCarWithRoadSystemGotoCoors
add esp, 010h
pop esi
add esp, 0Ch
ret
loc_432d31:
mov eax, dword ptr [esi + 041Ch]
test eax, eax
je short loc_432d63
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
mov edx, dword ptr [esi + 0594h]
je short loc_432d4d
lea eax, [ecx + 030h]
jmp short loc_432d50
loc_432d4d:
add eax, 4
loc_432d50:
cmp edx, 5
sete dl
push edx
push 1
push eax
push esi
call near ptr ?CCarCtrl__JoinCarWithRoadSystemGotoCoors
add esp, 010h
loc_432d63:
pop esi
add esp, 0Ch
ret
loc_432d68:
dd offset loc_432cd6
dd offset loc_432ce4
dd offset loc_432d0f
dd offset loc_432d31
dd offset loc_432d63
loc_432d7c:
db 00h,00h,01h,01h,01h,01h,01h,00h,02h,02h,00h,00h,02h,02h,02h,03h
db 03h,03h,03h,03h,04h,01h,04h,04h,01h,01h,01h,03h,03h,03h,03h,03h
db 03h,02h,00h,04h,04h,04h,04h,04h,04h,04h,04h,01h,01h,00h,00h,04h
db 04h,00h,00h,04h,03h,03h,03h,03h,04h,04h,04h,04h,03h,03h,04h,04h
db 01h,03h,03h,03h,03h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
