.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
extern _ZN6CWorld22TestSphereAgainstWorldE7CVectorfP7CEntitybbbbbb:near
extern _ZNK12CTaskManager13GetActiveTaskEv:near
extern _ZNK12CTaskManager21GetSimplestActiveTaskEv:near
extern _ZNK16CPedIntelligence11GetTaskSwimEv:near
extern _ZNK16CPedIntelligence14GetTaskJetPackEv:near
extern fOne:byte
extern unk_86c6a0:byte
public _ZN20CPedGeometryAnalyser7IsInAirERK4CPed
public loc_5f1d20
public loc_5f1d58
public loc_5f1d65
public loc_5f1d82
public loc_5f1d85
public loc_5f1e11
public loc_5f1e1e
.text segment byte public use32 'CODE'
_ZN20CPedGeometryAnalyser7IsInAirERK4CPed:
sub esp, 040h
push ebx
push esi
mov esi, dword ptr [esp + 04Ch]
mov eax, dword ptr [esi + 046Ch]
test ah, 1
jne near ptr loc_5f1e1e
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
test eax, eax
je short loc_5f1d20
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence11GetTaskSwimEv
test eax, eax
jne near ptr loc_5f1e1e
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence14GetTaskJetPackEv
test eax, eax
jne near ptr loc_5f1e1e
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0FEh
je near ptr loc_5f1e1e
loc_5f1d20:
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
mov byte ptr [esp + 04Ch], 0
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
test eax, eax
je short loc_5f1d58
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0D3h
jne short loc_5f1d58
mov byte ptr [esp + 04Ch], 1
loc_5f1d58:
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_5f1d65
lea eax, [esi + 4]
loc_5f1d65:
test ecx, ecx
mov edx, dword ptr [eax]
mov dword ptr [esp + 010h], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 014h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 018h], eax
je short loc_5f1d82
add ecx, 030h
jmp short loc_5f1d85
loc_5f1d82:
lea ecx, [esi + 4]
loc_5f1d85:
fld dword ptr [ecx + 8]
push 0
fsub dword ptr ds:[unk_86c6a0]
push 0
push 0
push 1
push 0
fstp dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 01Ch]
push 1
push 1
lea ecx, [esp + 028h]
push ecx
lea edx, [esp + 03Ch]
push edx
push eax
lea ecx, [esp + 038h]
push ecx
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
mov bl, al
add esp, 02Ch
test bl, bl
jne short loc_5f1e11
mov al, byte ptr [esp + 04Ch]
test al, al
jne short loc_5f1e11
fld dword ptr [esp + 018h]
mov eax, dword ptr [esp + 010h]
fsub dword ptr ds:[fOne]
mov ecx, dword ptr [esp + 014h]
push 0
push 0
push 0
fstp dword ptr [esp + 024h]
push 0
push 0
push 1
push esi
push 03E19999Ah
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 044h]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
call near ptr _ZN6CWorld22TestSphereAgainstWorldE7CVectorfP7CEntitybbbbbb
add esp, 02Ch
test eax, eax
je short loc_5f1e11
mov bl, 1
loc_5f1e11:
xor eax, eax
test bl, bl
sete al
pop esi
pop ebx
add esp, 040h
ret
loc_5f1e1e:
pop esi
xor al, al
pop ebx
add esp, 040h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
