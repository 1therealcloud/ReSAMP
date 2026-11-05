.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats12GetStatValueEt:near
extern _ZN8CRestart15OverrideHeadingE:byte
extern _ZN8CRestart16OverridePositionE:byte
extern _ZN8CRestart16bOverrideRestartE:byte
extern _ZN8CRestart19PoliceRestartPointsE:byte
extern _ZN8CRestart21PoliceRestartHeadingsE:byte
extern _ZN8CRestart22NumberOfPoliceRestartsE:byte
extern _ZN8CRestart22PoliceRestartWhenToUseE:byte
extern _ZN8CRestart30ExtraPoliceStationRestartCoorsE:byte
extern _ZN8CRestart31ExtraPoliceStationRestartRadiusE:byte
extern _ZN8CRestart32ExtraPoliceStationRestartHeadingE:byte
extern _ZN8CRestart34OverrideRespawnBasePointForMissionE:byte
extern _ZN8CRestart35bOverrideRespawnBasePointForMissionE:byte
extern _ZN9CTheZones20GetLevelFromPositionEPK7CVector:near
extern fZero:byte
extern unk_858b44:byte
extern unk_a4340c:byte
extern unk_a43410:byte
extern unk_a43424:byte
extern unk_a43428:byte
extern unk_a43430:byte
extern unk_a43434:byte
public _ZN8CRestart29FindClosestPoliceRestartPointE7CVectorPS0_Pf
public loc_460a96
public loc_460ac3
public loc_460b36
public loc_460b60
public loc_460be4
public loc_460bfd
public loc_460c3e
.text segment byte public use32 'CODE'
_ZN8CRestart29FindClosestPoliceRestartPointE7CVectorPS0_Pf:
mov al, byte ptr ds:[_ZN8CRestart16bOverrideRestartE]
sub esp, 8
push ebx
or ebx, 0FFFFFFFFh
test al, al
je short loc_460a96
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
loc_460a96:
mov al, byte ptr ds:[_ZN8CRestart35bOverrideRespawnBasePointForMissionE]
test al, al
je short loc_460ac3
mov eax, dword ptr ds:[_ZN8CRestart34OverrideRespawnBasePointForMissionE]
mov ecx, dword ptr ds:[unk_a43430]
mov edx, dword ptr ds:[unk_a43434]
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 018h], edx
mov byte ptr ds:[_ZN8CRestart35bOverrideRespawnBasePointForMissionE], 0
loc_460ac3:
fld dword ptr ds:[_ZN8CRestart31ExtraPoliceStationRestartRadiusE]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_460b36
fld dword ptr [esp + 010h]
fsub dword ptr ds:[_ZN8CRestart30ExtraPoliceStationRestartCoorsE]
fld dword ptr [esp + 014h]
fsub dword ptr ds:[unk_a43424]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[_ZN8CRestart31ExtraPoliceStationRestartRadiusE]
fnstsw ax
test ah, 5
jp short loc_460b36
mov ecx, dword ptr ds:[_ZN8CRestart30ExtraPoliceStationRestartCoorsE]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [eax], ecx
mov edx, dword ptr ds:[unk_a43424]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr ds:[unk_a43428]
mov edx, dword ptr [esp + 020h]
mov dword ptr [eax + 8], ecx
fld dword ptr ds:[_ZN8CRestart32ExtraPoliceStationRestartHeadingE]
fstp dword ptr [edx]
pop ebx
add esp, 8
ret
loc_460b36:
push ebp
push esi
lea eax, [esp + 018h]
push edi
push eax
call near ptr _ZN9CTheZones20GetLevelFromPositionEPK7CVector
xor ebp, ebp
add esp, 4
cmp word ptr ds:[_ZN8CRestart22NumberOfPoliceRestartsE], bp
mov edi, eax
mov dword ptr [esp + 014h], 047C34FF3h
jbe near ptr loc_460c3e
nop
loc_460b60:
movzx esi, bp
push 0B5h
fild dword ptr [esi*4 + _ZN8CRestart22PoliceRestartWhenToUseE]
fstp dword ptr [esp + 014h]
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr [esp + 014h]
add esp, 4
fnstsw ax
test ah, 5
jnp short loc_460bfd
test edi, edi
fld dword ptr [esp + 01Ch]
lea eax, [esi + esi*2]
fsub dword ptr [eax*4 + _ZN8CRestart19PoliceRestartPointsE]
lea eax, [eax*4 + _ZN8CRestart19PoliceRestartPointsE]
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
je short loc_460be4
push eax
call near ptr _ZN9CTheZones20GetLevelFromPositionEPK7CVector
add esp, 4
cmp edi, eax
je short loc_460be4
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b44]
fstp dword ptr [esp + 010h]
loc_460be4:
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_460bfd
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esp + 014h], ecx
mov ebx, ebp
loc_460bfd:
inc ebp
cmp bp, word ptr ds:[_ZN8CRestart22NumberOfPoliceRestartsE]
jb near ptr loc_460b60
test bx, bx
jl short loc_460c3e
movsx eax, bx
lea edx, [eax + eax*2]
lea ecx, [edx*4 + _ZN8CRestart19PoliceRestartPointsE]
mov esi, dword ptr [ecx]
mov edx, dword ptr [esp + 028h]
mov dword ptr [edx], esi
mov esi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], esi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [eax*4 + _ZN8CRestart21PoliceRestartHeadingsE]
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [eax], edx
loc_460c3e:
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
