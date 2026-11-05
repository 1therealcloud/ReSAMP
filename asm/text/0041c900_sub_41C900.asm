.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN8CCarCtrl21JoinCarWithRoadSystemEP8CVehicle:near
public _sub_41C900
public loc_41c93b
public loc_41c93d
public loc_41c955
.text segment byte public use32 'CODE'
_sub_41C900:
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
mov byte ptr [esi + 03BAh], 011h
jne short loc_41c93b
or al, 010h
jmp short loc_41c93d
loc_41c93b:
and al, 0EFh
loc_41c93d:
mov byte ptr [esi + 0428h], al
mov al, byte ptr [esi + 03D0h]
cmp al, 6
movzx eax, al
ja short loc_41c955
mov eax, 6
loc_41c955:
mov byte ptr [esi + 03D0h], al
pop esi
ret
db 090h,090h,090h
.text ends
end
