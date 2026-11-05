.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CGroupEventHandler22ComputeMemberResponsesERK6CEventP9CPedGroupP4CPed:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZNK7CWeapon11IsTypeMeleeEv:near
extern sub_5fa130:near
extern sub_5fb590:near
extern sub_601bc0:near
public sub_5fbd10
public loc_5fbd8d
public loc_5fbdb6
public loc_5fbdcc
public loc_5fbde2
public loc_5fbde9
.text segment byte public use32 'CODE'
sub_5fbd10:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
mov eax, dword ptr [ebp]
push esi
push edi
mov ecx, ebp
xor edi, edi
call dword ptr [eax + 028h]
mov esi, eax
test esi, esi
je near ptr loc_5fbde9
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 3
jne near ptr loc_5fbde9
mov ebx, dword ptr [esp + 018h]
mov al, byte ptr [ebx + 02D0h]
test al, al
jne short loc_5fbd8d
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_5fbd8d
mov edi, dword ptr [ebx + 028h]
test edi, edi
je short loc_5fbd8d
movsx edx, byte ptr [edi + 0718h]
imul edx, edx, 01Ch
lea ecx, [edx + edi*1 + 05A0h]
call near ptr _ZNK7CWeapon11IsTypeMeleeEv
test al, al
jne short loc_5fbd8d
mov edi, dword ptr [edi + 047Ch]
push esi
mov ecx, edi
call near ptr sub_601bc0
test al, al
jne short loc_5fbd8d
mov word ptr [ebp + 0Eh], 05DEh
loc_5fbd8d:
movsx eax, word ptr [ebp + 0Eh]
sub eax, 05DEh
je short loc_5fbdcc
sub eax, 3
je short loc_5fbdb6
sub eax, 5
jne short loc_5fbde2
mov eax, dword ptr [esp + 01Ch]
push eax
push ebx
push ebp
call near ptr _ZN18CGroupEventHandler22ComputeMemberResponsesERK6CEventP9CPedGroupP4CPed
add esp, 0Ch
pop edi
pop esi
pop ebp
pop ebx
ret
loc_5fbdb6:
mov ecx, dword ptr [esp + 01Ch]
push 0
push ecx
push esi
push ebx
call near ptr sub_5fa130
add esp, 010h
pop edi
pop esi
pop ebp
pop ebx
ret
loc_5fbdcc:
mov edx, dword ptr [esp + 01Ch]
push 0
push edx
push esi
push ebx
call near ptr sub_5fb590
add esp, 010h
pop edi
pop esi
pop ebp
pop ebx
ret
loc_5fbde2:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret
loc_5fbde9:
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
ret
.text ends
end
