.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats12GetStatValueEt:near
extern _ZN8CRestart15OverrideHeadingE:byte
extern _ZN8CRestart16OverridePositionE:byte
extern _ZN8CRestart16bOverrideRestartE:byte
extern _ZN8CRestart21HospitalRestartPointsE:byte
extern _ZN8CRestart23HospitalRestartHeadingsE:byte
extern _ZN8CRestart24HospitalRestartWhenToUseE:byte
extern _ZN8CRestart24NumberOfHospitalRestartsE:byte
extern _ZN8CRestart25ExtraHospitalRestartCoorsE:byte
extern _ZN8CRestart26ExtraHospitalRestartRadiusE:byte
extern _ZN8CRestart27ExtraHospitalRestartHeadingE:byte
extern _ZN8CRestart34OverrideRespawnBasePointForMissionE:byte
extern _ZN8CRestart35bOverrideRespawnBasePointForMissionE:byte
extern _ZN9CTheZones20GetLevelFromPositionEPK7CVector:near
extern fZero:byte
extern unk_858b44:byte
extern unk_a4340c:byte
extern unk_a43410:byte
extern unk_a43418:byte
extern unk_a4341c:byte
extern unk_a43430:byte
extern unk_a43434:byte
public _ZN8CRestart31FindClosestHospitalRestartPointE7CVectorPS0_Pf
public loc_460896
public loc_4608c3
public loc_460936
public loc_460960
public loc_4609e4
public loc_4609fd
public loc_460a3e
.text segment byte public use32 'CODE'
_ZN8CRestart31FindClosestHospitalRestartPointE7CVectorPS0_Pf:
mov al, byte ptr ds:[_ZN8CRestart16bOverrideRestartE]
sub esp, 8
push ebx
or ebx, 0FFFFFFFFh
test al, al
je short loc_460896
mov ecx, dword ptr ds:[_ZN8CRestart16OverridePositionE]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [eax], ecx
mov edx, dword ptr ds:[unk_a4340c]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr ds:[unk_a43410]
mov edx, dword ptr [esp + 020h]
mov dword ptr [eax + 8], ecx
fld dword ptr ds:[_ZN8CRestart15OverrideHeadingE]
fstp dword ptr [edx]
mov byte ptr ds:[_ZN8CRestart16bOverrideRestartE], 0
pop ebx
add esp, 8
ret
loc_460896:
mov al, byte ptr ds:[_ZN8CRestart35bOverrideRespawnBasePointForMissionE]
test al, al
je short loc_4608c3
mov eax, dword ptr ds:[_ZN8CRestart34OverrideRespawnBasePointForMissionE]
mov ecx, dword ptr ds:[unk_a43430]
mov edx, dword ptr ds:[unk_a43434]
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 018h], edx
mov byte ptr ds:[_ZN8CRestart35bOverrideRespawnBasePointForMissionE], 0
loc_4608c3:
fld dword ptr ds:[_ZN8CRestart26ExtraHospitalRestartRadiusE]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_460936
fld dword ptr [esp + 010h]
fsub dword ptr ds:[_ZN8CRestart25ExtraHospitalRestartCoorsE]
fld dword ptr [esp + 014h]
fsub dword ptr ds:[unk_a43418]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[_ZN8CRestart26ExtraHospitalRestartRadiusE]
fnstsw ax
test ah, 5
jp short loc_460936
mov ecx, dword ptr ds:[_ZN8CRestart25ExtraHospitalRestartCoorsE]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [eax], ecx
mov edx, dword ptr ds:[unk_a43418]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr ds:[unk_a4341c]
mov edx, dword ptr [esp + 020h]
mov dword ptr [eax + 8], ecx
fld dword ptr ds:[_ZN8CRestart27ExtraHospitalRestartHeadingE]
fstp dword ptr [edx]
pop ebx
add esp, 8
ret
loc_460936:
push ebp
push esi
lea eax, [esp + 018h]
push edi
push eax
call near ptr _ZN9CTheZones20GetLevelFromPositionEPK7CVector
xor ebp, ebp
add esp, 4
cmp word ptr ds:[_ZN8CRestart24NumberOfHospitalRestartsE], bp
mov edi, eax
mov dword ptr [esp + 014h], 04B189680h
jbe near ptr loc_460a3e
nop
loc_460960:
movzx esi, bp
push 0B5h
fild dword ptr [esi*4 + _ZN8CRestart24HospitalRestartWhenToUseE]
fstp dword ptr [esp + 014h]
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr [esp + 014h]
add esp, 4
fnstsw ax
test ah, 5
jnp short loc_4609fd
test edi, edi
fld dword ptr [esp + 01Ch]
lea eax, [esi + esi*2]
fsub dword ptr [eax*4 + _ZN8CRestart21HospitalRestartPointsE]
lea eax, [eax*4 + _ZN8CRestart21HospitalRestartPointsE]
fld dword ptr [esp + 020h]
fsub dword ptr [eax + 4]
fld dword ptr [esp + 024h]
fsub dword ptr [eax + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fstp dword ptr [esp + 010h]
je short loc_4609e4
push eax
call near ptr _ZN9CTheZones20GetLevelFromPositionEPK7CVector
add esp, 4
cmp edi, eax
je short loc_4609e4
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b44]
fstp dword ptr [esp + 010h]
loc_4609e4:
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_4609fd
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esp + 014h], ecx
mov ebx, ebp
loc_4609fd:
inc ebp
cmp bp, word ptr ds:[_ZN8CRestart24NumberOfHospitalRestartsE]
jb near ptr loc_460960
test bx, bx
jl short loc_460a3e
movsx eax, bx
lea edx, [eax + eax*2]
lea ecx, [edx*4 + _ZN8CRestart21HospitalRestartPointsE]
mov esi, dword ptr [ecx]
mov edx, dword ptr [esp + 028h]
mov dword ptr [edx], esi
mov esi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], esi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [eax*4 + _ZN8CRestart23HospitalRestartHeadingsE]
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [eax], edx
loc_460a3e:
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
