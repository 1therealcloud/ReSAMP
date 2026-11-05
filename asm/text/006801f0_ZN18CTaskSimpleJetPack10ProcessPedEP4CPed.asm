.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c4KillEv:near
extern _ZN18CTaskSimpleJetPack12ProcessAnimsEP4CPed:near
extern _ZN18CTaskSimpleJetPack13ProcessThrustEP4CPed:near
extern _ZN18CTaskSimpleJetPack19ProcessControlInputEP10CPlayerPed:near
extern _ZN4CPed31RemoveWeaponWhenEnteringVehicleEi:near
extern _ZN4CPed31ReplaceWeaponWhenExitingVehicleEv:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZNK4CPed8IsPlayerEv:near
extern _rand:near
extern fOne:byte
extern unk_858b1c:byte
extern unk_858b3c:byte
extern unk_858c54:byte
extern unk_858c7c:byte
extern unk_859024:byte
extern unk_870640:byte
extern unk_8d2f50:byte
public _ZN18CTaskSimpleJetPack10ProcessPedEP4CPed
public loc_68021c
public loc_68022b
public loc_68023a
public loc_680243
public loc_68025f
public loc_680263
public loc_6802b8
public loc_6802be
public loc_6802da
public loc_6802f1
public loc_680306
public loc_680354
public loc_680367
public loc_680386
public loc_68038d
.text segment byte public use32 'CODE'
_ZN18CTaskSimpleJetPack10ProcessPedEP4CPed:
push ecx
push ebx
push esi
mov esi, ecx
mov al, byte ptr [esi + 8]
xor ebx, ebx
db 03Ah,0C3h ; cmp al, bl
mov al, byte ptr [esi + 0Ch]
push edi
je short loc_680243
db 03Ah,0C3h ; cmp al, bl
je short loc_68021c
mov edi, dword ptr [esp + 014h]
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_68021c
mov ecx, edi
call near ptr _ZN4CPed31ReplaceWeaponWhenExitingVehicleEv
loc_68021c:
mov ecx, dword ptr [esi + 064h]
cmp ecx, ebx
je short loc_68022b
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi + 064h], ebx
loc_68022b:
mov ecx, dword ptr [esi + 068h]
cmp ecx, ebx
je short loc_68023a
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi + 068h], ebx
loc_68023a:
pop edi
pop esi
mov al, 1
pop ebx
pop ecx
ret 4
loc_680243:
db 03Ah,0C3h ; cmp al, bl
mov edi, dword ptr [esp + 014h]
jne short loc_680263
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_68025f
push 1
mov ecx, edi
call near ptr _ZN4CPed31RemoveWeaponWhenEnteringVehicleEi
loc_68025f:
mov byte ptr [esi + 0Ch], 1
loc_680263:
mov eax, dword ptr [edi + 0478h]
or eax, 0100h
push edi
mov ecx, esi
mov dword ptr [edi + 0478h], eax
call near ptr _ZN18CTaskSimpleJetPack12ProcessAnimsEP4CPed
test al, al
je near ptr loc_68038d
fld dword ptr [edi + 0540h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp near ptr loc_680354
mov byte ptr [esi + 0Dh], bl
mov byte ptr [esi + 0Eh], bl
mov dword ptr [esi + 014h], ebx
call near ptr _rand
fld dword ptr [esi + 010h]
test al, 1
je short loc_6802b8
fadd dword ptr ds:[fOne]
jmp short loc_6802be
loc_6802b8:
fsub dword ptr ds:[fOne]
loc_6802be:
fstp dword ptr [esi + 010h]
fld dword ptr [esi + 010h]
fcomp dword ptr ds:[unk_858b3c]
fnstsw ax
test ah, 041h
jne short loc_6802da
mov dword ptr [esi + 010h], 040400000h
jmp short loc_6802f1
loc_6802da:
fld dword ptr [esi + 010h]
fcomp dword ptr ds:[unk_859024]
fnstsw ax
test ah, 5
jp short loc_6802f1
mov dword ptr [esi + 010h], 0C0400000h
loc_6802f1:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fild dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
test eax, eax
jge short loc_680306
fadd dword ptr ds:[unk_858c54]
loc_680306:
fmul dword ptr ds:[unk_870640]
fstp dword ptr [esp + 0Ch]
call near ptr _rand
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
mov eax, dword ptr [edi + 0480h]
cmp eax, ebx
fmul dword ptr ds:[unk_858c7c]
fld dword ptr [esp + 0Ch]
fsin
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_8d2f50]
fmul st(0), st(1)
fadd dword ptr [edi + 055Ch]
fstp dword ptr [edi + 055Ch]
fstp st(0)
je short loc_680367
mov dword ptr [eax + 014h], ebx
jmp short loc_680367
loc_680354:
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_680367
push edi
mov ecx, esi
call near ptr _ZN18CTaskSimpleJetPack19ProcessControlInputEP10CPlayerPed
loc_680367:
push edi
mov ecx, esi
call near ptr _ZN18CTaskSimpleJetPack13ProcessThrustEP4CPed
cmp byte ptr [esi + 0Eh], bl
jg short loc_680386
fld dword ptr [esi + 010h]
fabs
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
jne short loc_68038d
loc_680386:
and dword ptr [edi + 046Ch], 0FFFFFFFEh
loc_68038d:
pop edi
pop esi
xor al, al
pop ebx
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
