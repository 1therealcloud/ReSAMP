.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CAutomobile16DoHeliDustEffectEff:near
extern _ZN11CAutomobile17UpdateWheelMatrixEii:near
extern _ZN17CVehicleModelInfo12GetWheelPosnEiR7CVectorb:near
extern _ZN6CClock16GetIsTimeInRangeEhh:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CMatrix10SetRotateXEf:near
extern _ZN7CMatrix10SetRotateZEf:near
extern _ZN7CMatrix6AttachEP11RwMatrixTagb:near
extern _ZN7CMatrixD2Ev:near
extern _ZN8CShadows21StoreShadowForVehicleEP8CVehicle12VEH_SHD_TYPE:near
extern _ZN8CVehicle9PreRenderEv:near
extern _ZNK7CMatrix8UpdateRWEv:near
extern _ZmlRK7CMatrixRK7CVector:near
extern _eh_handler_6c5420:near
extern _twoPi:byte
extern fOne:byte
extern fZero:byte
extern sub_6c45b0:near
extern unk_858f34:byte
extern unk_858f54:byte
extern unk_863234:byte
extern unk_8d33a0:byte
public _ZN5CHeli9PreRenderEv
public loc_6c54ff
public loc_6c5524
public loc_6c557e
public loc_6c559c
public loc_6c55a6
public loc_6c55b8
public loc_6c5605
public loc_6c563a
public loc_6c564c
public loc_6c5671
public loc_6c568a
public loc_6c56a1
public loc_6c56a7
public loc_6c56d0
public loc_6c56e9
public loc_6c5756
public loc_6c57c3
public loc_6c5830
public loc_6c589d
.text segment byte public use32 'CODE'
_ZN5CHeli9PreRenderEv:
push -1
push offset _eh_handler_6c5420
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 07Ch
push ebx
push ebp
push esi
mov esi, ecx
call near ptr _ZN8CVehicle9PreRenderEv
movsx eax, word ptr [esi + 022h]
mov ebx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
xor ebp, ebp
mov dword ptr [esp + 080h], ebp
mov dword ptr [esp + 084h], ebp
mov al, byte ptr [esi + 0A11h]
test al, al
mov dword ptr [esp + 090h], ebp
je near ptr loc_6c54ff
fld dword ptr [esi + 0A00h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6c54ff
push 6
push 013h
call near ptr _ZN6CClock16GetIsTimeInRangeEhh
add esp, 8
test al, al
je short loc_6c54ff
mov ecx, dword ptr [esi + 09F4h]
fld dword ptr [esi + 09FCh]
fld dword ptr [esi + 09F8h]
mov eax, dword ptr [esi + 014h]
push 1
fstp dword ptr [esp + 024h]
push 1
mov dword ptr [esp + 024h], ecx
fstp dword ptr [esp + 02Ch]
mov ecx, dword ptr [esi + 0A00h]
lea edx, [esi + 0Bh]
push edx
push ecx
push 041A00000h
lea edx, [esp + 030h]
push edx
lea ecx, [esp + 040h]
push ecx
push eax
lea edx, [esp + 054h]
push edx
mov dword ptr [esp + 04Ch], ebp
mov dword ptr [esp + 050h], 040600000h
mov dword ptr [esp + 054h], 0BE99999Ah
call near ptr _ZmlRK7CMatrixRK7CVector
add esp, 0Ch
push eax
call near ptr sub_6c45b0
add esp, 01Ch
loc_6c54ff:
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
test byte ptr [esi + 042Bh], 1
je near ptr loc_6c55b8
mov eax, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [eax + 0D0h]
lea edi, [esi + 0838h]
loc_6c5524:
fld dword ptr [edi + 040h]
push 1
fdiv dword ptr [edi + 050h]
lea ecx, [esp + 018h]
push ecx
push ebp
mov ecx, ebx
fsubr dword ptr ds:[fOne]
fld dword ptr [edi - 064h]
fsub st(0), st(1)
fld dword ptr ds:[fOne]
fsub st(0), st(2)
fdivp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fstp st(0)
call near ptr _ZN17CVehicleModelInfo12GetWheelPosnEiR7CVectorb
mov edx, dword ptr [esi + 0384h]
fld dword ptr [esp + 01Ch]
fadd dword ptr [edx + 0B8h]
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6c557e
fld dword ptr [esp + 010h]
fmul dword ptr [edi + 040h]
fsubp st(1), st(0)
loc_6c557e:
fcom dword ptr [edi]
fnstsw ax
test ah, 041h
je short loc_6c55a6
test dword ptr [esi + 040h], 04000000h
je short loc_6c559c
test dword ptr [esi + 038Ch], 020000h
jne short loc_6c55a6
loc_6c559c:
fsub dword ptr [edi]
fmul dword ptr ds:[unk_858f34]
fadd dword ptr [edi]
loc_6c55a6:
fstp dword ptr [edi]
inc ebp
add edi, 4
cmp ebp, 4
jl near ptr loc_6c5524
xor ebp, ebp
pop edi
loc_6c55b8:
push 1
push 4
mov ecx, esi
call near ptr _ZN11CAutomobile17UpdateWheelMatrixEii
push 1
push 7
mov ecx, esi
call near ptr _ZN11CAutomobile17UpdateWheelMatrixEii
push 1
push 2
mov ecx, esi
call near ptr _ZN11CAutomobile17UpdateWheelMatrixEii
push 1
push 5
mov ecx, esi
call near ptr _ZN11CAutomobile17UpdateWheelMatrixEii
mov ax, word ptr [esi + 022h]
cmp ax, 01D1h
je short loc_6c5605
cmp ax, 01F5h
je short loc_6c5605
push 03F800000h
push 03F800000h
mov ecx, esi
call near ptr _ZN11CAutomobile16DoHeliDustEffectEff
loc_6c5605:
mov cx, word ptr [esi + 022h]
cmp cx, 01D5h
je short loc_6c563a
cmp cx, 01BFh
je short loc_6c563a
cmp cx, 01E7h
je short loc_6c563a
cmp cx, 01E8h
je short loc_6c563a
cmp cx, 01F1h
je short loc_6c563a
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 084Ch]
jmp short loc_6c564c
loc_6c563a:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 084Ch]
fmul dword ptr ds:[unk_8d33a0]
loc_6c564c:
fsubr dword ptr [esi + 09A0h]
fstp dword ptr [esi + 09A0h]
fld dword ptr [esi + 09A0h]
fcomp dword ptr ds:[unk_863234]
fnstsw ax
test ah, 5
jp short loc_6c568a
fld dword ptr [esi + 09A0h]
loc_6c5671:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[unk_863234]
fnstsw ax
test ah, 5
jnp short loc_6c5671
fstp dword ptr [esi + 09A0h]
loc_6c568a:
cmp cx, 01A1h
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 084Ch]
jne short loc_6c56a1
db 0DCh,0C0h ; fadd st(0), st(0)
jmp short loc_6c56a7
loc_6c56a1:
fmul dword ptr ds:[unk_858f54]
loc_6c56a7:
fsubr dword ptr [esi + 09A4h]
fstp dword ptr [esi + 09A4h]
fld dword ptr [esi + 09A4h]
fcomp dword ptr ds:[_twoPi]
fnstsw ax
test ah, 041h
jne short loc_6c56e9
fld dword ptr [esi + 09A4h]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6c56d0:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_twoPi]
fnstsw ax
test ah, 041h
je short loc_6c56d0
fstp dword ptr [esi + 09A4h]
loc_6c56e9:
mov eax, dword ptr [esi + 0678h]
cmp eax, ebp
je short loc_6c5756
push ebp
add eax, 010h
push eax
lea ecx, [esp + 048h]
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
mov eax, dword ptr [esp + 070h]
mov ecx, dword ptr [esp + 074h]
mov edx, dword ptr [esp + 078h]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esi + 09A0h]
mov dword ptr [esp + 014h], ecx
push eax
lea ecx, [esp + 044h]
mov dword ptr [esp + 01Ch], edx
call near ptr _ZN7CMatrix10SetRotateZEf
fld dword ptr [esp + 070h]
fadd dword ptr [esp + 010h]
lea ecx, [esp + 040h]
fstp dword ptr [esp + 070h]
fld dword ptr [esp + 074h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 074h]
fld dword ptr [esp + 078h]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 078h]
call near ptr _ZNK7CMatrix8UpdateRWEv
loc_6c5756:
mov eax, dword ptr [esi + 067Ch]
cmp eax, ebp
je short loc_6c57c3
push ebp
add eax, 010h
push eax
lea ecx, [esp + 048h]
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
mov ecx, dword ptr [esp + 070h]
mov edx, dword ptr [esp + 074h]
mov eax, dword ptr [esp + 078h]
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr [esi + 09A0h]
push ecx
lea ecx, [esp + 044h]
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 01Ch], eax
call near ptr _ZN7CMatrix10SetRotateZEf
fld dword ptr [esp + 070h]
fadd dword ptr [esp + 010h]
lea ecx, [esp + 040h]
fstp dword ptr [esp + 070h]
fld dword ptr [esp + 074h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 074h]
fld dword ptr [esp + 078h]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 078h]
call near ptr _ZNK7CMatrix8UpdateRWEv
loc_6c57c3:
mov eax, dword ptr [esi + 0680h]
cmp eax, ebp
je short loc_6c5830
push ebp
add eax, 010h
push eax
lea ecx, [esp + 048h]
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
mov edx, dword ptr [esp + 070h]
mov ecx, dword ptr [esp + 078h]
mov eax, dword ptr [esp + 074h]
mov dword ptr [esp + 010h], edx
mov edx, dword ptr [esi + 09A4h]
mov dword ptr [esp + 018h], ecx
push edx
lea ecx, [esp + 044h]
mov dword ptr [esp + 018h], eax
call near ptr _ZN7CMatrix10SetRotateXEf
fld dword ptr [esp + 070h]
fadd dword ptr [esp + 010h]
lea ecx, [esp + 040h]
fstp dword ptr [esp + 070h]
fld dword ptr [esp + 074h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 074h]
fld dword ptr [esp + 078h]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 078h]
call near ptr _ZNK7CMatrix8UpdateRWEv
loc_6c5830:
mov eax, dword ptr [esi + 0684h]
cmp eax, ebp
je short loc_6c589d
push ebp
add eax, 010h
push eax
lea ecx, [esp + 048h]
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
mov eax, dword ptr [esp + 070h]
mov ecx, dword ptr [esp + 074h]
mov edx, dword ptr [esp + 078h]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esi + 09A4h]
mov dword ptr [esp + 014h], ecx
push eax
lea ecx, [esp + 044h]
mov dword ptr [esp + 01Ch], edx
call near ptr _ZN7CMatrix10SetRotateXEf
fld dword ptr [esp + 070h]
fadd dword ptr [esp + 010h]
lea ecx, [esp + 040h]
fstp dword ptr [esp + 070h]
fld dword ptr [esp + 074h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 074h]
fld dword ptr [esp + 078h]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 078h]
call near ptr _ZNK7CMatrix8UpdateRWEv
loc_6c589d:
push 2
push esi
call near ptr _ZN8CShadows21StoreShadowForVehicleEP8CVehicle12VEH_SHD_TYPE
add esp, 8
lea ecx, [esp + 040h]
mov dword ptr [esp + 090h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov ecx, dword ptr [esp + 088h]
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 088h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
