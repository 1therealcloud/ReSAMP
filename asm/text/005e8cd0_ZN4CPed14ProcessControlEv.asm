.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__MagnitudeSqr:near
extern CVector__Scale_0:near
extern CVector__Sub:near
extern _Z13FindPlayerPedi:near
extern _Z15FindPlayerCoorsi:near
extern _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi:near
extern _Z29GetAnimHierarchyFromSkinClumpP7RpClump:near
extern _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10FxSystem_c16CopyParentMatrixEv:near
extern _ZN10FxSystem_c17SetLocalParticlesEh:near
extern _ZN10FxSystem_c4PlayEv:near
extern _ZN11CPopulation14UpdatePedCountEP4CPedh:near
extern _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh:near
extern _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c:near
extern _ZN13CLocalisation5BloodEv:near
extern _ZN16CPedIntelligence12ProcessFirstEv:near
extern _ZN16CPedIntelligence7ProcessEv:near
extern _ZN18CVisibilityPlugins13GetClumpAlphaEP7RpClump:near
extern _ZN18CVisibilityPlugins13SetClumpAlphaEP7RpClumpi:near
extern _ZN23CAEPedWeaponAudioEntity13AddAudioEventEi:near
extern _ZN4CPed13PlayFootStepsEv:near
extern _ZN4CPed14UpdatePositionEv:near
extern _ZN4CPed15ProcessBuoyancyEv:near
extern _ZN4CPed20CalculateNewVelocityEv:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN5CGame8currAreaE:byte
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CWorld20bForceProcessControlE:byte
extern _ZN7CEntity15PruneReferencesEv:near
extern _ZN8CShadows18AddPermanentShadowEhP9RwTextureP7CVectorffffshhhfjf:near
extern _ZN9CPhysical11SkipPhysicsEv:near
extern _ZN9CPhysical14ProcessControlEv:near
extern _ZNK16CPedIntelligence11GetTaskSwimEv:near
extern _ZNK19CPedGroupMembership8IsMemberEPK4CPed:near
extern __CIpow:near
extern __ftol2:near
extern _rand:near
extern aMolotov_flame:byte
extern fOne:byte
extern fZero:byte
extern g_fxMan:byte
extern gpBloodPoolTex:byte
extern sub_4185c0:near
extern sub_4e2ee0:near
extern sub_4e6ae0:near
extern sub_5e8910:near
extern unk_858b38:byte
extern unk_858c4c:byte
extern unk_858c58:byte
extern unk_858ce8:byte
extern unk_858f4c:byte
extern unk_858fcc:byte
extern unk_8598b0:byte
extern unk_862e38:byte
extern unk_863e38:byte
extern unk_86c3c0:byte
extern unk_86c3c8:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_c092a8:byte
extern unk_c09928:byte
public _ZN4CPed14ProcessControlEv
public loc_5e8cf7
public loc_5e8d44
public loc_5e8dcd
public loc_5e8de6
public loc_5e8e31
public loc_5e8e49
public loc_5e8e69
public loc_5e8e7f
public loc_5e8eb4
public loc_5e8f48
public loc_5e8f54
public loc_5e8f79
public loc_5e8f7c
public loc_5e8f9e
public loc_5e9049
public loc_5e9054
public loc_5e90a0
public loc_5e90ab
public loc_5e90c3
public loc_5e910d
public loc_5e9140
public loc_5e914c
public loc_5e9152
public loc_5e918d
public loc_5e919e
public loc_5e91d7
public loc_5e920d
public loc_5e926b
public loc_5e92b8
public loc_5e92bf
public loc_5e92f2
public loc_5e932d
public loc_5e9358
public loc_5e9376
public loc_5e9382
public loc_5e9385
public loc_5e9473
public loc_5e9494
public loc_5e9498
public loc_5e949a
public loc_5e94a3
public loc_5e94da
public loc_5e951e
public loc_5e9529
.text segment byte public use32 'CODE'
_ZN4CPed14ProcessControlEv:
sub esp, 014h
push ebx
push ebp
push esi
mov esi, ecx
push edi
lea ecx, [esi + 0138h]
call near ptr sub_4e2ee0
mov eax, dword ptr [esi + 0598h]
test eax, eax
je short loc_5e8cf7
cmp eax, 1
jne near ptr loc_5e8de6
loc_5e8cf7:
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
lea ebx, [eax + esi*1 + 05A0h]
cmp dword ptr [ebx], 012h
jne near ptr loc_5e8de6
test byte ptr [esi + 0474h], 2
jne near ptr loc_5e8dcd
mov al, byte ptr [esi + 01Ch]
test al, al
jns near ptr loc_5e8dcd
mov eax, dword ptr [esi + 040h]
test ah, 1
je short loc_5e8d44
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence11GetTaskSwimEv
test eax, eax
jne near ptr loc_5e8dcd
loc_5e8d44:
mov eax, dword ptr [esi + 04F4h]
test eax, eax
je short loc_5e8dcd
mov eax, dword ptr [ebx + 018h]
test eax, eax
jne near ptr loc_5e8de6
mov eax, dword ptr [esi + 018h]
push eax
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
mov ebp, eax
push 018h
push ebp
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
push ebp
mov edi, eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
add esp, 010h
push 0
shl edi, 6
add eax, edi
push eax
lea ecx, [esp + 020h]
push ecx
push offset aMolotov_flame
mov ecx, offset g_fxMan
mov dword ptr [esp + 028h], 0
mov dword ptr [esp + 02Ch], 0
mov dword ptr [esp + 030h], 0
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
test eax, eax
mov dword ptr [ebx + 018h], eax
je short loc_5e8de6
push 1
mov ecx, eax
call near ptr _ZN10FxSystem_c17SetLocalParticlesEh
mov ecx, dword ptr [ebx + 018h]
call near ptr _ZN10FxSystem_c16CopyParentMatrixEv
mov ecx, dword ptr [ebx + 018h]
call near ptr _ZN10FxSystem_c4PlayEv
jmp short loc_5e8de6
loc_5e8dcd:
mov eax, dword ptr [ebx + 018h]
test eax, eax
je short loc_5e8de6
push eax
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
mov dword ptr [ebx + 018h], 0
loc_5e8de6:
test dword ptr [esi + 0478h], 0200000h
jne near ptr loc_5e9529
mov eax, dword ptr [esi + 0474h]
test ah, 010h
je short loc_5e8e31
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
jne near ptr loc_5e9529
lea edx, [esp + 018h]
push -1
push edx
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [eax + 8]
fcomp dword ptr ds:[unk_858f4c]
add esp, 8
fnstsw ax
test ah, 041h
je near ptr loc_5e9529
loc_5e8e31:
mov edx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
xor eax, eax
mov al, byte ptr [esi + 020h]
add eax, edx
test al, 01Fh
jne short loc_5e8e49
mov ecx, esi
call near ptr _ZN7CEntity15PruneReferencesEv
loc_5e8e49:
mov eax, dword ptr [esi + 018h]
push eax
call near ptr _ZN18CVisibilityPlugins13GetClumpAlphaEP7RpClump
mov cl, byte ptr [esi + 0470h]
add esp, 4
test cl, 8
je short loc_5e8e69
sub eax, 8
jns short loc_5e8e7f
xor eax, eax
jmp short loc_5e8e7f
loc_5e8e69:
cmp eax, 0FFh
jge short loc_5e8e7f
add eax, 010h
cmp eax, 0FFh
jle short loc_5e8e7f
mov eax, 0FFh
loc_5e8e7f:
mov ecx, dword ptr [esi + 018h]
push eax
push ecx
call near ptr _ZN18CVisibilityPlugins13SetClumpAlphaEP7RpClumpi
mov edi, dword ptr [esi + 0470h]
add esp, 8
test edi, edi
mov ebx, 047C34FFFh
jns near ptr loc_5e8f54
test byte ptr [esi + 046Ch], 1
jne short loc_5e8eb4
test edi, 080000h
je near ptr loc_5e8f54
loc_5e8eb4:
mov eax, dword ptr [esi + 0568h]
test eax, eax
jne near ptr loc_5e8f54
test edi, 0200000h
jne near ptr loc_5e8f54
cmp dword ptr [esi + 0588h], ebx
jne short loc_5e8f54
lea ecx, [esi + 044h]
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 5
jp short loc_5e8f54
mov eax, dword ptr [esi + 058Ch]
test eax, eax
je short loc_5e8f48
movsx edx, word ptr [eax + 022h]
mov ecx, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx edx, word ptr [esi + 022h]
mov ecx, dword ptr [ecx + 014h]
mov eax, dword ptr [eax + 014h]
mov edx, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [edx + 014h]
mov edi, dword ptr [esi + 014h]
push 0
push 0
push 0
push offset unk_c092a8
push ecx
push eax
push edx
push edi
call near ptr sub_4185c0
add esp, 020h
test eax, eax
jne short loc_5e8f54
and dword ptr [esi + 0470h], 07FFFFFFFh
mov dword ptr [esi + 0128h], 0
jmp short loc_5e8f54
loc_5e8f48:
and edi, 07FFFFFFFh
mov dword ptr [esi + 0470h], edi
loc_5e8f54:
mov ecx, dword ptr [esi + 0470h]
test ecx, 0200000h
je short loc_5e8f9e
mov eax, dword ptr [esi + 0478h]
test ah, 1
je short loc_5e8f9e
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_5e8f79
add eax, 030h
jmp short loc_5e8f7c
loc_5e8f79:
lea eax, [esi + 4]
loc_5e8f7c:
fld dword ptr [eax + 8]
fadd dword ptr ds:[unk_858ce8]
fcomp dword ptr [esi + 0588h]
fnstsw ax
test ah, 5
jp short loc_5e8f9e
and ecx, 0FFDFFFFFh
mov dword ptr [esi + 0470h], ecx
loc_5e8f9e:
mov eax, dword ptr [esi + 046Ch]
mov edi, dword ptr [esi + 0470h]
mov ebp, dword ptr [esi + 040h]
mov edx, dword ptr [esi + 0474h]
mov ecx, dword ptr [esi + 0478h]
and eax, 0FFFEFFFDh
and edi, 0FFF7FFFFh
mov dword ptr [esi + 046Ch], eax
mov eax, edi
mov dword ptr [esi + 0470h], edi
mov di, word ptr [esi + 0504h]
and ebp, 0FFFFFEFFh
and edx, 07FFFFFFEh
and ecx, 0FFEFBEFFh
test di, di
mov dword ptr [esi + 040h], ebp
mov dword ptr [esp + 010h], eax
mov dword ptr [esi + 0474h], edx
mov dword ptr [esi + 0478h], ecx
mov dword ptr [esi + 0588h], ebx
jle short loc_5e9054
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov bx, word ptr [esi + 0506h]
fmul dword ptr ds:[unk_858b38]
movsx ebp, bx
fmul dword ptr ds:[unk_858c4c]
fld st(0)
call near ptr __ftol2
imul ebp, eax
movsx ecx, di
cmp ecx, ebp
jbe short loc_5e9049
call near ptr __ftol2
imul eax, ebx
sub edi, eax
mov word ptr [esi + 0504h], di
jmp short loc_5e9054
loc_5e9049:
fstp st(0)
mov word ptr [esi + 0504h], 0
loc_5e9054:
mov di, word ptr [esi + 0508h]
test di, di
jle short loc_5e90ab
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov bx, word ptr [esi + 050Ah]
fmul dword ptr ds:[unk_858b38]
movsx ebp, bx
fmul dword ptr ds:[unk_858c4c]
fld st(0)
call near ptr __ftol2
imul ebp, eax
movsx edx, di
cmp edx, ebp
jbe short loc_5e90a0
call near ptr __ftol2
imul eax, ebx
sub edi, eax
mov word ptr [esi + 0508h], di
jmp short loc_5e90ab
loc_5e90a0:
fstp st(0)
mov word ptr [esi + 0508h], 0
loc_5e90ab:
test byte ptr [esi + 046Ch], 1
jne short loc_5e90c3
mov eax, dword ptr [esp + 010h]
and eax, 0FFDFFFFFh
mov dword ptr [esi + 0470h], eax
loc_5e90c3:
cmp byte ptr [esi + 0484h], 2
jne short loc_5e910d
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp eax, esi
je short loc_5e910d
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
add esp, 4
push esi
add ecx, offset unk_c09928
call near ptr _ZNK19CPedGroupMembership8IsMemberEPK4CPed
test al, al
je short loc_5e910d
and dword ptr [esi + 0478h], 0FFFFFEFFh
loc_5e910d:
mov ecx, esi
call near ptr _ZN4CPed15ProcessBuoyancyEv
mov eax, dword ptr [esi + 0480h]
test eax, eax
mov ebp, 0100h
je short loc_5e9152
test dword ptr [esi + 040h], ebp
je short loc_5e9140
cmp byte ptr [eax + 08Eh], 032h
jbe short loc_5e9140
mov cl, byte ptr [eax + 08Ch]
cmp cl, 064h
jge short loc_5e9152
inc cl
jmp short loc_5e914c
loc_5e9140:
mov cl, byte ptr [eax + 08Ch]
test cl, cl
jle short loc_5e9152
dec cl
loc_5e914c:
mov byte ptr [eax + 08Ch], cl
loc_5e9152:
test byte ptr [esi + 046Ch], 1
je short loc_5e919e
mov al, byte ptr ds:[_ZN6CWorld20bForceProcessControlE]
test al, al
jne short loc_5e919e
mov eax, dword ptr [esi + 0568h]
test eax, eax
je short loc_5e919e
mov ecx, dword ptr [eax + 01Ch]
shr ecx, 5
test cl, 1
jne short loc_5e918d
mov dl, byte ptr [eax + 036h]
and dl, 7
cmp dl, 2
jne short loc_5e919e
cmp dword ptr [eax + 0594h], 6
jne short loc_5e919e
loc_5e918d:
mov eax, dword ptr [esi + 01Ch]
pop edi
or eax, 040h
mov dword ptr [esi + 01Ch], eax
pop esi
pop ebp
pop ebx
add esp, 014h
ret
loc_5e919e:
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZN16CPedIntelligence12ProcessFirstEv
mov bl, byte ptr [esi + 046Ch]
and bl, 1
jne short loc_5e920d
fld dword ptr [esi + 04Ch]
fcomp qword ptr ds:[unk_862e38]
fnstsw ax
test ah, 041h
jne short loc_5e920d
mov eax, dword ptr [esi + 0480h]
test eax, eax
je short loc_5e91d7
mov dword ptr [esi + 04Ch], 03E800000h
jmp short loc_5e920d
loc_5e91d7:
fld qword ptr ds:[unk_86c3c8]
lea edi, [esi + 044h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
push ecx
fstp dword ptr [esp]
lea eax, [esp + 01Ch]
push edi
push eax
call near ptr CVector__Scale_0
mov ecx, dword ptr [eax]
mov dword ptr [edi], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [edi + 4], edx
mov eax, dword ptr [eax + 8]
add esp, 0Ch
mov dword ptr [edi + 8], eax
loc_5e920d:
mov eax, dword ptr [esi + 0598h]
test eax, eax
je near ptr loc_5e92b8
cmp eax, 1
je near ptr loc_5e92b8
test bl, bl
je near ptr loc_5e92b8
fld dword ptr [esi + 044h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_5e92b8
fld dword ptr [esi + 048h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_5e92b8
fld dword ptr [esi + 04Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_5e92b8
mov eax, dword ptr [esi + 0534h]
cmp eax, 1
je short loc_5e926b
test eax, eax
jne short loc_5e92b8
loc_5e926b:
fld dword ptr [esi + 04D8h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_5e92b8
fld dword ptr [esi + 04DCh]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_5e92b8
cmp dword ptr [esi + 0530h], 029h
je short loc_5e92b8
mov eax, dword ptr [esi + 046Ch]
test ah, 2
jne short loc_5e92b8
mov eax, dword ptr [esi + 0568h]
test eax, eax
jne short loc_5e92b8
mov ecx, esi
call near ptr _ZN9CPhysical11SkipPhysicsEv
jmp short loc_5e92bf
loc_5e92b8:
mov ecx, esi
call near ptr _ZN9CPhysical14ProcessControlEv
loc_5e92bf:
mov ecx, esi
call near ptr sub_5e8910
mov ecx, esi
call near ptr _ZN4CPed13PlayFootStepsEv
and dword ptr [esi + 0474h], 0FFEF7FFFh
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZN16CPedIntelligence7ProcessEv
cmp dword ptr [esi + 0530h], 037h
je short loc_5e92f2
mov ecx, esi
call near ptr _ZN4CPed20CalculateNewVelocityEv
loc_5e92f2:
mov ecx, esi
call near ptr _ZN4CPed14UpdatePositionEv
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 05Ch]
mov ecx, dword ptr [esi + 0474h]
mov eax, dword ptr [esi + 046Ch]
and ecx, 0FFF0FFFFh
test eax, 040000h
mov dword ptr [esi + 0474h], ecx
jne short loc_5e932d
mov al, byte ptr [esi + 072Fh]
test al, al
je near ptr loc_5e9473
loc_5e932d:
call near ptr _ZN13CLocalisation5BloodEv
test al, al
je near ptr loc_5e9473
test dword ptr [esi + 046Ch], ebp
jne near ptr loc_5e9473
mov al, byte ptr [esi + 072Fh]
test al, al
je short loc_5e9358
dec al
mov byte ptr [esi + 072Fh], al
loc_5e9358:
test byte ptr ds:[_ZN6CTimer14m_FrameCounterE], 3
jne near ptr loc_5e9473
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_5e9376
mov ecx, offset unk_b6f02c
loc_5e9376:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_5e9382
add eax, 030h
jmp short loc_5e9385
loc_5e9382:
lea eax, [esi + 4]
loc_5e9385:
push ecx
push eax
lea eax, [esp + 020h]
push eax
call near ptr CVector__Sub
add esp, 0Ch
mov ecx, eax
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_8598b0]
fnstsw ax
test ah, 5
jp near ptr loc_5e9473
call near ptr _rand
mov edi, dword ptr [esi + 014h]
and eax, 07Fh
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_863e38]
fadd dword ptr ds:[unk_858fcc]
fstp dword ptr [esp + 010h]
call near ptr _rand
and eax, 07Fh
sub eax, 040h
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_86c3c0]
fadd dword ptr [edi + 030h]
mov edi, dword ptr [esi + 014h]
fstp dword ptr [esp + 018h]
call near ptr _rand
mov ecx, dword ptr [esi + 014h]
and eax, 07Fh
sub eax, 040h
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
push 03F800000h
fmul dword ptr ds:[unk_86c3c0]
fadd dword ptr [edi + 034h]
fstp dword ptr [esp + 020h]
fld dword ptr [ecx + 038h]
fadd dword ptr ds:[fOne]
fstp dword ptr [esp + 024h]
call near ptr _rand
fld dword ptr [esp + 014h]
mov edx, dword ptr [esp + 014h]
and eax, 0FFFh
fchs
add eax, 07D0h
push eax
push 040800000h
push 0
push 0
push 0C8h
push 0FFh
push ecx
mov ecx, dword ptr ds:[gpBloodPoolTex]
fstp dword ptr [esp]
push 0
push 0
push edx
lea eax, [esp + 044h]
push eax
push ecx
push 1
call near ptr _ZN8CShadows18AddPermanentShadowEhP9RwTextureP7CVectorffffshhhfjf
add esp, 038h
loc_5e9473:
mov eax, dword ptr [esi + 046Ch]
db 085h,0C5h ; test ebp, eax
je short loc_5e9498
mov ecx, dword ptr [esi + 058Ch]
test ecx, ecx
jne short loc_5e9494
and eax, 0FFFFFEFFh
mov dword ptr [esi + 046Ch], eax
jmp short loc_5e94a3
loc_5e9494:
push 1
jmp short loc_5e949a
loc_5e9498:
push 0
loc_5e949a:
push esi
call near ptr _ZN11CPopulation14UpdatePedCountEP4CPedh
add esp, 8
loc_5e94a3:
mov ecx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
xor edx, edx
mov dx, word ptr [esi + 020h]
add edx, ecx
test edx, 03FFFh
jne short loc_5e94da
mov eax, dword ptr [esi + 0478h]
test ah, 4
je short loc_5e94da
push 0
push 0
push 0
push 03F800000h
push 0
push 051h
mov ecx, esi
call near ptr _ZN4CPed3SayEtjfhhh
loc_5e94da:
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
cmp dword ptr [eax + esi*1 + 05A0h], 9
jne short loc_5e951e
cmp dword ptr [esi + 0530h], 010h
je short loc_5e951e
test dword ptr [esi + 046Ch], ebp
jne short loc_5e951e
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence11GetTaskSwimEv
test eax, eax
jne short loc_5e951e
push 099h
lea ecx, [esi + 0394h]
call near ptr _ZN23CAEPedWeaponAudioEntity13AddAudioEventEi
loc_5e951e:
lea ecx, [esi + 0394h]
call near ptr sub_4e6ae0
loc_5e9529:
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
