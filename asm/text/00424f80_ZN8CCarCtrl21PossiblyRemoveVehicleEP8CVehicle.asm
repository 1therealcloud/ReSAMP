.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__MagnitudeSqr:near
extern CVector__Sub:near
extern TheCamera:byte
extern _Z23FindPlayerCentreOfWorldi:near
extern _ZN18CVisibilityPlugins13GetClumpAlphaEP7RpClump:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN7CCamera16GetLookDirectionEv:near
extern _ZN7CEntity13GetIsOnScreenEv:near
extern _ZN8CGarages26IsPointWithinHideOutGarageER7CVector:near
extern _ZNK8CVehicle12CanBeDeletedEv:near
extern _max_0:near
extern dummy_6F4000:near
extern fZero:byte
extern sub_423ea0:near
extern sub_49d420:near
extern sub_49d610:near
extern unk_858cac:byte
extern unk_858f88:byte
extern unk_858f8c:byte
extern unk_858f90:byte
extern unk_858f94:byte
extern unk_858f98:byte
extern unk_b6f081:byte
extern unk_b6f11c:byte
extern unk_b6f1a3:byte
extern unk_b6f1a4:byte
extern unk_b6f1a5:byte
extern unk_b6f9b4:byte
public _ZN8CCarCtrl21PossiblyRemoveVehicleEP8CVehicle
public loc_424fad
public loc_424ff7
public loc_425028
public loc_425037
public loc_42503a
public loc_4250e8
public loc_4250f8
public loc_425113
public loc_42515d
public loc_425160
public loc_42519e
public loc_4251b5
public loc_4251d8
public loc_4251e5
public loc_4251fb
public loc_425205
public loc_425215
public loc_425220
public loc_425236
public loc_425280
public loc_4252cc
public loc_4252cf
public loc_42534d
public loc_425350
public loc_425379
public loc_4253c7
public loc_4253f8
public loc_42541d
public loc_42542e
public loc_42542f
.text segment byte public use32 'CODE'
_ZN8CCarCtrl21PossiblyRemoveVehicleEP8CVehicle:
sub esp, 02Ch
push esi
mov esi, dword ptr [esp + 034h]
mov al, byte ptr [esi + 0485h]
test al, al
ja near ptr loc_42542f
test byte ptr [esi + 042Bh], 8
je short loc_424fad
mov eax, dword ptr [esi + 041Ch]
test eax, eax
jne near ptr loc_42542f
loc_424fad:
test byte ptr [esi + 0428h], 8
jne near ptr loc_425236
mov ecx, esi
call near ptr _ZNK8CVehicle12CanBeDeletedEv
test al, al
je near ptr loc_425236
push esi
call near ptr dummy_6F4000
add esp, 4
test al, al
jne near ptr loc_425236
test byte ptr [esi + 042Ah], 4
je short loc_424ff7
mov eax, dword ptr [esi + 018h]
push eax
call near ptr _ZN18CVisibilityPlugins13GetClumpAlphaEP7RpClump
add esp, 4
test eax, eax
je near ptr loc_4251e5
loc_424ff7:
movzx ecx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
push ecx
call near ptr _Z23FindPlayerCentreOfWorldi
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [esi + 014h]
add esp, 4
test eax, eax
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 020h], edx
lea ecx, [eax + 030h]
jne short loc_425028
lea ecx, [esi + 4]
loc_425028:
test eax, eax
fld dword ptr [ecx]
fsub dword ptr [esp + 018h]
je short loc_425037
add eax, 030h
jmp short loc_42503a
loc_425037:
lea eax, [esi + 4]
loc_42503a:
fld dword ptr [eax + 4]
mov ecx, esi
fsub dword ptr [esp + 01Ch]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fstp dword ptr [esp + 8]
call near ptr _ZN7CEntity13GetIsOnScreenEv
test al, al
jne near ptr loc_4250e8
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
mov cl, byte ptr [eax + unk_b6f1a4]
test cl, cl
jne short loc_4250e8
mov cl, byte ptr [eax + unk_b6f1a5]
test cl, cl
jne short loc_4250e8
mov cl, byte ptr [eax + unk_b6f1a3]
test cl, cl
jne short loc_4250e8
mov ecx, offset TheCamera
call near ptr _ZN7CCamera16GetLookDirectionEv
test eax, eax
je short loc_4250e8
cmp byte ptr [esi + 04A4h], 3
je short loc_4250e8
mov ax, word ptr [esi + 022h]
cmp ax, 01A0h
je short loc_4250e8
cmp ax, 0197h
je short loc_4250e8
test byte ptr [esi + 0428h], 1
jne short loc_4250e8
test byte ptr [esi + 042Bh], 2
jne short loc_4250e8
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp eax, dword ptr [esi + 04D0h]
jb short loc_4250e8
test byte ptr [esi + 042Ch], 040h
jne short loc_4250e8
mov dword ptr [esp + 034h], 042340000h
jmp short loc_4250f8
loc_4250e8:
fld dword ptr ds:[unk_b6f11c]
fmul dword ptr ds:[unk_858f98]
fstp dword ptr [esp + 034h]
loc_4250f8:
fld dword ptr ds:[unk_b6f9b4]
fcomp dword ptr ds:[unk_858cac]
fnstsw ax
test ah, 5
jp short loc_425113
mov dword ptr [esp + 034h], 0428C0000h
loc_425113:
movsx ecx, word ptr [esi + 04A6h]
mov dword ptr [esp + 4], ecx
push 0432A0000h
push ecx
fild dword ptr [esp + 0Ch]
fstp dword ptr [esp]
call near ptr _max_0
fmul dword ptr [esp + 03Ch]
add esp, 8
fmul dword ptr ds:[unk_858f94]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 5
jp short loc_4251b5
cmp byte ptr [esi + 03BAh], 03Bh
je short loc_4251b5
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_42515d
add eax, 030h
jmp short loc_425160
loc_42515d:
lea eax, [esi + 4]
loc_425160:
mov edx, dword ptr [eax]
mov dword ptr [esp + 0Ch], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 010h], ecx
mov edx, dword ptr [eax + 8]
lea eax, [esp + 0Ch]
push eax
mov dword ptr [esp + 018h], edx
call near ptr _ZN8CGarages26IsPointWithinHideOutGarageER7CVector
add esp, 4
test al, al
jne short loc_4251b5
push esi
call near ptr sub_423ea0
add esp, 4
test al, al
je short loc_42519e
mov byte ptr [esi + 0B8h], 0Ah
pop esi
add esp, 02Ch
ret
loc_42519e:
mov ecx, esi
call near ptr _ZN7CEntity13GetIsOnScreenEv
test al, al
je short loc_425220
or byte ptr [esi + 042Ah], 4
pop esi
add esp, 02Ch
ret
loc_4251b5:
mov cl, byte ptr [esi + 036h]
shr cl, 3
cmp cl, 2
jne short loc_4251fb
mov edx, dword ptr [esi + 014h]
fld dword ptr [edx + 028h]
fcomp dword ptr ds:[fZero]
fld dword ptr [edx + 028h]
fnstsw ax
test ah, 5
jp short loc_4251d8
fchs
loc_4251d8:
fcomp dword ptr ds:[unk_858f90]
fnstsw ax
test ah, 5
jp short loc_4251fb
loc_4251e5:
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov eax, dword ptr [esi]
add esp, 4
push 1
mov ecx, esi
call dword ptr [eax]
pop esi
add esp, 02Ch
ret
loc_4251fb:
cmp cl, 3
je short loc_425205
cmp cl, 5
jne short loc_425236
loc_425205:
mov eax, dword ptr [esi + 0594h]
cmp eax, 4
je short loc_425215
cmp eax, 3
jne short loc_425236
loc_425215:
mov ecx, dword ptr [esi + 01Ch]
shr ecx, 4
test cl, 1
je short loc_425236
loc_425220:
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov edx, dword ptr [esi]
add esp, 4
push 1
mov ecx, esi
call dword ptr [edx]
pop esi
add esp, 02Ch
ret
loc_425236:
mov eax, dword ptr [esi + 0594h]
cmp eax, 3
push edi
je near ptr loc_425379
cmp eax, 4
je near ptr loc_425379
cmp byte ptr [esi + 03BBh], 0Ch
je near ptr loc_425379
mov al, byte ptr [esi + 036h]
shr al, 3
cmp al, 2
je short loc_425280
cmp al, 3
jne near ptr loc_425379
mov al, byte ptr [esi + 03B9h]
test al, al
je short loc_425280
cmp al, 4
jne near ptr loc_425379
loc_425280:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov edi, dword ptr [esi + 03B0h]
mov ecx, eax
sub ecx, edi
cmp ecx, 01388h
jbe near ptr loc_425379
mov ecx, dword ptr [esi + 04D0h]
test ecx, ecx
jne near ptr loc_425379
test eax, eax
jbe near ptr loc_425379
mov ecx, esi
call near ptr _ZN7CEntity13GetIsOnScreenEv
test al, al
jne near ptr loc_425379
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_4252cc
add eax, 030h
jmp short loc_4252cf
loc_4252cc:
lea eax, [esi + 4]
loc_4252cf:
lea edx, [esp + 01Ch]
push edx
push eax
lea eax, [esp + 030h]
push eax
call near ptr CVector__Sub
fld dword ptr [eax + 4]
fld dword ptr [eax]
add esp, 0Ch
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[unk_858f8c]
fnstsw ax
test ah, 041h
jne short loc_425379
push esi
call near ptr sub_423ea0
add esp, 4
test al, al
jne short loc_425379
test byte ptr [esi + 0428h], 8
jne short loc_425379
mov ecx, esi
call near ptr _ZNK8CVehicle12CanBeDeletedEv
test al, al
je short loc_425379
push 1
push esi
call near ptr sub_49d610
add esp, 8
test al, al
jne short loc_425379
push esi
call near ptr sub_49d420
add esp, 4
test al, al
jne short loc_425379
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_42534d
add eax, 030h
jmp short loc_425350
loc_42534d:
lea eax, [esi + 4]
loc_425350:
mov ecx, dword ptr [eax]
mov dword ptr [esp + 010h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 014h], edx
mov eax, dword ptr [eax + 8]
lea ecx, [esp + 010h]
push ecx
mov dword ptr [esp + 01Ch], eax
call near ptr _ZN8CGarages26IsPointWithinHideOutGarageER7CVector
add esp, 4
test al, al
je near ptr loc_42541d
loc_425379:
mov al, byte ptr [esi + 036h]
and al, 0F8h
cmp al, 028h
jne near ptr loc_42542e
mov eax, dword ptr [esi + 04D8h]
test eax, eax
je near ptr loc_42542e
lea ecx, [eax + 0EA60h]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp eax, ecx
jbe near ptr loc_42542e
cmp eax, dword ptr [esi + 04D0h]
jbe short loc_42542e
mov ecx, esi
call near ptr _ZN7CEntity13GetIsOnScreenEv
test al, al
jne short loc_42542e
mov edi, dword ptr [esi + 014h]
test edi, edi
lea eax, [edi + 030h]
jne short loc_4253c7
lea eax, [esi + 4]
loc_4253c7:
lea edx, [esp + 01Ch]
push edx
push eax
lea eax, [esp + 030h]
push eax
call near ptr CVector__Sub
add esp, 0Ch
mov ecx, eax
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_858f88]
fnstsw ax
test ah, 041h
jne short loc_42542e
test edi, edi
lea eax, [edi + 030h]
jne short loc_4253f8
lea eax, [esi + 4]
loc_4253f8:
mov ecx, dword ptr [eax]
mov dword ptr [esp + 010h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 014h], edx
mov eax, dword ptr [eax + 8]
lea ecx, [esp + 010h]
push ecx
mov dword ptr [esp + 01Ch], eax
call near ptr _ZN8CGarages26IsPointWithinHideOutGarageER7CVector
add esp, 4
test al, al
jne short loc_42542e
loc_42541d:
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov edx, dword ptr [esi]
add esp, 4
mov ecx, esi
push 1
call dword ptr [edx]
loc_42542e:
pop edi
loc_42542f:
pop esi
add esp, 02Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
