.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CPostEffects16m_HeatHazeFXTypeE:byte
extern _ZN12CPostEffects18pRasterFrontBufferE:byte
extern _ZN12CPostEffects20m_HeatHazeFXSpeedMaxE:byte
extern _ZN12CPostEffects20m_HeatHazeFXSpeedMinE:byte
extern _ZN12CPostEffects20m_HeatHazeFXTypeLastE:byte
extern _ZN12CPostEffects21m_HeatHazeFXIntensityE:byte
extern _ZN12CPostEffects21m_HeatHazeFXScanSizeXE:byte
extern _ZN12CPostEffects21m_HeatHazeFXScanSizeYE:byte
extern _ZN12CPostEffects23m_HeatHazeFXRandomShiftE:byte
extern _ZN12CPostEffects23m_HeatHazeFXRenderSizeXE:byte
extern _ZN12CPostEffects23m_HeatHazeFXRenderSizeYE:byte
extern __ftol2:near
extern _rand:near
extern fVehicleLODDistance:byte
extern unk_858628:byte
extern unk_858a14:byte
extern unk_858b14:byte
extern unk_858b34:byte
extern unk_858b40:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_85f114:byte
extern unk_86503c:byte
extern unk_866c4c:byte
extern unk_87262c:byte
extern unk_c17044:byte
extern unk_c17048:byte
extern unk_c3f868:byte
extern unk_c3fb38:byte
extern unk_c3fe08:byte
public _ZN12CPostEffects14HeatHazeFXInitEv
public loc_70147b
public loc_701506
public loc_701582
public loc_70160d
public loc_701615
public loc_70161f
public loc_701690
public loc_7016a0
public loc_701761
public loc_701768
.text segment byte public use32 'CODE'
_ZN12CPostEffects14HeatHazeFXInitEv:
mov eax, dword ptr ds:[_ZN12CPostEffects20m_HeatHazeFXTypeLastE]
sub esp, 8
push ebx
mov ebx, dword ptr ds:[_ZN12CPostEffects16m_HeatHazeFXTypeE]
cmp ebx, eax
db 0Fh,084h,0FAh,02h,00h,00h ; je 0x701761
push esi
xor esi, esi
cmp ebx, 4
push edi
db 0Fh,087h,01Ch,02h,00h,00h ; ja 0x701690
db 0FFh,024h,09Dh ; jmp dword ptr [ebx*4 + 0x701768]
dd offset loc_701768
loc_70147b:
fild dword ptr ds:[unk_c17044]
mov dword ptr ds:[_ZN12CPostEffects21m_HeatHazeFXIntensityE], 050h
mov dword ptr ds:[_ZN12CPostEffects23m_HeatHazeFXRandomShiftE], esi
mov dword ptr ds:[_ZN12CPostEffects20m_HeatHazeFXSpeedMinE], 0Ch
fmul dword ptr ds:[unk_859520]
mov dword ptr ds:[_ZN12CPostEffects20m_HeatHazeFXSpeedMaxE], 012h
fld dword ptr ds:[unk_866c4c]
fmul st(0), st(1)
call near ptr __ftol2
fild dword ptr ds:[unk_c17048]
mov dword ptr ds:[_ZN12CPostEffects21m_HeatHazeFXScanSizeXE], eax
fmul dword ptr ds:[unk_859524]
fst dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_866c4c]
call near ptr __ftol2
fmul dword ptr ds:[unk_858b40]
mov dword ptr ds:[_ZN12CPostEffects21m_HeatHazeFXScanSizeYE], eax
call near ptr __ftol2
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b40]
mov dword ptr ds:[_ZN12CPostEffects23m_HeatHazeFXRenderSizeXE], eax
call near ptr __ftol2
mov dword ptr ds:[_ZN12CPostEffects23m_HeatHazeFXRenderSizeYE], eax
jmp near ptr loc_701690
loc_701506:
fild dword ptr ds:[unk_c17044]
mov dword ptr ds:[_ZN12CPostEffects21m_HeatHazeFXIntensityE], 020h
mov dword ptr ds:[_ZN12CPostEffects23m_HeatHazeFXRandomShiftE], esi
mov dword ptr ds:[_ZN12CPostEffects20m_HeatHazeFXSpeedMinE], 6
fmul dword ptr ds:[unk_859520]
mov dword ptr ds:[_ZN12CPostEffects20m_HeatHazeFXSpeedMaxE], 0Ah
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
fild dword ptr ds:[unk_c17048]
mov edi, eax
mov dword ptr ds:[_ZN12CPostEffects21m_HeatHazeFXScanSizeXE], edi
fmul dword ptr ds:[unk_859524]
fld dword ptr ds:[unk_87262c]
fmul st(0), st(1)
call near ptr __ftol2
fmul dword ptr ds:[unk_858b34]
mov dword ptr ds:[_ZN12CPostEffects21m_HeatHazeFXScanSizeYE], eax
mov dword ptr ds:[_ZN12CPostEffects23m_HeatHazeFXRenderSizeXE], edi
call near ptr __ftol2
mov dword ptr ds:[_ZN12CPostEffects23m_HeatHazeFXRenderSizeYE], eax
jmp near ptr loc_701690
loc_701582:
fild dword ptr ds:[unk_c17044]
mov dword ptr ds:[_ZN12CPostEffects21m_HeatHazeFXIntensityE], 020h
mov dword ptr ds:[_ZN12CPostEffects23m_HeatHazeFXRandomShiftE], esi
mov dword ptr ds:[_ZN12CPostEffects20m_HeatHazeFXSpeedMinE], 4
fmul dword ptr ds:[unk_859520]
mov dword ptr ds:[_ZN12CPostEffects20m_HeatHazeFXSpeedMaxE], 8
fld dword ptr ds:[fVehicleLODDistance]
fmul st(0), st(1)
call near ptr __ftol2
fild dword ptr ds:[unk_c17048]
mov dword ptr ds:[_ZN12CPostEffects21m_HeatHazeFXScanSizeXE], eax
fmul dword ptr ds:[unk_859524]
fst dword ptr [esp + 0Ch]
fmul dword ptr ds:[fVehicleLODDistance]
call near ptr __ftol2
fmul dword ptr ds:[unk_858a14]
mov dword ptr ds:[_ZN12CPostEffects21m_HeatHazeFXScanSizeYE], eax
call near ptr __ftol2
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858a14]
mov dword ptr ds:[_ZN12CPostEffects23m_HeatHazeFXRenderSizeXE], eax
call near ptr __ftol2
mov dword ptr ds:[_ZN12CPostEffects23m_HeatHazeFXRenderSizeYE], eax
jmp near ptr loc_701690
loc_70160d:
mov dword ptr ds:[_ZN12CPostEffects23m_HeatHazeFXRandomShiftE], esi
jmp short loc_70161f
loc_701615:
mov dword ptr ds:[_ZN12CPostEffects23m_HeatHazeFXRandomShiftE], 1
loc_70161f:
fild dword ptr ds:[unk_c17044]
mov dword ptr ds:[_ZN12CPostEffects21m_HeatHazeFXIntensityE], 096h
mov dword ptr ds:[_ZN12CPostEffects20m_HeatHazeFXSpeedMinE], 5
mov dword ptr ds:[_ZN12CPostEffects20m_HeatHazeFXSpeedMaxE], 8
fmul dword ptr ds:[unk_859520]
fld dword ptr ds:[unk_858b34]
fmul st(0), st(1)
call near ptr __ftol2
fild dword ptr ds:[unk_c17048]
mov dword ptr ds:[_ZN12CPostEffects21m_HeatHazeFXScanSizeXE], eax
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_85f114]
call near ptr __ftol2
fmul dword ptr ds:[unk_86503c]
mov edi, eax
mov dword ptr ds:[_ZN12CPostEffects21m_HeatHazeFXScanSizeYE], edi
call near ptr __ftol2
mov dword ptr ds:[_ZN12CPostEffects23m_HeatHazeFXRenderSizeXE], eax
mov dword ptr ds:[_ZN12CPostEffects23m_HeatHazeFXRenderSizeYE], edi
loc_701690:
mov dword ptr ds:[_ZN12CPostEffects20m_HeatHazeFXTypeLastE], ebx
jmp short loc_7016a0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_7016a0:
mov eax, dword ptr ds:[_ZN12CPostEffects18pRasterFrontBufferE]
mov ecx, dword ptr [eax + 0Ch]
sub ecx, dword ptr ds:[_ZN12CPostEffects21m_HeatHazeFXScanSizeXE]
mov dword ptr [esp + 010h], ecx
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b14]
fimul dword ptr [esp + 010h]
call near ptr __ftol2
mov edx, dword ptr ds:[_ZN12CPostEffects18pRasterFrontBufferE]
mov edi, dword ptr ds:[_ZN12CPostEffects21m_HeatHazeFXScanSizeYE]
mov dword ptr [esi + unk_c3fe08], eax
mov eax, dword ptr [edx + 010h]
sub eax, edi
mov dword ptr [esp + 0Ch], eax
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b14]
fimul dword ptr [esp + 0Ch]
call near ptr __ftol2
mov edi, dword ptr ds:[_ZN12CPostEffects20m_HeatHazeFXSpeedMaxE]
mov ebx, dword ptr ds:[_ZN12CPostEffects20m_HeatHazeFXSpeedMinE]
mov dword ptr [esi + unk_c3fb38], eax
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
sub edi, ebx
mov dword ptr [esp + 010h], edi
fmul dword ptr ds:[unk_858b14]
fimul dword ptr [esp + 010h]
call near ptr __ftol2
add eax, ebx
mov dword ptr [esi + unk_c3f868], eax
add esi, 4
cmp esi, 02D0h
jl near ptr loc_7016a0
pop edi
pop esi
loc_701761:
pop ebx
add esp, 8
ret
mov edi, edi
loc_701768:
dd offset loc_70147b
dd offset loc_701506
dd offset loc_701582
dd offset loc_70160d
dd offset loc_701615
nop
nop
nop
nop
.text ends
end
