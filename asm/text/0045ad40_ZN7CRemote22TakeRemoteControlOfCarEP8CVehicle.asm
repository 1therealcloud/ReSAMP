.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _Z17FindPlayerVehicleib:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN7CCamera11TakeControlEP7CEntityssi:near
extern _ZN7CCamera27SetZoomValueCamStringScriptEs:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern unk_b7ce48:byte
public _ZN7CRemote22TakeRemoteControlOfCarEP8CVehicle
public loc_45ad8a
public loc_45ade3
public loc_45ade5
public loc_45ae11
public loc_45ae34
public loc_45ae62
public loc_45ae64
.text segment byte public use32 'CODE'
_ZN7CRemote22TakeRemoteControlOfCarEP8CVehicle:
push ecx
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
mov eax, dword ptr [eax + unk_b7ce48]
push ebx
xor ebx, ebx
cmp eax, ebx
push esi
mov esi, dword ptr [esp + 010h]
mov byte ptr [esp + 0Bh], bl
je short loc_45ad8a
mov cl, byte ptr [eax + 036h]
and cl, 7
or cl, 018h
mov byte ptr [eax + 036h], cl
movzx edx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul edx, edx, 0190h
cmp dword ptr [edx + unk_b7ce48], esi
je short loc_45ad8a
mov byte ptr [esp + 0Bh], 1
loc_45ad8a:
mov al, byte ptr [esi + 036h]
mov dl, byte ptr [esi + 0428h]
mov cl, byte ptr [esi + 042Dh]
and al, 7
or al, 040h
or dl, 8
test cl, 2
mov byte ptr [esi + 036h], al
mov byte ptr [esi + 0428h], dl
mov al, dl
mov byte ptr [esi + 03BAh], bl
mov byte ptr [esi + 03BBh], bl
mov byte ptr [esi + 03B9h], bl
mov dword ptr [esi + 03C8h], 041100000h
mov byte ptr [esi + 03D0h], 9
mov byte ptr [esi + 03B7h], bl
mov byte ptr [esi + 03B8h], bl
jne short loc_45ade3
or al, 010h
jmp short loc_45ade5
loc_45ade3:
and al, 0EFh
loc_45ade5:
push ebx
push -1
mov byte ptr [esi + 0428h], al
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_45ae11
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
mov cl, byte ptr [eax + 036h]
and cl, 7
add esp, 8
or cl, 048h
mov byte ptr [eax + 036h], cl
loc_45ae11:
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
mov ecx, dword ptr [eax + unk_b7ce48]
cmp ecx, ebx
lea eax, [eax + unk_b7ce48]
je short loc_45ae34
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_45ae34:
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
lea eax, [eax + unk_b7ce48]
push eax
mov ecx, esi
mov dword ptr [eax], esi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
cmp byte ptr [esp + 0Bh], bl
mov ecx, offset TheCamera
push 1
je short loc_45ae62
push 2
jmp short loc_45ae64
loc_45ae62:
push 1
loc_45ae64:
push 012h
push esi
call near ptr _ZN7CCamera11TakeControlEP7CEntityssi
push 1
mov ecx, offset TheCamera
call near ptr _ZN7CCamera27SetZoomValueCamStringScriptEs
pop esi
pop ebx
pop ecx
ret
db 090h,090h,090h,090h
.text ends
end
