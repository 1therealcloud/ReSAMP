.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventVehicleOnFire__ctor:near
extern CEventVehicleOnFire__dtor:near
extern _Z19GetEventGlobalGroupv:near
extern _ZN10CExplosion12AddExplosionEP7CEntityS1_14eExplosionType7CVectorjhfh:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh:near
extern _ZN10FxSystem_c4KillEv:near
extern _ZN10FxSystem_c4PlayEv:near
extern _ZN11CAutomobile7IsInAirEv:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh:near
extern _ZN11FxPrtMult_cC2Efffffff:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN8CVehicle23ProcessDelayedExplosionEv:near
extern _ZNK14CDamageManager15GetEngineStatusEv:near
extern __ftol2:near
extern _eh_handler_6a7090:near
extern aFire_car:byte
extern aFire_large:byte
extern g_fxMan:byte
extern pSmokehugeFx:byte
extern random:near
extern randomf:near
extern sub_4aa730:near
extern unk_858b38:byte
extern unk_858b40:byte
extern unk_858c4c:byte
extern unk_858c54:byte
extern unk_858ca0:byte
extern unk_858cc4:byte
extern unk_8598b0:byte
extern unk_859f80:byte
extern unk_86cd78:byte
public _ZN11CAutomobile26ProcessCarOnFireAndExplodeEh
public loc_6a710e
public loc_6a714f
public loc_6a716c
public loc_6a7174
public loc_6a71cd
public loc_6a71eb
public loc_6a71f3
public loc_6a720b
public loc_6a722f
public loc_6a7231
public loc_6a7267
public loc_6a726f
public loc_6a7298
public loc_6a7307
public loc_6a731f
public loc_6a7338
public loc_6a733b
public loc_6a73a4
public loc_6a73f3
public loc_6a743a
public loc_6a744d
public loc_6a74bd
public loc_6a74c0
public loc_6a74f7
public loc_6a7526
public loc_6a7538
public loc_6a7548
public loc_6a758d
public loc_6a75e2
public loc_6a75ff
public loc_6a762b
.text segment byte public use32 'CODE'
_ZN11CAutomobile26ProcessCarOnFireAndExplodeEh:
push -1
push offset _eh_handler_6a7090
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 050h
push ebx
push esi
mov esi, ecx
push edi
lea ecx, [esi + 05A0h]
call near ptr _ZNK14CDamageManager15GetEngineStatusEv
fld dword ptr [esi + 04C0h]
fcomp dword ptr ds:[unk_859f80]
mov byte ptr [esp + 0Fh], al
fnstsw ax
test ah, 5
jp near ptr loc_6a75e2
mov al, byte ptr [esi + 036h]
and al, 0F8h
cmp al, 028h
je near ptr loc_6a75e2
test byte ptr [esi + 042Bh], 040h
jne near ptr loc_6a75e2
mov eax, dword ptr [esi + 057Ch]
xor edi, edi
test eax, eax
jne short loc_6a710e
mov eax, dword ptr [esi + 0594h]
cmp eax, 4
je short loc_6a710e
cmp eax, 3
je short loc_6a710e
mov edi, 1
loc_6a710e:
mov eax, dword ptr [esi + 0594h]
cmp eax, 4
je near ptr loc_6a71cd
cmp eax, 3
je near ptr loc_6a71cd
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
test eax, eax
mov dword ptr [esp + 06Ch], eax
fild dword ptr [esp + 06Ch]
jge short loc_6a714f
fadd dword ptr ds:[unk_858c54]
loc_6a714f:
fadd dword ptr [esi + 08E4h]
fst dword ptr [esi + 08E4h]
fcomp dword ptr ds:[unk_86cd78]
fnstsw ax
test ah, 041h
je near ptr loc_6a71f3
loc_6a716c:
test edi, edi
je near ptr loc_6a758d
loc_6a7174:
movsx edx, word ptr [esi + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 05Ch]
add eax, 054h
mov ecx, dword ptr [eax]
mov dword ptr [esp + 028h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 02Ch], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 030h], eax
mov eax, dword ptr [esi + 018h]
test eax, eax
je near ptr loc_6a7548
mov eax, dword ptr [eax + 4]
add eax, 010h
test eax, eax
je near ptr loc_6a7548
cmp edi, 1
jne near ptr loc_6a7526
push 0
push eax
lea ecx, [esp + 030h]
push ecx
push offset aFire_car
jmp near ptr loc_6a7538
loc_6a71cd:
mov al, byte ptr [esi + 0981h]
test al, al
jne short loc_6a71eb
mov ecx, esi
call near ptr _ZN11CAutomobile7IsInAirEv
test al, al
setne cl
inc cl
mov byte ptr [esi + 0981h], cl
loc_6a71eb:
mov al, byte ptr [esp + 06Ch]
test al, al
je short loc_6a720b
loc_6a71f3:
mov eax, dword ptr [esi + 0928h]
mov edx, dword ptr [esi]
push 0
push eax
mov ecx, esi
call dword ptr [edx + 0A4h]
jmp near ptr loc_6a716c
loc_6a720b:
mov ax, word ptr [esi + 022h]
xor bl, bl
cmp ax, 01D0h
je short loc_6a722f
cmp ax, 01D1h
je short loc_6a722f
cmp ax, 01F5h
je short loc_6a722f
cmp ax, 01B9h
je short loc_6a722f
cmp ax, 0234h
jne short loc_6a7231
loc_6a722f:
mov bl, 1
loc_6a7231:
cmp byte ptr [esi + 0981h], 1
je short loc_6a726f
test bl, bl
jne short loc_6a726f
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
test eax, eax
mov dword ptr [esp + 06Ch], eax
fild dword ptr [esp + 06Ch]
jge short loc_6a7267
fadd dword ptr ds:[unk_858c54]
loc_6a7267:
fmul dword ptr ds:[unk_858cc4]
jmp short loc_6a7298
loc_6a726f:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
test eax, eax
mov dword ptr [esp + 06Ch], eax
fild dword ptr [esp + 06Ch]
jge short loc_6a7298
fadd dword ptr ds:[unk_858c54]
loc_6a7298:
fadd dword ptr [esi + 08E4h]
fstp dword ptr [esi + 08E4h]
fld dword ptr [esi + 08E4h]
fcomp dword ptr ds:[unk_86cd78]
fnstsw ax
test ah, 041h
je near ptr loc_6a743a
push 03E99999Ah
push 03F800000h
push 03F800000h
push 03ECCCCCDh
push 0
push 0
push 0
lea ecx, [esp + 05Ch]
call near ptr _ZN11FxPrtMult_cC2Efffffff
test bl, bl
je short loc_6a731f
mov cl, byte ptr [esi + 036h]
and cl, 0F8h
cmp cl, 040h
jne short loc_6a7307
mov dword ptr [esp + 04Ch], 03F000000h
mov dword ptr [esp + 050h], 03DCCCCCDh
mov dword ptr [esp + 058h], 03DCCCCCDh
jmp short loc_6a731f
loc_6a7307:
mov dword ptr [esp + 04Ch], 03E19999Ah
mov dword ptr [esp + 050h], 03E99999Ah
mov dword ptr [esp + 058h], 03E99999Ah
loc_6a731f:
test byte ptr ds:[_ZN6CTimer14m_FrameCounterE], 1
jne near ptr loc_6a744d
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_6a7338
add eax, 030h
jmp short loc_6a733b
loc_6a7338:
lea eax, [esi + 4]
loc_6a733b:
test bl, bl
mov edx, dword ptr [eax]
mov dword ptr [esp + 010h], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 014h], ecx
mov edx, dword ptr [eax + 8]
mov dword ptr [esp + 018h], edx
je short loc_6a73a4
push 03F000000h
push 0BF000000h
call near ptr randomf
fstp dword ptr [esp + 030h]
push 03F000000h
push 0BF000000h
call near ptr randomf
fstp dword ptr [esp + 03Ch]
push 03ECCCCCDh
push 0
call near ptr randomf
fstp dword ptr [esp + 048h]
push 03F333333h
push 0BF333333h
call near ptr randomf
push 03F333333h
push 0BF333333h
jmp short loc_6a73f3
loc_6a73a4:
push 03FC00000h
push 0BFC00000h
call near ptr randomf
fstp dword ptr [esp + 030h]
push 03FC00000h
push 0BFC00000h
call near ptr randomf
fstp dword ptr [esp + 03Ch]
push 03F800000h
push 0
call near ptr randomf
fstp dword ptr [esp + 048h]
push 040000000h
push 0C0000000h
call near ptr randomf
push 040000000h
push 0C0000000h
loc_6a73f3:
fadd dword ptr [esp + 038h]
fstp dword ptr [esp + 038h]
call near ptr randomf
fadd dword ptr [esp + 03Ch]
add esp, 028h
push 0
push 03F19999Ah
push 03F99999Ah
fstp dword ptr [esp + 020h]
push 0BF800000h
lea eax, [esp + 050h]
push eax
push 0
lea ecx, [esp + 040h]
push ecx
mov ecx, dword ptr ds:[pSmokehugeFx]
lea edx, [esp + 02Ch]
push edx
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
jmp short loc_6a744d
loc_6a743a:
mov ecx, dword ptr [esi + 0928h]
mov eax, dword ptr [esi]
push 0
push ecx
mov ecx, esi
call dword ptr [eax + 0A4h]
loc_6a744d:
mov al, byte ptr [esi + 036h]
shr al, 3
test al, al
je near ptr loc_6a74f7
cmp al, 8
je near ptr loc_6a74f7
mov ax, word ptr [esi + 022h]
cmp ax, 01D0h
je near ptr loc_6a716c
cmp ax, 01D1h
je near ptr loc_6a716c
cmp ax, 01F5h
je near ptr loc_6a716c
cmp ax, 01B9h
je near ptr loc_6a716c
cmp ax, 0234h
je near ptr loc_6a716c
push 0FAh
push 0
call near ptr random
add esp, 8
cmp eax, 3
jge near ptr loc_6a716c
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_6a74bd
add eax, 030h
jmp short loc_6a74c0
loc_6a74bd:
lea eax, [esi + 4]
loc_6a74c0:
mov ecx, dword ptr [eax]
push 0
push 0BF800000h
push 1
push 0
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esi + 0928h]
push 2
push ecx
push esi
mov dword ptr [edx + 8], eax
call near ptr _ZN10CExplosion12AddExplosionEP7CEntityS1_14eExplosionType7CVectorjhfh
add esp, 028h
jmp near ptr loc_6a716c
loc_6a74f7:
mov eax, dword ptr [esi + 057Ch]
test eax, eax
jne near ptr loc_6a716c
fld dword ptr [esi + 08E4h]
fcomp dword ptr ds:[unk_8598b0]
fnstsw ax
test ah, 041h
jne near ptr loc_6a716c
mov edi, 2
jmp near ptr loc_6a7174
loc_6a7526:
cmp edi, 2
jne short loc_6a7548
push 0
push eax
lea edx, [esp + 030h]
push edx
push offset aFire_large
loc_6a7538:
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
mov dword ptr [esi + 057Ch], eax
loc_6a7548:
mov ecx, dword ptr [esi + 057Ch]
test ecx, ecx
je short loc_6a758d
call near ptr _ZN10FxSystem_c4PlayEv
push esi
lea ecx, [esp + 014h]
call near ptr CEventVehicleOnFire__ctor
lea eax, [esp + 010h]
push 0
push eax
mov dword ptr [esp + 06Ch], 0
call near ptr _Z19GetEventGlobalGroupv
mov ecx, eax
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 010h]
mov dword ptr [esp + 064h], 0FFFFFFFFh
call near ptr CEventVehicleOnFire__dtor
loc_6a758d:
mov ecx, dword ptr [esi + 057Ch]
test ecx, ecx
je short loc_6a75ff
fld dword ptr [esi + 044h]
fmul dword ptr ds:[unk_858b40]
fstp dword ptr [esp + 028h]
mov edx, dword ptr [esp + 028h]
fld dword ptr [esi + 048h]
mov dword ptr [esp + 034h], edx
fmul dword ptr ds:[unk_858b40]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esi + 04Ch]
mov eax, dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858b40]
mov dword ptr [esp + 038h], eax
lea eax, [esp + 034h]
push eax
fstp dword ptr [esp + 034h]
mov edx, dword ptr [esp + 034h]
mov dword ptr [esp + 040h], edx
call near ptr sub_4aa730
jmp short loc_6a75ff
loc_6a75e2:
mov ecx, dword ptr [esi + 057Ch]
xor edi, edi
cmp ecx, edi
mov dword ptr [esi + 08E4h], edi
je short loc_6a75ff
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi + 057Ch], edi
loc_6a75ff:
cmp byte ptr [esp + 0Fh], 0E1h
jbe short loc_6a762b
fld dword ptr [esi + 04C0h]
fcomp dword ptr ds:[unk_859f80]
fnstsw ax
test ah, 041h
jne short loc_6a762b
fld dword ptr [esi + 04C0h]
fsub dword ptr ds:[unk_858ca0]
fstp dword ptr [esi + 04C0h]
loc_6a762b:
mov ecx, esi
call near ptr _ZN8CVehicle23ProcessDelayedExplosionEv
mov ecx, dword ptr [esp + 05Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
add esp, 05Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
