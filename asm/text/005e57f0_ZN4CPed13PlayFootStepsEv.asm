.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z19GetEventGlobalGroupv:near
extern _Z29RpAnimBlendGetNextAssociationP21CAnimBlendAssociation:near
extern _Z35RpAnimBlendClumpGetFirstAssociationP7RpClump:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN14SurfaceInfos_c16GetAdhesionGroupEj:near
extern _ZN15CPedClothesDesc21GetIsWearingBalaclavaEv:near
extern _ZN16CEventSoundQuietC2EP7CEntityfiR7CVector:near
extern _ZN16CEventSoundQuietD2Ev:near
extern _ZN17CAEPedAudioEntity13AddAudioEventEiffP9CPhysicalhij:near
extern _ZN4CPed12DoFootLandedEbh:near
extern _ZN9CPedStats13ms_apPedStatsE:byte
extern _ZNK12CTaskManager21GetSimplestActiveTaskEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern _eh_handler_5e57f0:near
extern _rand:near
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern g_surfaceInfos:byte
extern sub_678fe0:near
extern sub_679010:near
extern unk_858b1c:byte
extern unk_858b44:byte
extern unk_858b48:byte
extern unk_858b8c:byte
extern unk_858c24:byte
extern unk_858ca0:byte
extern unk_858ca4:byte
extern unk_858cc4:byte
extern unk_858ce8:byte
extern unk_858f14:byte
extern unk_863e0c:byte
public _ZN4CPed13PlayFootStepsEv
public loc_5e5839
public loc_5e583e
public loc_5e588e
public loc_5e58a1
public loc_5e58b9
public loc_5e58db
public loc_5e58e6
public loc_5e5962
public loc_5e5987
public loc_5e59b1
public loc_5e59da
public loc_5e5a10
public loc_5e5a3d
public loc_5e5a45
public loc_5e5a8d
public loc_5e5abe
public loc_5e5b1f
public loc_5e5b50
public loc_5e5ba4
public loc_5e5bd7
public loc_5e5c1c
public loc_5e5c33
public loc_5e5c8d
public loc_5e5cb6
public loc_5e5cda
public loc_5e5ceb
public loc_5e5cf8
public loc_5e5d18
public loc_5e5d22
public loc_5e5d32
public loc_5e5d57
public loc_5e5d80
public loc_5e5d8c
public loc_5e5d8e
public loc_5e5dd3
public loc_5e5df3
public loc_5e5dfd
public loc_5e5e0d
public loc_5e5e32
public loc_5e5e5b
public loc_5e5e62
public loc_5e5e69
public loc_5e5ea4
public loc_5e5eb3
public loc_5e5eba
.text segment byte public use32 'CODE'
_ZN4CPed13PlayFootStepsEv:
push -1
push offset _eh_handler_5e57f0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 048h
push esi
mov esi, ecx
mov eax, dword ptr [esi + 018h]
push edi
push eax
call near ptr _Z35RpAnimBlendClumpGetFirstAssociationP7RpClump
movsx ecx, word ptr [eax + 02Ch]
xor edi, edi
add esp, 4
test ecx, ecx
mov dword ptr [esp + 0Ch], edi
mov dword ptr [esp + 010h], edi
mov byte ptr [esp + 014h], 0
je short loc_5e5839
cmp ecx, 1
je short loc_5e5839
cmp ecx, 2
jne short loc_5e583e
loc_5e5839:
mov byte ptr [esp + 014h], 1
loc_5e583e:
mov ecx, dword ptr ds:[_ZN9CPedStats13ms_apPedStatsE]
mov edx, dword ptr [esi + 059Ch]
add ecx, 0820h
cmp edx, ecx
mov edx, dword ptr [esi + 046Ch]
sete byte ptr [esp + 0Bh]
test edx, 010000000h
je short loc_5e588e
mov ecx, dword ptr [esi + 0750h]
test ecx, ecx
jbe short loc_5e588e
cmp ecx, 012Ch
jae short loc_5e588e
dec ecx
test ecx, ecx
mov dword ptr [esi + 0750h], ecx
jne short loc_5e588e
and edx, 0EFFFFFFFh
mov dword ptr [esi + 046Ch], edx
loc_5e588e:
test byte ptr [esi + 046Ch], 1
je near ptr loc_5e5eba
push ebx
mov ebx, 04000000h
loc_5e58a1:
mov cx, word ptr [eax + 02Eh]
test ch, 1
je short loc_5e58b9
fld dword ptr [eax + 018h]
mov edi, eax
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
jmp short loc_5e58e6
loc_5e58b9:
mov edx, ecx
shr edx, 0Ah
test dl, 1
jne short loc_5e58e6
cmp word ptr [eax + 02Ch], 0DFh
je short loc_5e58e6
shr cl, 4
test cl, 1
jne short loc_5e58db
test dword ptr [esi + 046Ch], ebx
jne short loc_5e58e6
loc_5e58db:
fld dword ptr [eax + 018h]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
loc_5e58e6:
push eax
call near ptr _Z29RpAnimBlendGetNextAssociationP21CAnimBlendAssociation
add esp, 4
test eax, eax
jne short loc_5e58a1
test edi, edi
je near ptr loc_5e5e69
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
jne near ptr loc_5e5e69
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp near ptr loc_5e5e69
mov eax, dword ptr [edi + 014h]
fld dword ptr [eax + 010h]
mov ecx, dword ptr [esi + 046Ch]
fmul dword ptr ds:[unk_863e0c]
shr ecx, 01Ah
and ecx, 1
fld dword ptr [eax + 010h]
fmul dword ptr ds:[unk_858b8c]
fadd st(0), st(1)
fstp dword ptr [esp + 014h]
je short loc_5e5962
fadd dword ptr ds:[unk_858cc4]
fld dword ptr [esp + 014h]
fadd dword ptr ds:[unk_858cc4]
fstp dword ptr [esp + 014h]
loc_5e5962:
mov al, byte ptr [esp + 0Fh]
test al, al
je near ptr loc_5e5b50
cmp word ptr [edi + 02Ch], 0
fstp st(0)
mov dword ptr [esp + 010h], 03F088889h
je short loc_5e5987
mov dword ptr [esp + 010h], 03EAAAAABh
loc_5e5987:
movzx eax, byte ptr [esi + 0BAh]
push eax
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c16GetAdhesionGroupEj
sub eax, 3
je short loc_5e5a10
dec eax
je short loc_5e59da
dec eax
je short loc_5e59b1
mov dword ptr [esp + 014h], 03F800000h
jmp near ptr loc_5e5a45
loc_5e59b1:
fld dword ptr [esi + 04D8h]
fmul dword ptr ds:[unk_858c24]
fstp dword ptr [esi + 04D8h]
fld dword ptr [esi + 04DCh]
fmul dword ptr ds:[unk_858c24]
fstp dword ptr [esi + 04DCh]
jmp near ptr loc_5e5e69
loc_5e59da:
call near ptr _rand
test al, 03Fh
je near ptr loc_5e5e69
fld dword ptr [esi + 04D8h]
fmul dword ptr ds:[unk_858cc4]
fstp dword ptr [esi + 04D8h]
fld dword ptr [esi + 04DCh]
fmul dword ptr ds:[unk_858cc4]
fstp dword ptr [esi + 04DCh]
jmp near ptr loc_5e5e69
loc_5e5a10:
call near ptr _rand
test al, 07Fh
je short loc_5e5a3d
fld dword ptr [esi + 04D8h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esi + 04D8h]
fld dword ptr [esi + 04DCh]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esi + 04DCh]
loc_5e5a3d:
mov dword ptr [esp + 014h], 03F000000h
loc_5e5a45:
fld dword ptr [edi + 020h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_5e5abe
fld dword ptr [edi + 028h]
fsubr dword ptr [edi + 020h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_5e5abe
mov al, byte ptr [esi + 01B4h]
test al, al
je near ptr loc_5e5e69
cmp word ptr [edi + 02Ch], 0
mov dword ptr [esp + 018h], 03F800000h
jne short loc_5e5a8d
mov dword ptr [esp + 018h], 03F400000h
loc_5e5a8d:
fldlg2
mov ecx, dword ptr [esp + 018h]
fld dword ptr [esp + 014h]
push 0
push 0
push 0
push 0
fyl2x
push ecx
push ecx
lea ecx, [esi + 0138h]
fmul dword ptr ds:[g_blendDist_]
fstp dword ptr [esp]
push 038h
call near ptr _ZN17CAEPedAudioEntity13AddAudioEventEiffP9CPhysicalhij
jmp near ptr loc_5e5e69
loc_5e5abe:
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 041h
jne near ptr loc_5e5e69
fld dword ptr [edi + 020h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne near ptr loc_5e5e69
fld dword ptr [edi + 028h]
fsubr dword ptr [edi + 020h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jp near ptr loc_5e5e69
mov al, byte ptr [esi + 01B4h]
test al, al
je near ptr loc_5e5e69
cmp word ptr [edi + 02Ch], 0
mov dword ptr [esp + 018h], 03F800000h
jne short loc_5e5b1f
mov dword ptr [esp + 018h], 03F400000h
loc_5e5b1f:
fldlg2
mov edx, dword ptr [esp + 018h]
fld dword ptr [esp + 014h]
push 0
push 0
push 0
push 0
fyl2x
push edx
push ecx
lea ecx, [esi + 0138h]
fmul dword ptr ds:[g_blendDist_]
fstp dword ptr [esp]
push 039h
call near ptr _ZN17CAEPedAudioEntity13AddAudioEventEiffP9CPhysicalhij
jmp near ptr loc_5e5e69
loc_5e5b50:
fcom dword ptr [edi + 020h]
fnstsw ax
test ah, 041h
jp near ptr loc_5e5d8c
fld dword ptr [edi + 028h]
fld dword ptr [edi + 020h]
fsub st(0), st(1)
fcomp st(2)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp near ptr loc_5e5d8e
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_5e5c8d
mov eax, dword ptr [esi + 0480h]
test eax, eax
je near ptr loc_5e5c8d
mov ecx, dword ptr [eax + 4]
xor bl, bl
call near ptr _ZN15CPedClothesDesc21GetIsWearingBalaclavaEv
test al, al
je short loc_5e5ba4
mov bl, 1
loc_5e5ba4:
mov eax, dword ptr [esi + 0534h]
cmp eax, 5
jl near ptr loc_5e5c8d
cmp eax, 6
jle short loc_5e5bd7
cmp eax, 7
jne near ptr loc_5e5c8d
test bl, bl
mov dword ptr [esp + 010h], 0425C0000h
je short loc_5e5c33
mov dword ptr [esp + 010h], 042820000h
jmp short loc_5e5c33
loc_5e5bd7:
mov ecx, dword ptr [esi + 0480h]
fld dword ptr [ecx + 014h]
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 5
jp near ptr loc_5e5cda
test bl, bl
je near ptr loc_5e5cb6
fld dword ptr [ecx + 014h]
fcomp dword ptr ds:[unk_858f14]
fnstsw ax
test ah, 041h
jne near ptr loc_5e5cb6
fld dword ptr [ecx + 014h]
fsub dword ptr ds:[fOne]
fmul dword ptr ds:[g_blendDist_]
loc_5e5c1c:
fadd dword ptr ds:[unk_858ca4]
fst dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_5e5c8d
loc_5e5c33:
mov ecx, dword ptr [esp + 010h]
lea eax, [esp + 01Ch]
push eax
push -1
push ecx
push esi
lea ecx, [esp + 038h]
mov dword ptr [esp + 02Ch], 0
mov dword ptr [esp + 030h], 0
mov dword ptr [esp + 034h], 0
call near ptr _ZN16CEventSoundQuietC2EP7CEntityfiR7CVector
lea edx, [esp + 028h]
push 0
push edx
mov dword ptr [esp + 064h], 0
call near ptr _Z19GetEventGlobalGroupv
mov ecx, eax
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 028h]
mov dword ptr [esp + 05Ch], 0FFFFFFFFh
call near ptr _ZN16CEventSoundQuietD2Ev
loc_5e5c8d:
test dword ptr [esi + 046Ch], 04000000h
mov dword ptr [esp + 014h], 0
je short loc_5e5cf8
mov dword ptr [esp + 014h], 0C1900000h
mov dword ptr [esp + 010h], 03F4CCCCDh
jmp near ptr loc_5e5d57
loc_5e5cb6:
fld dword ptr [ecx + 014h]
fcomp dword ptr ds:[unk_858ce8]
fnstsw ax
test ah, 041h
jne short loc_5e5c8d
fld dword ptr [ecx + 014h]
fsub dword ptr ds:[fOne]
fmul dword ptr ds:[unk_858b48]
jmp near ptr loc_5e5c1c
loc_5e5cda:
test bl, bl
je short loc_5e5ceb
mov dword ptr [esp + 010h], 0425C0000h
jmp near ptr loc_5e5c33
loc_5e5ceb:
mov dword ptr [esp + 010h], 042340000h
jmp near ptr loc_5e5c33
loc_5e5cf8:
mov eax, dword ptr [esi + 0534h]
sub eax, 6
je short loc_5e5d22
dec eax
je short loc_5e5d18
mov dword ptr [esp + 014h], 0C1400000h
mov dword ptr [esp + 010h], 03F666666h
jmp short loc_5e5d32
loc_5e5d18:
mov dword ptr [esp + 010h], 03F99999Ah
jmp short loc_5e5d32
loc_5e5d22:
mov dword ptr [esp + 014h], 0C0C00000h
mov dword ptr [esp + 010h], 03F8CCCCDh
loc_5e5d32:
cmp dword ptr [esi + 04D4h], 045h
jne short loc_5e5d57
fld dword ptr [esp + 014h]
fsub dword ptr ds:[unk_858b44]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 010h]
fsub dword ptr ds:[unk_858b1c]
fstp dword ptr [esp + 010h]
loc_5e5d57:
mov al, byte ptr [esi + 01B4h]
test al, al
je short loc_5e5d80
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
push 0
push 0
push 0
push 0
push eax
push ecx
push 036h
lea ecx, [esi + 0138h]
call near ptr _ZN17CAEPedAudioEntity13AddAudioEventEiffP9CPhysicalhij
loc_5e5d80:
mov edx, dword ptr [esp + 018h]
push edx
push 1
jmp near ptr loc_5e5e62
loc_5e5d8c:
fstp st(0)
loc_5e5d8e:
fld dword ptr [edi + 020h]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 1
jne near ptr loc_5e5e69
fld dword ptr [edi + 028h]
fsubr dword ptr [edi + 020h]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp near ptr loc_5e5e69
test ecx, ecx
mov dword ptr [esp + 010h], 0
je short loc_5e5dd3
mov dword ptr [esp + 010h], 0C1900000h
mov dword ptr [esp + 014h], 03F4CCCCDh
jmp short loc_5e5e32
loc_5e5dd3:
mov eax, dword ptr [esi + 0534h]
sub eax, 6
je short loc_5e5dfd
dec eax
je short loc_5e5df3
mov dword ptr [esp + 010h], 0C1400000h
mov dword ptr [esp + 014h], 03F666666h
jmp short loc_5e5e0d
loc_5e5df3:
mov dword ptr [esp + 014h], 03F99999Ah
jmp short loc_5e5e0d
loc_5e5dfd:
mov dword ptr [esp + 010h], 0C0C00000h
mov dword ptr [esp + 014h], 03F8CCCCDh
loc_5e5e0d:
cmp dword ptr [esi + 04D4h], 045h
jne short loc_5e5e32
fld dword ptr [esp + 010h]
fsub dword ptr ds:[unk_858b44]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fsub dword ptr ds:[unk_858b1c]
fstp dword ptr [esp + 014h]
loc_5e5e32:
mov al, byte ptr [esi + 01B4h]
test al, al
je short loc_5e5e5b
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 010h]
push 0
push 0
push 0
push 0
push eax
push ecx
push 037h
lea ecx, [esi + 0138h]
call near ptr _ZN17CAEPedAudioEntity13AddAudioEventEiffP9CPhysicalhij
loc_5e5e5b:
mov edx, dword ptr [esp + 018h]
push edx
push 0
loc_5e5e62:
mov ecx, esi
call near ptr _ZN4CPed12DoFootLandedEbh
loc_5e5e69:
mov eax, dword ptr [esi + 046Ch]
test ah, 4
pop ebx
je short loc_5e5eba
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
mov edi, eax
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 010h]
cmp eax, 0F2h
jne short loc_5e5eba
mov ecx, edi
call near ptr sub_678fe0
test al, al
je short loc_5e5ea4
push 1
push 0
jmp short loc_5e5eb3
loc_5e5ea4:
mov ecx, edi
call near ptr sub_679010
test al, al
je short loc_5e5eba
push 1
push 1
loc_5e5eb3:
mov ecx, esi
call near ptr _ZN4CPed12DoFootLandedEbh
loc_5e5eba:
mov ecx, dword ptr [esp + 050h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 054h
ret
db 090h,090h,090h,090h,090h
.text ends
end
