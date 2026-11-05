.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed12ClearWeaponsEv:near
extern _ZN8CPickups25GenerateNewOne_WeaponTypeE7CVector11eWeaponTypehjbPc:near
extern _ZNK7CWeapon11IsTypeMeleeEv:near
extern sub_4555a0:near
extern sub_459180:near
extern unk_858c24:byte
extern unk_8a5f50:byte
public _ZN4CPed26CreateDeadPedWeaponPickupsEv
public loc_45920b
public loc_459210
public loc_459239
public loc_459272
public loc_4592c3
public loc_4592da
public loc_4592e2
public loc_4592f7
public loc_4592ff
public loc_45931a
.text segment byte public use32 'CODE'
_ZN4CPed26CreateDeadPedWeaponPickupsEv:
sub esp, 014h
push ebx
push ebp
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + 046Ch]
test ah, 1
mov dword ptr [esp + 010h], edi
jne near ptr loc_45931a
mov eax, dword ptr [edi + 0474h]
test ah, 2
jne near ptr loc_45931a
lea esi, [edi + 05A0h]
mov dword ptr [esp + 014h], 0Dh
jmp short loc_459210
loc_45920b:
mov edi, dword ptr [esp + 010h]
nop
loc_459210:
mov eax, dword ptr [esi]
test eax, eax
je near ptr loc_4592ff
cmp eax, 028h
je near ptr loc_4592ff
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne short loc_459239
mov ecx, esi
call near ptr _ZNK7CWeapon11IsTypeMeleeEv
test al, al
je near ptr loc_4592ff
loc_459239:
lea eax, [esp + 020h]
push eax
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 020h]
push edx
mov ecx, edi
call near ptr sub_459180
fld dword ptr [esp + 020h]
mov ecx, dword ptr [esi]
fadd dword ptr ds:[unk_858c24]
movzx eax, word ptr [ecx*2 + unk_8a5f50]
mov edx, dword ptr [esi + 0Ch]
shr eax, 1
fstp dword ptr [esp + 020h]
cmp edx, eax
jge short loc_459272
mov eax, edx
loc_459272:
mov edi, dword ptr [esp + 018h]
mov ebx, dword ptr [esp + 01Ch]
mov ebp, dword ptr [esp + 020h]
push 0
push eax
push 4
push ecx
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], edi
mov dword ptr [eax + 4], ebx
mov dword ptr [eax + 8], ebp
call near ptr sub_4555a0
add esp, 01Ch
test al, al
jne short loc_4592ff
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [ecx + 0478h]
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 0Ch]
test eax, 080000h
movzx eax, word ptr [ecx*2 + unk_8a5f50]
jne short loc_4592da
shr eax, 1
cmp edx, eax
jge short loc_4592c3
mov eax, edx
loc_4592c3:
push 0
push 0
push eax
push 4
push ecx
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], edi
mov dword ptr [edx + 4], ebx
mov dword ptr [edx + 8], ebp
jmp short loc_4592f7
loc_4592da:
shr eax, 1
cmp edx, eax
jge short loc_4592e2
mov eax, edx
loc_4592e2:
push 0
push 0
push eax
push 016h
push ecx
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], edi
mov dword ptr [eax + 4], ebx
mov dword ptr [eax + 8], ebp
loc_4592f7:
call near ptr _ZN8CPickups25GenerateNewOne_WeaponTypeE7CVector11eWeaponTypehjbPc
add esp, 020h
loc_4592ff:
mov eax, dword ptr [esp + 014h]
add esi, 01Ch
dec eax
mov dword ptr [esp + 014h], eax
jne near ptr loc_45920b
mov ecx, dword ptr [esp + 010h]
call near ptr _ZN4CPed12ClearWeaponsEv
loc_45931a:
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
