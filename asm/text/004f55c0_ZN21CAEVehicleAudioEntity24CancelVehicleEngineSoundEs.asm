.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CAESound24SetIndividualEnvironmentEtt:near
extern _ZN8CAESound9StopSoundEv:near
extern __ftol2:near
extern fOne:byte
extern fZero:byte
extern unk_858628:byte
public _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs
public loc_4f55e7
public loc_4f5614
public loc_4f568a
public loc_4f569f
public loc_4f56b8
public loc_4f56c1
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs:
push ebx
push ebp
mov bp, word ptr [esp + 0Ch]
push esi
movsx eax, bp
mov esi, ecx
mov ecx, dword ptr [esi + eax*8 + 0E8h]
push edi
lea edi, [esi + eax*8 + 0E8h]
or ebx, 0FFFFFFFFh
test ecx, ecx
je short loc_4f55e7
mov bx, word ptr [ecx + 070h]
loc_4f55e7:
test bp, bp
jl near ptr loc_4f56c1
cmp bp, 0Ch
jge near ptr loc_4f56c1
test ecx, ecx
je short loc_4f5614
push 0
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [edi]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [edi], 0
loc_4f5614:
cmp bp, 4
jne near ptr loc_4f56c1
mov cx, word ptr [esi + 0148h]
or eax, 0FFFFFFFFh
test bx, bx
mov word ptr [esi + 0154h], cx
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 0150h], edx
mov word ptr [esi + 0148h], ax
mov word ptr [esi + 014Ah], ax
jle short loc_4f56b8
movsx eax, cx
mov dword ptr [esp + 014h], eax
movsx ecx, bx
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], ecx
fidiv dword ptr [esp + 014h]
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_4f568a
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_4f568a
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_4f569f
loc_4f568a:
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_4f569f
fstp st(0)
fld dword ptr ds:[fOne]
loc_4f569f:
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
pop edi
mov word ptr [esi + 014Eh], ax
pop esi
pop ebp
pop ebx
ret 4
loc_4f56b8:
mov word ptr [esi + 014Eh], 0
loc_4f56c1:
pop edi
pop esi
pop ebp
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
