.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN8CCarCtrl21JoinCarWithRoadSystemEP8CVehicle:near
public _sub_41C8A0
public loc_41c8db
public loc_41c8dd
public loc_41c8f5
.text segment byte public use32 'CODE'
_sub_41C8A0:
mov ecx, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
lea eax, [esi + 041Ch]
push eax
mov dword ptr [eax], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
push esi
call near ptr _ZN8CCarCtrl21JoinCarWithRoadSystemEP8CVehicle
mov al, byte ptr [esi + 042Dh]
add esp, 4
test al, 2
mov al, byte ptr [esi + 0428h]
mov byte ptr [esi + 03BAh], 0Fh
jne short loc_41c8db
or al, 010h
jmp short loc_41c8dd
loc_41c8db:
and al, 0EFh
loc_41c8dd:
mov byte ptr [esi + 0428h], al
mov al, byte ptr [esi + 03D0h]
cmp al, 6
movzx eax, al
ja short loc_41c8f5
mov eax, 6
loc_41c8f5:
mov byte ptr [esi + 03D0h], al
pop esi
ret
db 090h,090h,090h
.text ends
end
