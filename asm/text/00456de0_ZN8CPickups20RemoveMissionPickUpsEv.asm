.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CRadar18ClearBlipForEntityE9eBlipTypei:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern unk_9788c4:byte
extern unk_9788da:byte
extern unk_97d644:byte
public _ZN8CPickups20RemoveMissionPickUpsEv
public loc_456df0
public loc_456e32
public loc_456e38
public loc_456e44
.text segment byte public use32 'CODE'
_ZN8CPickups20RemoveMissionPickUpsEv:
push esi
push edi
mov esi, offset unk_9788c4
xor edi, edi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_456df0:
cmp byte ptr [esi + 018h], 016h
jne short loc_456e44
mov eax, edi
sar eax, 5
mov ecx, eax
shl ecx, 5
movzx edx, word ptr [ecx + unk_9788da]
shl edx, 010h
or edx, eax
push edx
push 7
call near ptr _ZN6CRadar18ClearBlipForEntityE9eBlipTypei
mov eax, dword ptr [esi]
add esp, 8
test eax, eax
je short loc_456e38
push eax
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov ecx, dword ptr [esi]
add esp, 4
test ecx, ecx
je short loc_456e32
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_456e32:
mov dword ptr [esi], 0
loc_456e38:
mov al, byte ptr [esi + 019h]
or al, 1
mov byte ptr [esi + 018h], 0
mov byte ptr [esi + 019h], al
loc_456e44:
add esi, 020h
add edi, 020h
cmp esi, offset unk_97d644
jl short loc_456df0
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
