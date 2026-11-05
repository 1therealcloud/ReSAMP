.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility10AudioLog10Ef:near
extern _ZN15CAEAudioUtility18GetPiecewiseLinearEfsPA2_f:near
extern _ZN21CAEVehicleAudioEntity19PlayTrainBrakeSoundEsff:near
extern _ZN4CPad13GetAccelerateEv:near
extern _ZN4CPad6GetPadEi:near
extern _ZN4CPad8GetBrakeEv:near
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern unk_858cdc:byte
extern unk_859014:byte
extern unk_859a3c:byte
extern unk_8cbf3c:byte
extern unk_8cbf44:byte
extern unk_8cc1e8:byte
extern unk_b6ba88:byte
public _ZN21CAEVehicleAudioEntity24ProcessPlayerTrainBrakesER14cVehicleParams
public loc_500add
public loc_500ae3
public loc_500aee
public loc_500aff
public loc_500b21
public loc_500b3c
public loc_500b4d
public loc_500b68
public loc_500b7f
public loc_500b83
public loc_500b9a
public loc_500bc1
public loc_500beb
public loc_500c08
public loc_500c0a
public loc_500c1c
public loc_500c38
public loc_500c99
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity24ProcessPlayerTrainBrakesER14cVehicleParams:
sub esp, 8
push ebp
push esi
push edi
push 0
mov ebp, ecx
call near ptr _ZN4CPad6GetPadEi
mov edi, eax
mov eax, dword ptr [esp + 01Ch]
mov esi, dword ptr [eax + 010h]
mov al, byte ptr [esi + 05B9h]
add esp, 4
test al, 1
jne short loc_500add
fld dword ptr [esi + 05A4h]
jmp short loc_500ae3
loc_500add:
fld dword ptr ds:[fZero]
loc_500ae3:
test byte ptr [esi + 05B8h], 040h
jne short loc_500aee
fchs
loc_500aee:
fcom dword ptr ds:[fZero]
fld st(0)
fnstsw ax
test ah, 5
jp short loc_500aff
fchs
loc_500aff:
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jnp short loc_500b3c
fcom dword ptr ds:[fZero]
fld st(0)
fnstsw ax
test ah, 5
jp short loc_500b21
fchs
loc_500b21:
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_500b3c
mov dword ptr [esp + 018h], 0
jmp short loc_500b83
loc_500b3c:
fcom dword ptr ds:[fZero]
fld st(0)
fnstsw ax
test ah, 5
jp short loc_500b4d
fchs
loc_500b4d:
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_500b68
mov dword ptr [esp + 018h], 03F800000h
jmp short loc_500b83
loc_500b68:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_500b7f
fld st(0)
fchs
fstp dword ptr [esp + 018h]
jmp short loc_500b83
loc_500b7f:
fst dword ptr [esp + 018h]
loc_500b83:
test byte ptr [esi + 036h], 0F8h
jne short loc_500c08
fcom dword ptr ds:[fZero]
fld st(0)
fnstsw ax
test ah, 5
jp short loc_500b9a
fchs
loc_500b9a:
fcomp dword ptr ds:[unk_858cdc]
mov ecx, edi
fnstsw ax
test ah, 5
jp short loc_500bc1
fstp st(0)
mov dword ptr [esp + 0Ch], 0
call near ptr _ZN4CPad13GetAccelerateEv
mov ecx, edi
call near ptr _ZN4CPad8GetBrakeEv
jmp short loc_500c0a
loc_500bc1:
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_500beb
call near ptr _ZN4CPad8GetBrakeEv
movsx ecx, ax
mov dword ptr [esp + 010h], ecx
mov ecx, edi
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0Ch]
call near ptr _ZN4CPad13GetAccelerateEv
jmp short loc_500c0a
loc_500beb:
call near ptr _ZN4CPad8GetBrakeEv
mov ecx, edi
call near ptr _ZN4CPad13GetAccelerateEv
movsx edx, ax
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0Ch]
jmp short loc_500c0a
loc_500c08:
fstp st(0)
loc_500c0a:
test byte ptr [esi + 05B9h], 1
jne short loc_500c1c
test byte ptr [esi + 05B8h], 8
jne short loc_500c38
loc_500c1c:
push 0C2C80000h
push 03F800000h
push -1
mov ecx, ebp
call near ptr _ZN21CAEVehicleAudioEntity19PlayTrainBrakeSoundEsff
pop edi
pop esi
pop ebp
add esp, 8
ret 4
loc_500c38:
fld dword ptr ds:[unk_b6ba88]
mov eax, dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
push offset unk_8cc1e8
push 4
push eax
fadd dword ptr ds:[unk_8cbf44]
fstp dword ptr [esp + 01Ch]
call near ptr _ZN15CAEAudioUtility18GetPiecewiseLinearEfsPA2_f
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_859a3c]
add esp, 0Ch
fmulp st(1), st(0)
fst dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_859014]
fnstsw ax
test ah, 5
jp short loc_500c99
mov ecx, dword ptr [esp + 010h]
push 0C2C80000h
push ecx
push -1
mov ecx, ebp
call near ptr _ZN21CAEVehicleAudioEntity19PlayTrainBrakeSoundEsff
pop edi
pop esi
pop ebp
add esp, 8
ret 4
loc_500c99:
mov edx, dword ptr [esp + 018h]
push edx
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
mov ecx, dword ptr [esp + 014h]
add esp, 4
fadd dword ptr ds:[unk_8cbf3c]
fstp dword ptr [esp + 018h]
mov eax, dword ptr [esp + 018h]
push eax
push ecx
push 0
mov ecx, ebp
call near ptr _ZN21CAEVehicleAudioEntity19PlayTrainBrakeSoundEsff
pop edi
pop esi
pop ebp
add esp, 8
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
