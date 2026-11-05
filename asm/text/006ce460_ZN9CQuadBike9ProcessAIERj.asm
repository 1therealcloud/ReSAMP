.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Add:near
extern CVector__Magnitude:near
extern CVector__Scale:near
extern _ZN10CPlayerPed16GetPadFromPlayerEv:near
extern _ZN11CAutomobile9ProcessAIERj:near
extern _ZN17CVehicleRecording9bUseCarAIE:byte
extern _ZN4CPad13GetAccelerateEv:near
extern _ZN4CPad20GetSteeringLeftRightEv:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CCamera20m_bUseMouse3rdPersonE:byte
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CEntity15PruneReferencesEv:near
extern _ZN8CVehicle18DoDriveByShootingsEv:near
extern _ZN9CPhysical14ApplyTurnForceE7CVectorS0_:near
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
extern _ZNK4CPed8IsPlayerEv:near
extern __CIpow:near
extern _max:near
extern _max_0:near
extern dotProduct:near
extern fOne:byte
extern fZero:byte
extern g_blendDistInv_:byte
extern unk_858b1c:byte
extern unk_858b88:byte
extern unk_8595ec:byte
extern unk_871acc:byte
extern unk_871ad0:byte
extern unk_871ad4:byte
extern unk_969152:byte
extern unk_b73424:byte
public _ZN9CQuadBike9ProcessAIERj
public loc_6ce483
public loc_6ce4b2
public loc_6ce5a1
public loc_6ce608
public loc_6ce643
public loc_6ce64a
public loc_6ce661
public loc_6ce6cc
public loc_6ce71f
public loc_6ce751
public loc_6ce758
public loc_6ce76f
public loc_6ce7d7
public loc_6ce7d9
public loc_6ce886
public loc_6ce8c4
public loc_6ce8f2
public loc_6ce8f4
public loc_6ce95f
public loc_6ce9a0
public loc_6ce9ca
public loc_6ce9cc
public loc_6cea32
public loc_6cea39
public loc_6ceaac
public loc_6ceac3
.text segment byte public use32 'CODE'
_ZN9CQuadBike9ProcessAIERj:
sub esp, 01Ch
push ebx
push ebp
push esi
mov esi, ecx
test byte ptr [esi + 036h], 0F8h
push edi
je short loc_6ce483
mov eax, dword ptr [esp + 030h]
push eax
call near ptr _ZN11CAutomobile9ProcessAIERj
pop edi
pop esi
pop ebp
pop ebx
add esp, 01Ch
ret 4
loc_6ce483:
call near ptr _ZN7CEntity11GetColModelEv
mov dl, byte ptr [esi + 03DBh]
mov al, byte ptr [esi + 0424h]
and dl, 0FCh
test al, al
mov byte ptr [esi + 03DBh], dl
jl short loc_6ce4b2
movsx ecx, al
mov al, byte ptr [ecx + _ZN17CVehicleRecording9bUseCarAIE]
test al, al
je near ptr loc_6ceac3
loc_6ce4b2:
mov edx, dword ptr [esi + 0384h]
add edx, 014h
mov ecx, dword ptr [edx]
lea eax, [esi + 0A4h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx + 4]
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [esi + 0460h]
mov edx, dword ptr [edx + 8]
xor edi, edi
cmp ecx, edi
mov dword ptr [eax + 8], edx
je near ptr loc_6ceac3
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_6ceac3
mov ecx, esi
call near ptr _ZN7CEntity15PruneReferencesEv
mov eax, dword ptr [esi + 0460h]
mov eax, dword ptr [eax + 047Ch]
push 0329h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne near ptr loc_6ceaac
mov ecx, dword ptr [esi + 0460h]
mov eax, dword ptr [ecx + 047Ch]
push 0337h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne near ptr loc_6ceaac
mov edx, dword ptr [esi + 0460h]
mov eax, dword ptr [edx + 047Ch]
push 0339h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne near ptr loc_6ceaac
mov ecx, dword ptr [esi + 0460h]
cmp dword ptr [ecx + 0530h], 03Fh
je near ptr loc_6ceaac
cmp ecx, edi
mov dword ptr [esp + 010h], edi
je short loc_6ce5a1
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_6ce5a1
mov ecx, dword ptr [esi + 0460h]
mov eax, dword ptr [esi]
xor edx, edx
mov dl, byte ptr [ecx + 0598h]
mov ecx, esi
push edx
call dword ptr [eax + 060h]
mov ecx, dword ptr [esi + 0460h]
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
mov dword ptr [esp + 010h], eax
loc_6ce5a1:
mov ebx, dword ptr [esi + 014h]
lea eax, [esi + 050h]
push ebx
push eax
mov dword ptr [esp + 038h], 0
call near ptr dotProduct
fld dword ptr [esi + 099Ch]
fcomp dword ptr ds:[fZero]
add esp, 8
fnstsw ax
test ah, 5
jp near ptr loc_6ce6cc
mov ebp, dword ptr [esi + 0988h]
fcom dword ptr [ebp + 0Ch]
fnstsw ax
test ah, 5
jp near ptr loc_6ce6cc
mov al, byte ptr [esi + 0960h]
fstp st(0)
test al, al
jne short loc_6ce608
fld dword ptr [esi + 090h]
fmul dword ptr [esi + 099Ch]
fmul dword ptr ds:[unk_871acc]
fstp dword ptr [esp + 030h]
jmp short loc_6ce661
loc_6ce608:
fld dword ptr [esi + 04A0h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6ce661
test byte ptr [esi + 0428h], 020h
jne short loc_6ce661
lea edi, [esi + 044h]
mov ecx, edi
call near ptr CVector__Magnitude
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
jne short loc_6ce643
fld dword ptr ds:[unk_858b1c]
jmp short loc_6ce64a
loc_6ce643:
mov ecx, edi
call near ptr CVector__Magnitude
loc_6ce64a:
fld dword ptr [ebp + 010h]
fmul dword ptr [esi + 090h]
fmul dword ptr [esi + 099Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 030h]
fstp st(0)
loc_6ce661:
lea eax, [ebx + 010h]
push eax
lea eax, [esi + 0A4h]
push eax
lea ecx, [esp + 01Ch]
push ecx
call near ptr CVector__Add
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esp + 03Ch]
add esp, 0Ch
add ebx, 020h
push ebx
push ecx
fchs
lea edx, [esp + 028h]
fstp dword ptr [esp]
push edx
mov edi, eax
call near ptr CVector__Scale
mov edx, dword ptr [edi]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [edi + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [edi + 8]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
jmp near ptr loc_6ce7d9
loc_6ce6cc:
fld dword ptr [esi + 099Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_6ce7d7
mov ebp, dword ptr [esi + 0988h]
fld dword ptr [ebp + 4]
fchs
fxch st(1)
fcompp
fnstsw ax
test ah, 041h
jne near ptr loc_6ce7d9
mov al, byte ptr [esi + 0960h]
test al, al
jne short loc_6ce71f
fld dword ptr [esi + 090h]
fmul dword ptr [esi + 099Ch]
fmul dword ptr ds:[unk_871acc]
fstp dword ptr [esp + 030h]
jmp short loc_6ce76f
loc_6ce71f:
fld dword ptr [esi + 04A0h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6ce76f
lea edi, [esi + 044h]
mov ecx, edi
call near ptr CVector__Magnitude
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
jne short loc_6ce751
fld dword ptr ds:[unk_858b1c]
jmp short loc_6ce758
loc_6ce751:
mov ecx, edi
call near ptr CVector__Magnitude
loc_6ce758:
fld dword ptr [ebp + 8]
fmul dword ptr [esi + 090h]
fmul dword ptr [esi + 099Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 030h]
fstp st(0)
loc_6ce76f:
lea ecx, [ebx + 010h]
push ecx
lea eax, [esi + 0A4h]
push eax
lea edx, [esp + 028h]
push edx
call near ptr CVector__Add
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esp + 03Ch]
add esp, 0Ch
add ebx, 020h
push ebx
push ecx
fchs
mov edi, eax
fstp dword ptr [esp]
lea eax, [esp + 01Ch]
push eax
call near ptr CVector__Scale
mov edx, dword ptr [edi]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [edi + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [edi + 8]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
jmp short loc_6ce7d9
loc_6ce7d7:
fstp st(0)
loc_6ce7d9:
mov ecx, dword ptr [esi + 07D4h]
mov eax, 03F800000h
cmp ecx, eax
jne near ptr loc_6cea39
cmp dword ptr [esi + 07D8h], eax
jne near ptr loc_6cea39
cmp dword ptr [esi + 07DCh], eax
jne near ptr loc_6cea39
cmp dword ptr [esi + 07E0h], eax
jne near ptr loc_6cea39
mov edi, dword ptr [esp + 010h]
test edi, edi
je near ptr loc_6cea39
mov ecx, edi
call near ptr _ZN4CPad20GetSteeringLeftRightEv
movsx ecx, ax
mov al, byte ptr ds:[_ZN7CCamera20m_bUseMouse3rdPersonE]
test al, al
mov dword ptr [esp + 030h], ecx
fild dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 030h]
je short loc_6ce886
fld dword ptr [esp + 030h]
fabs
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 5
jp short loc_6ce886
fld dword ptr ds:[unk_b73424]
push ecx
fmul dword ptr ds:[unk_871ad4]
fstp dword ptr [esp]
push 0BFC00000h
call near ptr _max_0
fstp dword ptr [esp + 4]
add esp, 4
push 03FC00000h
call near ptr _max
fstp dword ptr [esp + 038h]
add esp, 8
loc_6ce886:
test byte ptr [esi + 0428h], 020h
je near ptr loc_6ce95f
mov ebx, dword ptr [esi + 014h]
lea edx, [ebx + 020h]
push edx
lea eax, [esi + 050h]
push eax
call near ptr dotProduct
fcom dword ptr ds:[unk_871ad0]
add esp, 8
fnstsw ax
test ah, 5
jp short loc_6ce8c4
fld dword ptr [esp + 030h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_6ce8f2
loc_6ce8c4:
fld dword ptr ds:[unk_871ad0]
fchs
fxch st(1)
fcompp
fnstsw ax
test ah, 041h
jne near ptr loc_6cea39
fld dword ptr [esp + 030h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_6cea39
jmp short loc_6ce8f4
loc_6ce8f2:
fstp st(0)
loc_6ce8f4:
lea eax, [ebx + 010h]
push eax
lea eax, [esi + 0A4h]
push eax
lea ecx, [esp + 028h]
push ecx
call near ptr CVector__Add
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 090h]
add esp, 0Ch
push ebx
push ecx
fmul dword ptr ds:[unk_871acc]
lea edx, [esp + 01Ch]
mov edi, eax
fmul dword ptr [esp + 038h]
fstp dword ptr [esp]
push edx
call near ptr CVector__Scale
mov edx, dword ptr [edi]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [edi + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [edi + 8]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
jmp near ptr loc_6cea32
loc_6ce95f:
mov ecx, edi
call near ptr _ZN4CPad13GetAccelerateEv
test ax, ax
jne near ptr loc_6cea39
mov ebx, dword ptr [esi + 014h]
lea ecx, [ebx + 010h]
push ecx
lea eax, [esi + 050h]
push eax
call near ptr dotProduct
fcom dword ptr ds:[unk_871ad0]
add esp, 8
fnstsw ax
test ah, 5
jp short loc_6ce9a0
fld dword ptr [esp + 030h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_6ce9ca
loc_6ce9a0:
fld dword ptr ds:[unk_871ad0]
fchs
fxch st(1)
fcompp
fnstsw ax
test ah, 041h
jne near ptr loc_6cea39
fld dword ptr [esp + 030h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6cea39
jmp short loc_6ce9cc
loc_6ce9ca:
fstp st(0)
loc_6ce9cc:
lea edx, [ebx + 020h]
push edx
lea eax, [esi + 0A4h]
push eax
lea eax, [esp + 028h]
push eax
call near ptr CVector__Add
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 090h]
add esp, 0Ch
push ebx
push ecx
fmul dword ptr ds:[unk_871acc]
lea ecx, [esp + 01Ch]
mov edi, eax
fmul dword ptr [esp + 038h]
fstp dword ptr [esp]
push ecx
call near ptr CVector__Scale
mov ecx, dword ptr [edi]
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [edi + 4]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [edi + 8]
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr [eax]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
loc_6cea32:
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
loc_6cea39:
mov edi, dword ptr [esi + 0988h]
fld dword ptr [edi + 01Ch]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
mov ecx, dword ptr [esi + 0384h]
fld st(0)
fmul dword ptr [esi + 0994h]
fld dword ptr [edi + 018h]
fmul dword ptr [esi + 0494h]
fld dword ptr [ecx + 0A0h]
mov ecx, esi
fmul dword ptr ds:[unk_8595ec]
fdivp st(1), st(0)
fld dword ptr ds:[fOne]
fsub st(0), st(3)
fmulp st(1), st(0)
fsubp st(1), st(0)
fstp dword ptr [esi + 0994h]
fstp st(0)
call near ptr _ZN8CVehicle18DoDriveByShootingsEv
mov al, byte ptr ds:[unk_969152]
test al, al
je short loc_6ceac3
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 0114h]
xor al, al
pop edi
pop esi
pop ebp
pop ebx
add esp, 01Ch
ret 4
loc_6ceaac:
or byte ptr [esi + 0428h], 020h
mov dword ptr [esi + 04A0h], 03F800000h
mov dword ptr [esi + 049Ch], edi
loc_6ceac3:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 01Ch
ret 4
db 090h
.text ends
end
