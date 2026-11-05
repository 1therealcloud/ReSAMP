.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CPickups14GenerateNewOneE7CVectorjhjjbPc:near
extern _ZN8CPickups29CreatePickupCoorsCloseToCoorsEfffPfS0_S0_:near
public _ZN18CTaskSimpleJetPack11DropJetPackEP4CPed
public loc_67b683
public loc_67b68c
public loc_67b691
public loc_67b694
public loc_67b6e6
.text segment byte public use32 'CODE'
_ZN18CTaskSimpleJetPack11DropJetPackEP4CPed:
sub esp, 0Ch
push ebp
push esi
mov esi, ecx
mov al, byte ptr [esi + 8]
test al, al
push edi
mov edi, dword ptr [esp + 01Ch]
jne short loc_67b6e6
mov eax, dword ptr [edi + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_67b68c
lea edx, [edi + 4]
lea ecx, [edi + 4]
loc_67b683:
test eax, eax
je short loc_67b691
add eax, 030h
jmp short loc_67b694
loc_67b68c:
lea ecx, [eax + 030h]
jmp short loc_67b683
loc_67b691:
lea eax, [edi + 4]
loc_67b694:
mov edx, dword ptr [edx + 8]
mov ecx, dword ptr [ecx + 4]
lea ebp, [esp + 014h]
push ebp
lea ebp, [esp + 014h]
push ebp
lea ebp, [esp + 014h]
push ebp
push edx
mov edx, dword ptr [eax]
push ecx
push edx
call near ptr _ZN8CPickups29CreatePickupCoorsCloseToCoorsEfffPfS0_S0_
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 028h]
add esp, 018h
push 0
push 1
push 0
push 0
push 5
push 0172h
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 038h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
call near ptr _ZN8CPickups14GenerateNewOneE7CVectorjhjjbPc
add esp, 024h
loc_67b6e6:
mov edx, dword ptr [esi]
push 0
push 1
push edi
mov ecx, esi
call dword ptr [edx + 018h]
pop edi
mov byte ptr [esi + 0Dh], 0
mov byte ptr [esi + 0Eh], 0
mov dword ptr [esi + 010h], 0
pop esi
pop ebp
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
