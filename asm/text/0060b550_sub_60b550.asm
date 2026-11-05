.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed15GetBonePositionER5RwV3djb:near
extern _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb:near
extern unk_858f9c:byte
public sub_60b550
public loc_60b58d
public loc_60b599
public loc_60b59c
public loc_60b5b0
public loc_60b5cf
public loc_60b5db
public loc_60b5de
public loc_60b5f2
public loc_60b627
.text segment byte public use32 'CODE'
sub_60b550:
sub esp, 044h
push esi
mov esi, dword ptr [esp + 04Ch]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 3
jne short loc_60b58d
push 0
push 4
lea ecx, [esp + 0Ch]
push ecx
mov ecx, esi
call near ptr _ZN4CPed15GetBonePositionER5RwV3djb
test dword ptr [esi + 046Ch], 04000000h
je short loc_60b5b0
fld dword ptr [esp + 0Ch]
fadd dword ptr ds:[unk_858f9c]
fstp dword ptr [esp + 0Ch]
jmp short loc_60b5b0
loc_60b58d:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_60b599
add eax, 030h
jmp short loc_60b59c
loc_60b599:
lea eax, [esi + 4]
loc_60b59c:
mov edx, dword ptr [eax]
mov dword ptr [esp + 4], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 8], ecx
mov edx, dword ptr [eax + 8]
mov dword ptr [esp + 0Ch], edx
loc_60b5b0:
mov esi, dword ptr [esp + 050h]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 3
jne short loc_60b5cf
push 0
push 4
lea ecx, [esp + 018h]
push ecx
mov ecx, esi
call near ptr _ZN4CPed15GetBonePositionER5RwV3djb
jmp short loc_60b5f2
loc_60b5cf:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_60b5db
add eax, 030h
jmp short loc_60b5de
loc_60b5db:
lea eax, [esi + 4]
loc_60b5de:
mov edx, dword ptr [eax]
mov dword ptr [esp + 010h], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 014h], ecx
mov edx, dword ptr [eax + 8]
mov dword ptr [esp + 018h], edx
loc_60b5f2:
push 1
push 0
push 0
push 0
push 1
push 0
push 0
push 1
lea eax, [esp + 06Ch]
push eax
lea ecx, [esp + 040h]
push ecx
lea edx, [esp + 038h]
push edx
lea eax, [esp + 030h]
push eax
call near ptr _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb
add esp, 030h
test al, al
jne short loc_60b627
pop esi
add esp, 044h
ret
loc_60b627:
cmp dword ptr [esp + 04Ch], esi
setne al
pop esi
add esp, 044h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
