.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CRadar18ClearBlipForEntityE9eBlipTypei:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN8CPickups8aPickUpsE:byte
extern unk_9788da:byte
public _ZN7CPickup6RemoveEv
public loc_455706
public loc_45570d
.text segment byte public use32 'CODE'
_ZN7CPickup6RemoveEv:
push esi
mov esi, ecx
mov eax, esi
sub eax, offset _ZN8CPickups8aPickUpsE
sar eax, 5
mov ecx, eax
shl ecx, 5
movzx edx, word ptr [ecx + unk_9788da]
shl edx, 010h
or edx, eax
push edx
push 7
call near ptr _ZN6CRadar18ClearBlipForEntityE9eBlipTypei
mov eax, dword ptr [esi + 4]
add esp, 8
test eax, eax
je short loc_45570d
push eax
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov ecx, dword ptr [esi + 4]
add esp, 4
test ecx, ecx
je short loc_455706
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_455706:
mov dword ptr [esi + 4], 0
loc_45570d:
mov al, byte ptr [esi + 01Dh]
or al, 1
mov byte ptr [esi + 01Ch], 0
mov byte ptr [esi + 01Dh], al
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
