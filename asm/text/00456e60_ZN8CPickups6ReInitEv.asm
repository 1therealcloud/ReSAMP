.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CRadar18ClearBlipForEntityE9eBlipTypei:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN8CPickups11NumMessagesE:byte
extern _ZN8CPickups17aPickUpsCollectedE:byte
extern _ZN8CPickups18DisplayHelpMessageE:byte
extern _ZN8CPickups20CollectedPickUpIndexE:byte
extern unk_9788c4:byte
extern unk_9788da:byte
extern unk_97d644:byte
extern unk_97d65a:byte
public _ZN8CPickups6ReInitEv
public loc_456e73
public loc_456eb4
public loc_456eb6
public loc_456ec1
public loc_456ee0
.text segment byte public use32 'CODE'
_ZN8CPickups6ReInitEv:
push ebx
push esi
xor ebx, ebx
push edi
mov word ptr ds:[_ZN8CPickups11NumMessagesE], bx
mov esi, offset unk_9788c4
xor edi, edi
loc_456e73:
cmp byte ptr [esi + 018h], bl
je short loc_456ec1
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
cmp eax, ebx
je short loc_456eb6
push eax
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov ecx, dword ptr [esi]
add esp, 4
cmp ecx, ebx
je short loc_456eb4
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_456eb4:
mov dword ptr [esi], ebx
loc_456eb6:
mov al, byte ptr [esi + 019h]
or al, 1
mov byte ptr [esi + 018h], bl
mov byte ptr [esi + 019h], al
loc_456ec1:
add esi, 020h
add edi, 020h
cmp esi, offset unk_97d644
jl short loc_456e73
mov word ptr ds:[_ZN8CPickups11NumMessagesE], bx
mov eax, offset unk_9788da
jmp short loc_456ee0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_456ee0:
mov byte ptr [eax + 2], bl
mov word ptr [eax], 1
mov dword ptr [eax - 016h], ebx
add eax, 020h
cmp eax, offset unk_97d65a
jl short loc_456ee0
mov ecx, 014h
xor eax, eax
mov edi, offset _ZN8CPickups17aPickUpsCollectedE
rep stosd
pop edi
pop esi
mov word ptr ds:[_ZN8CPickups20CollectedPickUpIndexE], bx
mov byte ptr ds:[_ZN8CPickups18DisplayHelpMessageE], 0Ah
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
