.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleAnimGroup8GetGroupEi:near
extern _ZN19CUpsideDownCarCheck15IsCarUpsideDownEPK8CVehicle:near
extern _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE:byte
extern unk_858b8c:byte
extern unk_858f40:byte
public sub_647330
public loc_647355
public loc_647385
public loc_64739b
public loc_64739f
public loc_6473b8
public loc_6473d3
public loc_6473dd
public loc_6473ee
public loc_647404
public loc_64740c
public loc_647414
public loc_64741c
public loc_647422
public loc_647454
public loc_647464
.text segment byte public use32 'CODE'
sub_647330:
sub esp, 030h
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [eax + 0590h]
test ecx, ecx
jne short loc_647355
push eax
lea ecx, [esp + 8]
call near ptr _ZN19CUpsideDownCarCheck15IsCarUpsideDownEPK8CVehicle
test al, al
setne al
mov byte ptr [esi + 010h], al
loc_647355:
mov al, byte ptr [esi + 010h]
test al, al
db 0Fh,084h,08Eh,00h,00h,00h ; je 0x6473ee
mov eax, dword ptr [esi + 018h]
cmp eax, 0Ah
je short loc_647385
cmp eax, 0Bh
je short loc_647385
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [ecx + 014h]
fld dword ptr [edx + 8]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
jne short loc_64739f
jmp short loc_64739b
loc_647385:
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [eax + 014h]
fld dword ptr [ecx + 8]
fcomp dword ptr ds:[unk_858f40]
fnstsw ax
test ah, 5
jp short loc_64739f
loc_64739b:
mov byte ptr [esi + 010h], 0
loc_64739f:
mov al, byte ptr [esi + 010h]
test al, al
db 074h,048h ; je 0x6473ee
mov esi, dword ptr [esi + 018h]
lea eax, [esi - 8]
cmp eax, 3
db 077h,02Ch ; ja 0x6473dd
db 0FFh,024h,085h,054h,074h,064h,00h ; jmp dword ptr [eax*4 + 0x647454]
loc_6473b8:
mov edx, dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 038h]
mov dword ptr [edx], 06Ch
mov dword ptr [ecx], 0
pop esi
add esp, 030h
ret 8
loc_6473d3:
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [eax], 06Dh
loc_6473dd:
mov ecx, dword ptr [esp + 038h]
mov dword ptr [ecx], 0
pop esi
add esp, 030h
ret 8
loc_6473ee:
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [esp + 03Ch]
add eax, -8
cmp eax, 3
db 077h,025h ; ja 0x647422
db 0FFh,024h,085h,064h,074h,064h,00h ; jmp dword ptr [eax*4 + 0x647464]
loc_647404:
mov dword ptr [ecx], 0175h
jmp short loc_647422
loc_64740c:
mov dword ptr [ecx], 0177h
jmp short loc_647422
loc_647414:
mov dword ptr [ecx], 0176h
jmp short loc_647422
loc_64741c:
mov dword ptr [ecx], 0178h
loc_647422:
mov eax, dword ptr [ecx]
mov edx, dword ptr [esi + 014h]
mov ecx, dword ptr [edx + 0384h]
movzx ecx, byte ptr [ecx + 0DEh]
imul ecx, ecx, 094h
push eax
add ecx, offset _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE
call near ptr _ZN17CVehicleAnimGroup8GetGroupEi
mov edx, dword ptr [esp + 038h]
mov dword ptr [edx], eax
pop esi
add esp, 030h
ret 8
db 090h
loc_647454:
dd offset loc_6473d3
db 0D3h,073h,064h,00h,0B8h,073h,064h,00h,0B8h,073h,064h,00h
loc_647464:
dd offset loc_647414
db 01Ch,074h,064h,00h,04h,074h,064h,00h,0Ch,074h,064h,00h,090h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
