.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCamera__GetZoomFactor:near
extern TheCamera:byte
extern _Z13CamShakeNoPosP7CCameraf:near
extern _ZN4CPad14GetCarGunFiredEv:near
extern _ZN4CPad15bInvertLook4PadE:byte
extern _ZN4CPad17GetSteeringUpDownEv:near
extern _ZN4CPad20GetSteeringLeftRightEv:near
extern _ZN5CDraw15ms_fAspectRatioE:byte
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CWeapon14FireInstantHitEP7CEntityP7CVectorS3_S1_S3_S3_bb:near
extern _ZN7CWeaponC2E11eWeaponTypei:near
extern unk_858a48:byte
extern unk_858c20:byte
extern unk_858cac:byte
extern unk_8631d4:byte
extern unk_865030:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_b6f99c:byte
extern unk_b6f9a0:byte
extern unk_b6f9a4:byte
extern unk_b6f9ac:byte
extern unk_b6f9b0:byte
extern unk_b6f9b4:byte
extern unk_b6f9bc:byte
extern unk_b6f9c0:byte
extern unk_b6f9c4:byte
extern unk_b6f9cc:byte
extern unk_b6f9d0:byte
extern unk_b6f9d4:byte
public _ZN16CPlayerCrossHair6UpdateEiP4CPad
public loc_56ecf3
public loc_56ed1c
public loc_56ed37
public loc_56ed4f
public loc_56ed62
public loc_56ed75
public loc_56eef3
public loc_56eef8
public loc_56ef80
public loc_56ef81
.text segment byte public use32 'CODE'
_ZN16CPlayerCrossHair6UpdateEiP4CPad:
sub esp, 05Ch
push esi
mov esi, ecx
cmp byte ptr [esi], 0
je near ptr loc_56ef81
mov eax, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push edi
mov edi, dword ptr [esp + 06Ch]
mov ecx, edi
mov dword ptr [esp + 8], eax
call near ptr _ZN4CPad20GetSteeringLeftRightEv
movsx ecx, ax
mov dword ptr [esp + 06Ch], ecx
fild dword ptr [esp + 06Ch]
fmul dword ptr [esp + 8]
fmul dword ptr ds:[unk_865030]
fadd dword ptr [esi + 4]
fstp dword ptr [esi + 4]
mov al, byte ptr ds:[_ZN4CPad15bInvertLook4PadE]
test al, al
je short loc_56ecf3
mov edx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov ecx, edi
mov dword ptr [esp + 8], edx
call near ptr _ZN4CPad17GetSteeringUpDownEv
movsx eax, ax
mov dword ptr [esp + 06Ch], eax
fild dword ptr [esp + 06Ch]
fmul dword ptr [esp + 8]
fmul dword ptr ds:[unk_865030]
fadd dword ptr [esi + 8]
jmp short loc_56ed1c
loc_56ecf3:
mov ecx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov dword ptr [esp + 8], ecx
mov ecx, edi
call near ptr _ZN4CPad17GetSteeringUpDownEv
movsx edx, ax
mov dword ptr [esp + 06Ch], edx
fild dword ptr [esp + 06Ch]
fmul dword ptr [esp + 8]
fmul dword ptr ds:[unk_865030]
fsubr dword ptr [esi + 8]
loc_56ed1c:
fstp dword ptr [esi + 8]
mov edx, 03F666666h
fld dword ptr [esi + 4]
fcomp dword ptr ds:[unk_858c20]
fnstsw ax
test ah, 041h
jne short loc_56ed37
mov dword ptr [esi + 4], edx
loc_56ed37:
fld dword ptr [esi + 4]
mov ecx, 0BF666666h
fcomp dword ptr ds:[unk_858cac]
fnstsw ax
test ah, 5
jp short loc_56ed4f
mov dword ptr [esi + 4], ecx
loc_56ed4f:
fld dword ptr [esi + 8]
fcomp dword ptr ds:[unk_858c20]
fnstsw ax
test ah, 041h
jne short loc_56ed62
mov dword ptr [esi + 8], edx
loc_56ed62:
fld dword ptr [esi + 8]
fcomp dword ptr ds:[unk_858cac]
fnstsw ax
test ah, 5
jp short loc_56ed75
mov dword ptr [esi + 8], ecx
loc_56ed75:
mov ecx, edi
call near ptr _ZN4CPad14GetCarGunFiredEv
test ax, ax
je near ptr loc_56ef80
push 03E4CCCCDh
push offset TheCamera
call near ptr _Z13CamShakeNoPosP7CCameraf
add esp, 8
mov ecx, offset TheCamera
call near ptr CCamera__GetZoomFactor
fmul dword ptr ds:[unk_8631d4]
mov ecx, offset TheCamera
fptan
fstp st(0)
fdiv dword ptr ds:[_ZN5CDraw15ms_fAspectRatioE]
fmul dword ptr [esi + 8]
fld dword ptr ds:[unk_b6f9bc]
fmul st(0), st(1)
fstp dword ptr [esp + 024h]
fld dword ptr ds:[unk_b6f9c0]
fmul st(0), st(1)
fstp dword ptr [esp + 028h]
fld dword ptr ds:[unk_b6f9c4]
fmul st(0), st(1)
fstp dword ptr [esp + 02Ch]
fstp st(0)
call near ptr CCamera__GetZoomFactor
fmul dword ptr ds:[unk_8631d4]
fld dword ptr [esi + 4]
fld dword ptr ds:[unk_b6f99c]
fmul st(0), st(1)
fstp dword ptr [esp + 018h]
fld dword ptr ds:[unk_b6f9a0]
fmul st(0), st(1)
fstp dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_b6f9a4]
fxch st(1)
fptan
fstp st(0)
fld dword ptr [esp + 018h]
fmul st(0), st(1)
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 01Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 040h]
fxch st(1)
fmul st(0), st(1)
fxch st(1)
fstp st(0)
fld dword ptr ds:[unk_b6f9ac]
fsub dword ptr [esp + 03Ch]
fld dword ptr ds:[unk_b6f9b0]
fsub dword ptr [esp + 040h]
fstp dword ptr [esp + 040h]
fld dword ptr ds:[unk_b6f9b4]
fsub st(0), st(2)
fstp dword ptr [esp + 044h]
fsub dword ptr [esp + 024h]
fstp dword ptr [esp + 018h]
mov eax, dword ptr [esp + 018h]
mov dword ptr [esp + 0Ch], eax
fstp st(0)
fld dword ptr [esp + 040h]
fsub dword ptr [esp + 028h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 044h]
mov ecx, dword ptr [esp + 01Ch]
fsub dword ptr [esp + 02Ch]
mov dword ptr [esp + 010h], ecx
fstp dword ptr [esp + 020h]
mov edx, dword ptr [esp + 020h]
mov dword ptr [esp + 014h], edx
fld dword ptr [esp + 018h]
push 01388h
fmul dword ptr ds:[unk_858a48]
push 01Fh
fld dword ptr [esp + 018h]
lea ecx, [esp + 050h]
fmul dword ptr ds:[unk_858a48]
fld dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858a48]
fstp dword ptr [esp + 01Ch]
fxch st(1)
fadd dword ptr ds:[unk_b6f9cc]
fstp dword ptr [esp + 014h]
fld dword ptr ds:[unk_b6f9d0]
fadd st(0), st(1)
fstp dword ptr [esp + 018h]
fstp st(0)
fld dword ptr ds:[unk_b6f9d4]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
call near ptr _ZN7CWeaponC2E11eWeaponTypei
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_56eef3
add eax, 030h
jmp short loc_56eef8
loc_56eef3:
mov eax, offset unk_b6f02c
loc_56eef8:
mov ecx, dword ptr [eax]
mov esi, dword ptr [esp + 068h]
mov dword ptr [esp + 030h], ecx
imul esi, esi, 0190h
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [esi + _ZN6CWorld7PlayersE]
push ebx
mov dword ptr [esp + 038h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 03Ch], eax
mov eax, dword ptr [ecx + 0470h]
lea esi, [esi + _ZN6CWorld7PlayersE]
push 1
push 1
mov ebx, eax
and eax, 0FDFFFFFFh
mov dword ptr [ecx + 0470h], eax
push 0
lea ecx, [esp + 01Ch]
push ecx
mov ecx, dword ptr [esi]
push 0
lea edx, [esp + 048h]
push edx
lea eax, [esp + 04Ch]
push eax
push ecx
shr ebx, 019h
lea ecx, [esp + 06Ch]
and bl, 1
call near ptr _ZN7CWeapon14FireInstantHitEP7CEntityP7CVectorS3_S1_S3_S3_bb
mov esi, dword ptr [esi]
mov edi, dword ptr [esi + 0470h]
movzx edx, bl
shl edx, 019h
xor edx, edi
and edx, 02000000h
mov eax, edi
xor eax, edx
mov dword ptr [esi + 0470h], eax
pop ebx
loc_56ef80:
pop edi
loc_56ef81:
pop esi
add esp, 05Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
