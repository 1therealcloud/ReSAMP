.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern _Z13FindPlayerPedi:near
extern _Z24RwCameraSetNearClipPlaneP8RwCameraf:near
extern _ZN14CWeaponEffects10MarkTargetEi7CVectorhhhhfh:near
extern _ZN4CPad20SniperModeLookUpDownEv:near
extern _ZN4CPad23SniperModeLookLeftRightEv:near
extern _ZN4CPad6GetPadEi:near
extern _ZN4CPed15GetBonePositionER5RwV3djb:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb:near
extern _ZN7CCamera20m_bUseMouse3rdPersonE:byte
extern _ZN7CCamera20m_fMouseAccelHorzntlE:byte
extern _ZN7CCamera21m_fMouseAccelVerticalE:byte
extern _ZN7CEntity13UpdateRpHAnimEv:near
extern _ZN7CEntity13UpdateRwFrameEv:near
extern _ZN7CWeapon31PickTargetForHeatSeekingMissileE7CVectorS0_fP7CEntitybS2_:near
extern _ZN8CGeneral11GetATanOfXYEff:near
extern _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag:near
extern _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag:near
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern sub_509c50:near
extern sub_509ce0:near
extern unk_858b1c:byte
extern unk_858b90:byte
extern unk_858fc4:byte
extern unk_858fe4:byte
extern unk_859024:byte
extern unk_859b50:byte
extern unk_85a5c4:byte
extern unk_8630f4:byte
extern unk_8630f8:byte
extern unk_8630fc:byte
extern unk_863100:byte
extern unk_8ccc9c:byte
extern unk_b6f980:byte
extern unk_b6fff8:byte
extern unk_b6fffc:byte
extern unk_b70000:byte
extern unk_b73424:byte
extern unk_b73428:byte
extern unk_c8a83c:byte
extern unk_c8a84c:byte
extern unk_c8a84d:byte
extern unk_c8a84e:byte
extern unk_c8a85c:byte
public _ZN4CCam14Process_RocketERK7CVectorfffb
public loc_511b9e
public loc_511bc6
public loc_511be9
public loc_511c05
public loc_511c0d
public loc_511d25
public loc_511d3e
public loc_511d94
public loc_511dd4
public loc_511e14
public loc_511e31
public loc_511eef
public loc_511fb4
public loc_511fc0
public loc_511fc3
public loc_51201f
public loc_51202a
public loc_512032
public loc_51203e
public loc_51204a
public loc_51205f
public loc_512062
public loc_512093
public loc_5120cb
public loc_5120e1
public loc_5120e7
.text segment byte public use32 'CODE'
_ZN4CCam14Process_RocketERK7CVectorfffb:
sub esp, 028h
push ebx
push ebp
push esi
mov esi, ecx
mov edx, dword ptr [esi + 021Ch]
mov al, byte ptr [edx + 036h]
and al, 7
cmp al, 3
push edi
jne near ptr loc_5120e7
mov al, byte ptr [esi + 0Ah]
test al, al
mov dword ptr [esi + 0B4h], 0428C0000h
je short loc_511be9
mov al, byte ptr ds:[_ZN7CCamera20m_bUseMouse3rdPersonE]
test al, al
je short loc_511b9e
mov eax, dword ptr [edx + 071Ch]
test eax, eax
jne short loc_511b9e
mov ecx, dword ptr [esi + 0BCh]
mov dword ptr [esi + 0A8h], ecx
jmp short loc_511bc6
loc_511b9e:
fld dword ptr [edx + 0558h]
mov dword ptr [esi + 0ACh], 0
fsub dword ptr ds:[unk_858fe4]
fstp dword ptr [esi + 0BCh]
mov eax, dword ptr [esi + 0BCh]
mov dword ptr [esi + 0A8h], eax
loc_511bc6:
mov byte ptr [esi + 0Ah], 0
mov byte ptr ds:[unk_b70000], 0
mov dword ptr ds:[unk_b6fffc], 0
mov dword ptr ds:[unk_b6fff8], 0
mov byte ptr [esi + 3], 1
loc_511be9:
mov eax, dword ptr [edx + 018h]
test eax, eax
je short loc_511c0d
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [edx + 014h]
add eax, 010h
test ecx, ecx
push eax
je short loc_511c05
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
jmp short loc_511c0d
loc_511c05:
lea ecx, [edx + 4]
call near ptr _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag
loc_511c0d:
mov ecx, dword ptr [esi + 021Ch]
call near ptr _ZN7CEntity13UpdateRwFrameEv
mov ecx, dword ptr [esi + 021Ch]
call near ptr _ZN7CEntity13UpdateRpHAnimEv
push 1
push 5
lea ecx, [esp + 034h]
push ecx
mov ecx, dword ptr [esi + 021Ch]
call near ptr _ZN4CPed15GetBonePositionER5RwV3djb
mov edx, dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 030h]
lea eax, [esi + 019Ch]
mov dword ptr [esp + 028h], eax
mov dword ptr [eax], edx
mov edx, dword ptr [esp + 034h]
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], edx
fld dword ptr [esi + 01A4h]
fadd dword ptr ds:[unk_858b1c]
push 0
fstp dword ptr [esi + 01A4h]
call near ptr _ZN4CPad6GetPadEi
mov eax, dword ptr ds:[unk_b73424]
mov ecx, dword ptr ds:[unk_b73428]
mov dword ptr [esp + 020h], eax
fld dword ptr [esp + 020h]
fcomp dword ptr ds:[fZero]
add esp, 4
mov dword ptr [esp + 020h], ecx
fnstsw ax
test ah, 044h
jp near ptr loc_511dd4
fld dword ptr [esp + 020h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_511dd4
mov edx, dword ptr [esi + 021Ch]
push edx
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad23SniperModeLookLeftRightEv
mov ecx, dword ptr [esi + 021Ch]
movsx eax, ax
neg eax
mov dword ptr [esp + 01Ch], eax
push ecx
fild dword ptr [esp + 020h]
push 0
fstp dword ptr [esp + 020h]
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad20SniperModeLookUpDownEv
movsx edx, ax
mov dword ptr [esp + 01Ch], edx
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], 03F800000h
fstp dword ptr [esp + 010h]
fld dword ptr ds:[fOne]
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_511d25
fstp st(0)
fld dword ptr ds:[fMinusOne]
loc_511d25:
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_511d3e
mov dword ptr [esp + 01Ch], 0BF800000h
loc_511d3e:
fld dword ptr [esi + 0B4h]
fmul dword ptr ds:[unk_85a5c4]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858fc4]
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_863100]
fmulp st(1), st(0)
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmulp st(1), st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
fmul dword ptr ds:[unk_8630fc]
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_859b50]
fmulp st(1), st(0)
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esp + 01Ch]
loc_511d94:
fxch st(1)
mov ecx, esi
fadd dword ptr [esi + 0BCh]
fstp dword ptr [esi + 0BCh]
fadd dword ptr [esi + 0ACh]
fstp dword ptr [esi + 0ACh]
call near ptr sub_509c50
fld dword ptr [esi + 0ACh]
fcomp dword ptr ds:[unk_8630f8]
fnstsw ax
test ah, 041h
jne short loc_511e14
mov dword ptr [esi + 0ACh], 03F860A92h
jmp short loc_511e31
loc_511dd4:
fld dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_859024]
fld dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858b90]
fstp dword ptr [esp + 010h]
fld dword ptr [esi + 0B4h]
fmul dword ptr ds:[unk_85a5c4]
fst dword ptr [esp + 014h]
fmul dword ptr ds:[_ZN7CCamera20m_fMouseAccelHorzntlE]
fmulp st(1), st(0)
fld dword ptr [esp + 014h]
fmul dword ptr ds:[_ZN7CCamera21m_fMouseAccelVerticalE]
fmul dword ptr [esp + 010h]
jmp short loc_511d94
loc_511e14:
fld dword ptr [esi + 0ACh]
fcomp dword ptr ds:[unk_8630f4]
fnstsw ax
test ah, 5
jp short loc_511e31
mov dword ptr [esi + 0ACh], 0BFC7F1E7h
loc_511e31:
fld dword ptr [esi + 0ACh]
lea ebx, [esi + 0190h]
fcos
mov eax, ebx
fld dword ptr [esi + 0BCh]
fcos
fmul st(0), st(1)
fchs
fstp dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 01Ch]
fld dword ptr [esi + 0BCh]
mov dword ptr [eax], ecx
fsin
fmul st(0), st(1)
fchs
fstp dword ptr [esp + 020h]
mov edx, dword ptr [esp + 020h]
mov dword ptr [eax + 4], edx
fstp st(0)
fld dword ptr [esi + 0ACh]
fsin
fstp dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 024h]
mov dword ptr [eax + 8], ecx
mov ecx, esi
call near ptr sub_509ce0
mov edx, dword ptr [esi + 0194h]
mov eax, dword ptr [ebx]
push edx
push eax
call near ptr _ZN8CGeneral11GetATanOfXYEff
fsub dword ptr ds:[unk_858fe4]
mov ecx, dword ptr ds:[unk_b6f980]
mov al, byte ptr [esp + 054h]
fld st(0)
add esp, 8
test al, al
fstp dword ptr [ecx + 0558h]
mov edx, dword ptr ds:[unk_b6f980]
fstp dword ptr [edx + 055Ch]
je near ptr loc_5120e7
push -1
call near ptr _Z13FindPlayerPedi
mov edi, eax
mov ebp, dword ptr [edi + 0480h]
mov eax, dword ptr [ebp + 094h]
add esp, 4
test eax, eax
jne short loc_511eef
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ebp + 094h], eax
loc_511eef:
mov ecx, dword ptr [ebp + 098h]
mov eax, dword ptr [ebx]
push ecx
mov ecx, dword ptr [ebx + 4]
push 0
push edi
push 03F99999Ah
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [ebx + 8]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 044h]
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
call near ptr _ZN7CWeapon31PickTargetForHeatSeekingMissileE7CVectorS0_fP7CEntitybS2_
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov esi, eax
add esp, 028h
test esi, esi
je near ptr loc_51201f
mov eax, dword ptr [ebp + 0A0h]
mov edx, eax
and edx, 07FFFFFFFh
cmp edx, 1
sbb edx, edx
neg edx
mov ebx, ecx
sub ebx, edx
cmp ebx, 03E8h
jbe near ptr loc_51201f
mov edx, 1
cmp edx, ecx
sbb ecx, ecx
neg ecx
xor ecx, eax
and ecx, 07FFFFFFFh
xor ecx, eax
mov dword ptr [ebp + 0A0h], ecx
mov al, byte ptr [esi + 01Ch]
mov ecx, dword ptr [edi + 01Ch]
mov bl, byte ptr [edi + 01Ch]
and al, dl
mov byte ptr [esp + 04Ch], al
mov eax, 0FFFFFFFEh
and ecx, eax
mov dword ptr [edi + 01Ch], ecx
and bl, dl
mov edx, dword ptr [esi + 01Ch]
and edx, eax
mov eax, dword ptr [esi + 014h]
test eax, eax
mov dword ptr [esi + 01Ch], edx
lea ecx, [eax + 030h]
jne short loc_511fb4
lea ecx, [esi + 4]
loc_511fb4:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_511fc0
add eax, 030h
jmp short loc_511fc3
loc_511fc0:
lea eax, [edi + 4]
loc_511fc3:
push 0
push 1
push 0
push 1
push 0
push 1
push 1
push ecx
push eax
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
mov ecx, dword ptr [edi + 01Ch]
xor ebx, ecx
and ebx, 1
xor ecx, ebx
mov dword ptr [edi + 01Ch], ecx
mov ebx, dword ptr [esi + 01Ch]
xor ecx, ecx
mov cl, byte ptr [esp + 070h]
mov edx, ebx
add esp, 024h
xor ecx, ebx
and ecx, 1
xor edx, ecx
mov dword ptr [esi + 01Ch], edx
mov ecx, dword ptr [ebp + 0A0h]
movzx edx, al
and ecx, 07FFFFFFFh
shl edx, 01Fh
or edx, ecx
mov dword ptr [ebp + 0A0h], edx
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
jmp short loc_51202a
loc_51201f:
mov eax, dword ptr [ebp + 0A0h]
shr eax, 01Fh
and al, 1
loc_51202a:
test al, al
jne short loc_512032
xor esi, esi
jmp short loc_51203e
loc_512032:
test esi, esi
je short loc_51203e
cmp esi, dword ptr [ebp + 098h]
je short loc_51204a
loc_51203e:
mov dword ptr [ebp + 094h], ecx
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
loc_51204a:
test esi, esi
mov ebx, 0FFh
je short loc_512093
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_51205f
add eax, 030h
jmp short loc_512062
loc_51205f:
lea eax, [esi + 4]
loc_512062:
mov ecx, dword ptr [eax]
push 1
push 03FA66666h
push 064h
push ebx
push ebx
push ebx
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
push 0
mov dword ptr [edx + 8], eax
call near ptr _ZN14CWeaponEffects10MarkTargetEi7CVectorhhhhfh
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add esp, 028h
loc_512093:
sub ecx, dword ptr [ebp + 094h]
cmp ecx, 05DCh
mov dword ptr ds:[unk_c8a83c], 0
mov byte ptr ds:[unk_c8a84c], bl
jbe short loc_5120cb
mov byte ptr ds:[unk_c8a84d], 0
mov byte ptr ds:[unk_c8a84e], 0
mov dword ptr ds:[unk_c8a85c], 03F800000h
jmp short loc_5120e1
loc_5120cb:
mov byte ptr ds:[unk_c8a84d], bl
mov byte ptr ds:[unk_c8a84e], bl
mov dword ptr ds:[unk_c8a85c], 0
loc_5120e1:
mov dword ptr [ebp + 098h], esi
loc_5120e7:
mov ecx, dword ptr ds:[unk_8ccc9c]
mov edx, dword ptr ds:[Camera]
push ecx
push edx
call near ptr _Z24RwCameraSetNearClipPlaneP8RwCameraf
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 028h
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
