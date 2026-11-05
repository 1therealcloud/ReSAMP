.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPed__GetWantedLevel:near
extern CTaskComplexMoveGoToPointAndStandStill__ctor:near
extern CVector__Scale_0:near
extern _Z13FindPlayerPedi:near
extern _Z15FindPlayerCoorsi:near
extern _Z15FindPlayerSpeedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern _ZN17CTaskComplexBeCopC2EihP5CTask:near
extern _ZN5CTasknwEj:near
extern _ZN6CCarAI21AddPoliceCarOccupantsEP8CVehicleb:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld19FindGroundZForCoordEff:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN9CSetPiece19TryToGenerateCopCarE9CVector2DS0_:near
extern _ZN9CSetPiece19TryToGenerateCopPedE9CVector2D:near
extern _eh_handler_499a80:near
extern fZero:byte
extern sub_4997a0:near
extern sub_4997e0:near
extern sub_499820:near
extern sub_499860:near
extern unk_858c84:byte
extern unk_86fc84:byte
extern unk_86fc88:byte
public _ZN9CSetPiece6UpdateEv
public loc_499ac2
public loc_499b6c
public loc_499c35
public loc_499ce4
public loc_499d8f
public loc_499db6
public loc_499f1e
public loc_49a02d
public loc_49a144
public loc_49a17d
public loc_49a29e
public loc_49a2a0
public loc_49a2d6
public loc_49a2d8
public loc_49a3e9
public loc_49a3eb
public loc_49a420
public loc_49a422
public loc_49a459
public loc_49a481
public loc_49a5fb
public loc_49a6fa
public loc_49a86e
public loc_49a953
public loc_49a968
public loc_49a9ac
public def_499B65
public jpt_499B65
.text segment byte public use32 'CODE'
_ZN9CSetPiece6UpdateEv:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
push -1
push offset _eh_handler_499a80
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 01BCh
push ebx
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi]
xor ebp, ebp
cmp eax, ebp
push edi
je short loc_499ac2
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 09C40h
cmp ecx, eax
db 0Fh,086h,0FDh,0Eh,00h,00h ; jbe 0x49a9bf
loc_499ac2:
or ebx, 0FFFFFFFFh
lea eax, [esp + 028h]
push ebx
push eax
call near ptr _Z15FindPlayerCoorsi
movsx ecx, word ptr [esi + 4]
mov dword ptr [esp + 01Ch], ecx
add esp, 8
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c84]
fcomp dword ptr [esp + 028h]
fnstsw ax
test ah, 041h
db 0Fh,084h,0CBh,0Eh,00h,00h ; je 0x49a9bf
movsx edx, word ptr [esi + 8]
mov dword ptr [esp + 014h], edx
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c84]
fcomp dword ptr [esp + 028h]
fnstsw ax
test ah, 5
db 0Fh,08Bh,0AAh,0Eh,00h,00h ; jnp 0x49a9bf
movsx eax, word ptr [esi + 6]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c84]
fcomp dword ptr [esp + 02Ch]
fnstsw ax
test ah, 041h
db 0Fh,084h,089h,0Eh,00h,00h ; je 0x49a9bf
movsx ecx, word ptr [esi + 0Ah]
mov dword ptr [esp + 014h], ecx
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c84]
fcomp dword ptr [esp + 02Ch]
fnstsw ax
test ah, 5
db 0Fh,08Bh,068h,0Eh,00h,00h ; jnp 0x49a9bf
movzx eax, byte ptr [esi + 01Ch]
dec eax
cmp eax, 7
db 0Fh,087h,05Ah,0Eh,00h,00h ; ja 0x49a9bf
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x49a9d8]
dd offset jpt_499B65
loc_499b6c:
push ebx
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr CPed__GetWantedLevel
cmp eax, 1
jl near ptr def_499B65
push ebp
push ebx
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
jne near ptr def_499B65
lea edx, [esp + 0A8h]
push edx
mov ecx, esi
call near ptr sub_499820
mov edi, eax
lea eax, [esp + 0C8h]
push eax
mov ecx, esi
call near ptr sub_4997a0
mov ecx, dword ptr [edi + 4]
mov edx, dword ptr [edi]
push ecx
mov ecx, dword ptr [eax + 4]
push edx
mov edx, dword ptr [eax]
push ecx
push edx
mov ecx, esi
call near ptr _ZN9CSetPiece19TryToGenerateCopCarE9CVector2DS0_
mov edi, eax
cmp edi, ebp
je near ptr def_499B65
lea eax, [esp + 0B8h]
push eax
mov ecx, esi
call near ptr sub_499860
lea ecx, [esp + 058h]
push ecx
mov ecx, esi
mov ebx, eax
call near ptr sub_4997e0
mov edx, dword ptr [ebx + 4]
mov ecx, dword ptr [ebx]
push edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax]
push ecx
push edx
push eax
mov ecx, esi
call near ptr _ZN9CSetPiece19TryToGenerateCopCarE9CVector2DS0_
mov ebp, eax
test ebp, ebp
je near ptr loc_499d8f
mov cl, byte ptr [edi + 036h]
and cl, 7
or cl, 018h
mov byte ptr [edi + 036h], cl
mov byte ptr [edi + 03D0h], 4
mov al, byte ptr [esi + 01Ch]
mov bl, 8
db 03Ah,0C3h ; cmp al, bl
jne short loc_499c35
mov byte ptr [edi + 03D0h], 018h
loc_499c35:
movzx edx, byte ptr [edi + 03D0h]
mov dword ptr [esp + 014h], edx
mov byte ptr [edi + 03B9h], 1
mov byte ptr [edi + 03BAh], 018h
fild dword ptr [esp + 014h]
lea edx, [edi + 03ECh]
mov dword ptr [esp + 024h], 0
push 0
fstp dword ptr [edi + 03C8h]
movsx eax, word ptr [esi + 014h]
movsx ecx, word ptr [esi + 016h]
mov dword ptr [esp + 018h], eax
push edi
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], ecx
fmul dword ptr ds:[unk_858c84]
fstp dword ptr [esp + 024h]
fild dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 024h]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858c84]
fstp dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 028h]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, 061A8h
mov dword ptr [edi + 04D0h], ecx
call near ptr _ZN6CCarAI21AddPoliceCarOccupantsEP8CVehicleb
mov dl, byte ptr [ebp + 036h]
and dl, 7
or dl, 018h
mov byte ptr [ebp + 036h], dl
mov byte ptr [ebp + 03D0h], 4
mov al, byte ptr [esi + 01Ch]
add esp, 8
db 03Ah,0C3h ; cmp al, bl
jne short loc_499ce4
mov byte ptr [ebp + 03D0h], 018h
loc_499ce4:
movzx eax, byte ptr [ebp + 03D0h]
mov dword ptr [esp + 014h], eax
mov byte ptr [ebp + 03B9h], 1
mov byte ptr [ebp + 03BAh], 018h
fild dword ptr [esp + 014h]
lea eax, [ebp + 03ECh]
mov dword ptr [esp + 024h], 0
push 0
fstp dword ptr [ebp + 03C8h]
movsx ecx, word ptr [esi + 018h]
movsx edx, word ptr [esi + 01Ah]
mov dword ptr [esp + 018h], ecx
push ebp
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], edx
fmul dword ptr ds:[unk_858c84]
fstp dword ptr [esp + 024h]
fild dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 024h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858c84]
fstp dword ptr [esp + 028h]
mov edx, dword ptr [esp + 028h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, 061A8h
mov dword ptr [ebp + 04D0h], edx
call near ptr _ZN6CCarAI21AddPoliceCarOccupantsEP8CVehicleb
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add esp, 8
mov dword ptr [esi], eax
mov ecx, dword ptr [esp + 01CCh]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebp
pop ebx
mov esp, ebp
pop ebp
ret
loc_499d8f:
push edi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov edx, dword ptr [edi]
add esp, 4
push 1
mov ecx, edi
call dword ptr [edx]
mov ecx, dword ptr [esp + 01CCh]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebp
pop ebx
mov esp, ebp
pop ebp
ret
loc_499db6:
push ebx
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr CPed__GetWantedLevel
cmp eax, 2
jl near ptr def_499B65
push ebp
push ebx
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je near ptr def_499B65
movsx eax, word ptr [esi + 0Ch]
movsx ecx, word ptr [esi + 0Eh]
mov dword ptr [esp + 014h], eax
lea edx, [esp + 0F0h]
push ebx
fild dword ptr [esp + 018h]
mov dword ptr [esp + 018h], ecx
push edx
fmul dword ptr ds:[unk_858c84]
fstp dword ptr [esp + 018h]
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858c84]
fstp dword ptr [esp + 01Ch]
call near ptr _Z15FindPlayerCoorsi
push ebx
mov edi, eax
call near ptr _Z15FindPlayerSpeedi
mov ebp, eax
lea eax, [esp + 0114h]
push ebx
push eax
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [eax + 4]
fsub dword ptr [esp + 028h]
push ebx
fstp dword ptr [esp + 02Ch]
call near ptr _Z15FindPlayerSpeedi
fld dword ptr [esp + 02Ch]
fmul dword ptr [eax + 4]
add esp, 018h
fld dword ptr [edi]
fsub dword ptr [esp + 010h]
fmul dword ptr [ebp]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr def_499B65
lea ecx, [esp + 0D8h]
push ecx
mov ecx, esi
call near ptr sub_499820
lea edx, [esp + 060h]
push edx
mov ecx, esi
mov edi, eax
call near ptr sub_4997a0
mov ecx, dword ptr [edi + 4]
mov edx, dword ptr [edi]
push ecx
mov ecx, dword ptr [eax + 4]
push edx
mov edx, dword ptr [eax]
push ecx
push edx
mov ecx, esi
call near ptr _ZN9CSetPiece19TryToGenerateCopCarE9CVector2DS0_
mov edi, eax
test edi, edi
je near ptr def_499B65
mov al, byte ptr [edi + 036h]
and al, 7
or al, 018h
mov byte ptr [edi + 036h], al
mov eax, dword ptr [edi + 014h]
mov byte ptr [edi + 03D0h], 010h
mov byte ptr [edi + 03B9h], 3
mov byte ptr [edi + 03BAh], 01Ah
mov byte ptr [edi + 03BBh], 9
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, 064h
add eax, 010h
push 03F2AAAABh
mov dword ptr [edi + 03BCh], ecx
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push eax
lea eax, [esp + 0170h]
add edx, 02710h
push eax
mov dword ptr [edi + 04D0h], edx
call near ptr CVector__Scale_0
mov edx, dword ptr [eax]
lea ecx, [edi + 044h]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
jmp near ptr loc_49a9ac
loc_499f1e:
push ebx
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr CPed__GetWantedLevel
cmp eax, 2
jl near ptr def_499B65
push ebp
push ebx
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je near ptr def_499B65
movsx edx, word ptr [esi + 0Ch]
movsx eax, word ptr [esi + 0Eh]
mov dword ptr [esp + 010h], edx
lea ecx, [esp + 0120h]
push ebx
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], eax
push ecx
fmul dword ptr ds:[unk_858c84]
fstp dword ptr [esp + 01Ch]
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858c84]
fstp dword ptr [esp + 018h]
call near ptr _Z15FindPlayerCoorsi
push ebx
mov edi, eax
call near ptr _Z15FindPlayerSpeedi
lea edx, [esp + 01A4h]
push ebx
push edx
mov ebp, eax
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [eax + 4]
fsub dword ptr [esp + 024h]
push ebx
fstp dword ptr [esp + 028h]
call near ptr _Z15FindPlayerSpeedi
fld dword ptr [esp + 028h]
fmul dword ptr [eax + 4]
add esp, 018h
fld dword ptr [edi]
fsub dword ptr [esp + 014h]
fmul dword ptr [ebp]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr def_499B65
lea eax, [esp + 0E8h]
push eax
mov ecx, esi
call near ptr sub_499820
lea ecx, [esp + 070h]
push ecx
mov ecx, esi
mov edi, eax
call near ptr sub_4997a0
mov edx, dword ptr [edi + 4]
mov ecx, dword ptr [edi]
push edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax]
push ecx
push edx
push eax
mov ecx, esi
call near ptr _ZN9CSetPiece19TryToGenerateCopCarE9CVector2DS0_
mov edi, eax
test edi, edi
je near ptr def_499B65
mov cl, byte ptr [edi + 036h]
and cl, 7
or cl, 018h
mov byte ptr [edi + 036h], cl
mov byte ptr [edi + 03BBh], 9
lea ecx, [esp + 0138h]
jmp near ptr loc_49a953
loc_49a02d:
push ebx
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr CPed__GetWantedLevel
cmp eax, 1
jl near ptr def_499B65
push ebp
push ebx
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
jne near ptr def_499B65
lea edx, [esp + 0B0h]
push edx
mov ecx, esi
call near ptr sub_4997a0
mov ecx, dword ptr [eax + 4]
mov edx, dword ptr [eax]
push ecx
push edx
mov ecx, esi
call near ptr _ZN9CSetPiece19TryToGenerateCopPedE9CVector2D
mov edi, eax
cmp edi, ebp
je near ptr def_499B65
movsx eax, word ptr [esi + 016h]
movsx ecx, word ptr [esi + 014h]
mov dword ptr [esp + 010h], eax
sub esp, 8
fild dword ptr [esp + 018h]
mov dword ptr [esp + 018h], ecx
fmul dword ptr ds:[unk_858c84]
fstp dword ptr [esp + 4]
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858c84]
fstp dword ptr [esp]
call near ptr _ZN6CWorld19FindGroundZForCoordEff
fstp dword ptr [esp + 01Ch]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov ecx, dword ptr [edi + 0470h]
add edx, 02710h
or ecx, 040h
push 028h
mov dword ptr [edi + 054Ch], edx
mov dword ptr [edi + 0470h], ecx
call near ptr _ZN5CTasknwEj
add esp, 0Ch
mov dword ptr [esp + 018h], eax
cmp eax, ebp
mov dword ptr [esp + 01D4h], ebp
je short loc_49a144
movsx ecx, word ptr [esi + 016h]
movsx edx, word ptr [esi + 014h]
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr [esp + 014h]
push ebp
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], edx
mov edx, dword ptr ds:[unk_86fc88]
push ebp
fmul dword ptr ds:[unk_858c84]
push edx
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 048h], ecx
mov ecx, dword ptr ds:[unk_86fc84]
push ecx
fmul dword ptr ds:[unk_858c84]
lea edx, [esp + 044h]
push edx
fstp dword ptr [esp + 048h]
push 6
mov ecx, eax
fstp dword ptr [esp + 050h]
call near ptr CTaskComplexMoveGoToPointAndStandStill__ctor
mov ebp, eax
loc_49a144:
push 050h
mov dword ptr [esp + 01D8h], ebx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 01D4h], 1
je near ptr loc_49a420
push ebp
push 0
push 4
mov ecx, eax
call near ptr _ZN17CTaskComplexBeCopC2EihP5CTask
jmp near ptr loc_49a422
loc_49a17d:
push ebx
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr CPed__GetWantedLevel
cmp eax, 1
jl near ptr def_499B65
push ebp
push ebx
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
jne near ptr def_499B65
lea ecx, [esp + 080h]
push ecx
mov ecx, esi
call near ptr sub_4997a0
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax]
push edx
push eax
mov ecx, esi
call near ptr _ZN9CSetPiece19TryToGenerateCopPedE9CVector2D
mov ebp, eax
test ebp, ebp
je near ptr def_499B65
movsx ecx, word ptr [esi + 016h]
movsx edx, word ptr [esi + 014h]
mov dword ptr [esp + 010h], ecx
sub esp, 8
fild dword ptr [esp + 018h]
mov dword ptr [esp + 018h], edx
fmul dword ptr ds:[unk_858c84]
fstp dword ptr [esp + 4]
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858c84]
fstp dword ptr [esp]
call near ptr _ZN6CWorld19FindGroundZForCoordEff
fstp dword ptr [esp + 01Ch]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 02710h
mov dword ptr [ebp + 054Ch], eax
mov eax, dword ptr [ebp + 0470h]
mov ebx, 040h
or eax, ebx
push 028h
mov dword ptr [ebp + 0470h], eax
call near ptr _ZN5CTasknwEj
add esp, 0Ch
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 01D4h], 2
je short loc_49a29e
movsx ecx, word ptr [esi + 016h]
movsx edx, word ptr [esi + 014h]
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr [esp + 014h]
push 0
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], edx
mov edx, dword ptr ds:[unk_86fc88]
push 0
fmul dword ptr ds:[unk_858c84]
push edx
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 054h], ecx
mov ecx, dword ptr ds:[unk_86fc84]
push ecx
fmul dword ptr ds:[unk_858c84]
lea edx, [esp + 050h]
push edx
fstp dword ptr [esp + 054h]
push 6
mov ecx, eax
fstp dword ptr [esp + 05Ch]
call near ptr CTaskComplexMoveGoToPointAndStandStill__ctor
mov edi, eax
jmp short loc_49a2a0
loc_49a29e:
xor edi, edi
loc_49a2a0:
push 050h
mov dword ptr [esp + 01D8h], 0FFFFFFFFh
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 01D4h], 3
je short loc_49a2d6
push edi
push 0
push 4
mov ecx, eax
call near ptr _ZN17CTaskComplexBeCopC2EihP5CTask
jmp short loc_49a2d8
loc_49a2d6:
xor eax, eax
loc_49a2d8:
mov ecx, dword ptr [ebp + 047Ch]
push 0
push 3
push eax
add ecx, 4
mov dword ptr [esp + 01E0h], 0FFFFFFFFh
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
lea eax, [esp + 0D0h]
push eax
mov ecx, esi
call near ptr sub_4997e0
mov ecx, dword ptr [eax + 4]
mov edx, dword ptr [eax]
push ecx
push edx
mov ecx, esi
call near ptr _ZN9CSetPiece19TryToGenerateCopPedE9CVector2D
mov edi, eax
test edi, edi
je near ptr loc_49a459
movsx eax, word ptr [esi + 01Ah]
movsx ecx, word ptr [esi + 018h]
mov dword ptr [esp + 010h], eax
sub esp, 8
fild dword ptr [esp + 018h]
mov dword ptr [esp + 018h], ecx
fmul dword ptr ds:[unk_858c84]
fstp dword ptr [esp + 4]
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858c84]
fstp dword ptr [esp]
call near ptr _ZN6CWorld19FindGroundZForCoordEff
fstp dword ptr [esp + 01Ch]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov ebp, dword ptr [edi + 0470h]
add edx, 02710h
or ebp, ebx
push 028h
mov dword ptr [edi + 054Ch], edx
mov dword ptr [edi + 0470h], ebp
call near ptr _ZN5CTasknwEj
add esp, 0Ch
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 01D4h], 4
je short loc_49a3e9
movsx ecx, word ptr [esi + 016h]
movsx edx, word ptr [esi + 014h]
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr [esp + 014h]
push 0
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], edx
mov edx, dword ptr ds:[unk_86fc88]
push 0
fmul dword ptr ds:[unk_858c84]
push edx
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 060h], ecx
mov ecx, dword ptr ds:[unk_86fc84]
push ecx
fmul dword ptr ds:[unk_858c84]
lea edx, [esp + 05Ch]
push edx
fstp dword ptr [esp + 060h]
push 6
mov ecx, eax
fstp dword ptr [esp + 068h]
call near ptr CTaskComplexMoveGoToPointAndStandStill__ctor
mov ebp, eax
jmp short loc_49a3eb
loc_49a3e9:
xor ebp, ebp
loc_49a3eb:
or ebx, 0FFFFFFFFh
push 050h
mov dword ptr [esp + 01D8h], ebx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 01D4h], 5
je short loc_49a420
push ebp
push 0
push 4
mov ecx, eax
call near ptr _ZN17CTaskComplexBeCopC2EihP5CTask
jmp short loc_49a422
loc_49a420:
xor eax, eax
loc_49a422:
mov ecx, dword ptr [edi + 047Ch]
push 0
push 3
push eax
add ecx, 4
mov dword ptr [esp + 01E0h], ebx
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi], eax
mov ecx, dword ptr [esp + 01CCh]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebp
pop ebx
mov esp, ebp
pop ebp
ret
loc_49a459:
push ebp
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov edx, dword ptr [ebp]
add esp, 4
push 1
mov ecx, ebp
call dword ptr [edx]
mov ecx, dword ptr [esp + 01CCh]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebp
pop ebx
mov esp, ebp
pop ebp
ret
loc_49a481:
push ebx
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr CPed__GetWantedLevel
cmp eax, 2
jl near ptr def_499B65
push ebp
push ebx
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je near ptr def_499B65
movsx eax, word ptr [esi + 0Ch]
movsx ecx, word ptr [esi + 0Eh]
mov dword ptr [esp + 010h], eax
lea edx, [esp + 0180h]
push ebx
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], ecx
push edx
fmul dword ptr ds:[unk_858c84]
fstp dword ptr [esp + 01Ch]
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858c84]
fstp dword ptr [esp + 018h]
call near ptr _Z15FindPlayerCoorsi
push ebx
mov edi, eax
call near ptr _Z15FindPlayerSpeedi
mov ebp, eax
lea eax, [esp + 015Ch]
push ebx
push eax
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [eax + 4]
fsub dword ptr [esp + 024h]
push ebx
fstp dword ptr [esp + 028h]
call near ptr _Z15FindPlayerSpeedi
fld dword ptr [esp + 028h]
fmul dword ptr [eax + 4]
add esp, 018h
fld dword ptr [edi]
mov bl, 9
fsub dword ptr [esp + 014h]
fmul dword ptr [ebp]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_49a5fb
lea ecx, [esp + 090h]
push ecx
mov ecx, esi
call near ptr sub_499820
lea edx, [esp + 0C0h]
push edx
mov ecx, esi
mov edi, eax
call near ptr sub_4997a0
mov ecx, dword ptr [edi + 4]
mov edx, dword ptr [edi]
push ecx
mov ecx, dword ptr [eax + 4]
push edx
mov edx, dword ptr [eax]
push ecx
push edx
mov ecx, esi
call near ptr _ZN9CSetPiece19TryToGenerateCopCarE9CVector2DS0_
mov edi, eax
test edi, edi
je near ptr loc_49a5fb
mov al, byte ptr [edi + 036h]
and al, 7
or al, 018h
mov byte ptr [edi + 036h], al
mov eax, dword ptr [edi + 014h]
mov byte ptr [edi + 03D0h], 010h
mov byte ptr [edi + 03B9h], 3
mov byte ptr [edi + 03BAh], 01Ah
mov byte ptr [edi + 03BBh], bl
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, 064h
add eax, 010h
push 03F2AAAABh
mov dword ptr [edi + 03BCh], ecx
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push eax
lea eax, [esp + 01B8h]
add edx, 02710h
push eax
mov dword ptr [edi + 04D0h], edx
call near ptr CVector__Scale_0
mov edx, dword ptr [eax]
lea ecx, [edi + 044h]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
push 0
push edi
mov dword ptr [ecx + 8], eax
call near ptr _ZN6CCarAI21AddPoliceCarOccupantsEP8CVehicleb
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add esp, 014h
mov dword ptr [esi], ecx
loc_49a5fb:
movsx edx, word ptr [esi + 010h]
movsx eax, word ptr [esi + 012h]
mov dword ptr [esp + 010h], edx
lea ecx, [esp + 0FCh]
push -1
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], eax
push ecx
fmul dword ptr ds:[unk_858c84]
fstp dword ptr [esp + 01Ch]
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858c84]
fstp dword ptr [esp + 018h]
call near ptr _Z15FindPlayerCoorsi
push -1
mov edi, eax
call near ptr _Z15FindPlayerSpeedi
lea edx, [esp + 0120h]
push -1
push edx
mov ebp, eax
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [eax + 4]
fsub dword ptr [esp + 024h]
push -1
fstp dword ptr [esp + 028h]
call near ptr _Z15FindPlayerSpeedi
fld dword ptr [esp + 028h]
fmul dword ptr [eax + 4]
add esp, 018h
fld dword ptr [edi]
fsub dword ptr [esp + 014h]
fmul dword ptr [ebp]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr def_499B65
lea eax, [esp + 0A0h]
push eax
mov ecx, esi
call near ptr sub_499860
lea ecx, [esp + 0E0h]
push ecx
mov ecx, esi
mov edi, eax
call near ptr sub_4997e0
mov edx, dword ptr [edi + 4]
mov ecx, dword ptr [edi]
push edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax]
push ecx
push edx
push eax
mov ecx, esi
call near ptr _ZN9CSetPiece19TryToGenerateCopCarE9CVector2DS0_
mov edi, eax
test edi, edi
je near ptr def_499B65
mov cl, byte ptr [edi + 036h]
and cl, 7
or cl, 018h
mov byte ptr [edi + 036h], cl
mov byte ptr [edi + 03D0h], 010h
mov byte ptr [edi + 03B9h], 3
mov byte ptr [edi + 03BAh], 01Ah
mov byte ptr [edi + 03BBh], bl
lea ecx, [esp + 012Ch]
jmp near ptr loc_49a968
loc_49a6fa:
push ebx
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr CPed__GetWantedLevel
cmp eax, 2
jl near ptr def_499B65
push ebp
push ebx
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je near ptr def_499B65
movsx edx, word ptr [esi + 0Ch]
movsx eax, word ptr [esi + 0Eh]
mov dword ptr [esp + 010h], edx
lea ecx, [esp + 0144h]
push ebx
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], eax
push ecx
fmul dword ptr ds:[unk_858c84]
fstp dword ptr [esp + 01Ch]
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858c84]
fstp dword ptr [esp + 018h]
call near ptr _Z15FindPlayerCoorsi
push ebx
mov edi, eax
call near ptr _Z15FindPlayerSpeedi
lea edx, [esp + 0168h]
push ebx
push edx
mov ebp, eax
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [eax + 4]
fsub dword ptr [esp + 024h]
push ebx
fstp dword ptr [esp + 028h]
call near ptr _Z15FindPlayerSpeedi
fld dword ptr [esp + 028h]
fmul dword ptr [eax + 4]
add esp, 018h
fld dword ptr [edi]
mov bl, 9
fsub dword ptr [esp + 014h]
fmul dword ptr [ebp]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_49a86e
lea eax, [esp + 068h]
push eax
mov ecx, esi
call near ptr sub_499820
lea ecx, [esp + 078h]
push ecx
mov ecx, esi
mov edi, eax
call near ptr sub_4997a0
mov edx, dword ptr [edi + 4]
mov ecx, dword ptr [edi]
push edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax]
push ecx
push edx
push eax
mov ecx, esi
call near ptr _ZN9CSetPiece19TryToGenerateCopCarE9CVector2DS0_
mov edi, eax
test edi, edi
je near ptr loc_49a86e
mov cl, byte ptr [edi + 036h]
and cl, 7
or cl, 018h
mov byte ptr [edi + 036h], cl
mov byte ptr [edi + 03D0h], 010h
mov byte ptr [edi + 03B9h], 2
mov byte ptr [edi + 03BAh], 3
mov byte ptr [edi + 03BBh], bl
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, 064h
mov dword ptr [edi + 03BCh], edx
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 02710h
mov dword ptr [edi + 04D0h], eax
mov eax, dword ptr [edi + 014h]
push 03F2AAAABh
add eax, 010h
push eax
lea ecx, [esp + 017Ch]
push ecx
call near ptr CVector__Scale_0
mov ecx, dword ptr [eax]
lea edx, [edi + 044h]
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [eax + 8]
push 0
push edi
mov dword ptr [edx + 8], eax
call near ptr _ZN6CCarAI21AddPoliceCarOccupantsEP8CVehicleb
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add esp, 014h
mov dword ptr [esi], ecx
loc_49a86e:
movsx edx, word ptr [esi + 010h]
movsx eax, word ptr [esi + 012h]
mov dword ptr [esp + 010h], edx
lea ecx, [esp + 018Ch]
push -1
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], eax
push ecx
fmul dword ptr ds:[unk_858c84]
fstp dword ptr [esp + 01Ch]
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858c84]
fstp dword ptr [esp + 018h]
call near ptr _Z15FindPlayerCoorsi
push -1
mov edi, eax
call near ptr _Z15FindPlayerSpeedi
lea edx, [esp + 01B0h]
push -1
push edx
mov ebp, eax
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [eax + 4]
fsub dword ptr [esp + 024h]
push -1
fstp dword ptr [esp + 028h]
call near ptr _Z15FindPlayerSpeedi
fld dword ptr [esp + 028h]
fmul dword ptr [eax + 4]
add esp, 018h
fld dword ptr [edi]
fsub dword ptr [esp + 014h]
fmul dword ptr [ebp]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr def_499B65
lea eax, [esp + 088h]
push eax
mov ecx, esi
call near ptr sub_499860
lea ecx, [esp + 098h]
push ecx
mov ecx, esi
mov edi, eax
call near ptr sub_4997e0
mov edx, dword ptr [edi + 4]
mov ecx, dword ptr [edi]
push edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax]
push ecx
push edx
push eax
mov ecx, esi
call near ptr _ZN9CSetPiece19TryToGenerateCopCarE9CVector2DS0_
mov edi, eax
test edi, edi
je near ptr def_499B65
mov cl, byte ptr [edi + 036h]
and cl, 7
or cl, 018h
mov byte ptr [edi + 036h], cl
mov byte ptr [edi + 03BBh], bl
lea ecx, [esp + 01BCh]
loc_49a953:
mov byte ptr [edi + 03D0h], 010h
mov byte ptr [edi + 03BAh], 3
mov byte ptr [edi + 03B9h], 2
loc_49a968:
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, 064h
mov dword ptr [edi + 03BCh], edx
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 02710h
mov dword ptr [edi + 04D0h], eax
mov eax, dword ptr [edi + 014h]
add eax, 010h
push 03F2AAAABh
push eax
push ecx
call near ptr CVector__Scale_0
mov ecx, dword ptr [eax]
lea edx, [edi + 044h]
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
loc_49a9ac:
push 0
push edi
call near ptr _ZN6CCarAI21AddPoliceCarOccupantsEP8CVehicleb
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add esp, 014h
mov dword ptr [esi], ecx
def_499B65:
mov ecx, dword ptr [esp + 01CCh]
pop edi
mov dword ptr fs:[0], ecx
pop esi
pop ebp
pop ebx
mov esp, ebp
pop ebp
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
jpt_499B65:
dd offset loc_499b6c
dd offset loc_499db6
dd offset loc_499f1e
dd offset loc_49a02d
dd offset loc_49a17d
dd offset loc_49a481
dd offset loc_49a6fa
dd offset loc_499b6c
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
