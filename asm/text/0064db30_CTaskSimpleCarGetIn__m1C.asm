.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Scale:near
extern _ZN4CPed31RemoveWeaponWhenEnteringVehicleEi:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN9CPhysical14ApplyMoveForceE7CVector:near
extern _ZNK4CPed8IsPlayerEv:near
extern sub_64b2d0:near
extern unk_858f10:byte
extern unk_8d2ed0:byte
extern unk_8d2ed4:byte
extern unk_969164:byte
public CTaskSimpleCarGetIn__m1C
public loc_64db88
public loc_64db92
public loc_64dba5
public loc_64dbde
public loc_64dc36
.text segment byte public use32 'CODE'
CTaskSimpleCarGetIn__m1C:
sub esp, 0Ch
push esi
mov esi, ecx
mov eax, dword ptr [esi + 018h]
test eax, eax
push edi
je short loc_64db88
mov al, byte ptr [esi + 8]
test al, al
je short loc_64db92
mov edi, dword ptr [esp + 018h]
push 0
mov ecx, edi
call near ptr _ZN4CPed31RemoveWeaponWhenEnteringVehicleEi
mov al, byte ptr ds:[unk_969164]
test al, al
je short loc_64db88
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_64db88
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_64db88
or dword ptr [eax + 040h], 0800000h
mov eax, dword ptr [esi + 018h]
or dword ptr [eax + 040h], 040000h
mov esi, dword ptr [esi + 018h]
and byte ptr [esi + 042Ah], 0DFh
loc_64db88:
mov al, 1
pop edi
pop esi
add esp, 0Ch
ret 4
loc_64db92:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne short loc_64dba5
mov eax, dword ptr [esp + 018h]
push eax
mov ecx, esi
call near ptr sub_64b2d0
loc_64dba5:
mov edi, dword ptr [esi + 018h]
cmp dword ptr [edi + 0594h], 0Ah
jne near ptr loc_64dc36
mov esi, dword ptr [esi + 0Ch]
test esi, esi
je short loc_64dc36
test byte ptr [esi + 02Eh], 1
je short loc_64dc36
mov ax, word ptr [esi + 02Ch]
cmp ax, 0167h
je short loc_64dbde
cmp ax, 0168h
je short loc_64dbde
cmp ax, 0169h
je short loc_64dbde
cmp ax, 016Ah
jne short loc_64dc36
loc_64dbde:
fld dword ptr [esi + 020h]
fld dword ptr ds:[unk_8d2ed4]
fmul dword ptr ds:[unk_858f10]
fcompp
fnstsw ax
test ah, 5
jp short loc_64dc36
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov eax, dword ptr [edi + 014h]
fmul dword ptr [edi + 08Ch]
add eax, 010h
push eax
push ecx
fmul dword ptr ds:[unk_8d2ed0]
lea ecx, [esp + 010h]
fstp dword ptr [esp]
push ecx
call near ptr CVector__Scale
mov ecx, dword ptr [eax]
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov ecx, edi
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
loc_64dc36:
pop edi
xor al, al
pop esi
add esp, 0Ch
ret 4
.text ends
end
