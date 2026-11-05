.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern HIGHSPEED_ELASTICITY_MULT_COPCAR:byte
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CMatrix13ForceUpVectorE7CVector:near
extern _ZN7CMatrix15ReorthogonaliseEv:near
extern _ZN7CMatrixC2ERKS_:near
extern _ZN7CMatrixD2Ev:near
extern _ZN7CMatrixaSERKS_:near
extern _ZN8CCarCtrl26SwitchVehicleToRealPhysicsEP8CVehicle:near
extern _ZN9CPhysical10ApplySpeedEv:near
extern _ZN9CPhysical12RemoveAndAddEv:near
extern _ZN9CPhysical14CheckCollisionEv:near
extern _ZN9CPhysical24CheckCollision_SimpleCarEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZmlRK7CMatrixRK7CVector:near
extern _eh_handler_54dfb0:near
extern fZero:byte
extern sub_422370:near
extern unk_858c14:byte
extern unk_863b58:byte
public _ZN9CPhysical16ProcessCollisionEv
public loc_54e036
public loc_54e047
public loc_54e089
public loc_54e0b9
public loc_54e0d8
public loc_54e0e2
public loc_54e0e6
public loc_54e1c3
public loc_54e272
public loc_54e295
public loc_54e298
public loc_54e2a4
public loc_54e2a7
public loc_54e306
public loc_54e397
public loc_54e4b0
public loc_54e4c4
public loc_54e4e8
public loc_54e541
public loc_54e56e
public loc_54e5b1
public loc_54e5da
public loc_54e64c
public loc_54e668
public loc_54e68c
public loc_54e6a8
public loc_54e6b2
public loc_54e76c
public loc_54e79a
public loc_54e7b5
public loc_54e7f3
public loc_54e820
public loc_54e835
public loc_54e847
public loc_54e875
public loc_54e881
public loc_54e888
.text segment byte public use32 'CODE'
_ZN9CPhysical16ProcessCollisionEv:
push -1
mov eax, dword ptr fs:[0]
push offset _eh_handler_54dfb0
push eax
mov dword ptr fs:[0], esp
sub esp, 0D8h
push ebx
push ebp
push esi
mov esi, ecx
mov edx, dword ptr [esi + 040h]
mov cl, byte ptr [esi + 01Ch]
and edx, 0FFFF6FFFh
xor ebx, ebx
test cl, 1
push edi
mov dword ptr [esi + 0D4h], ebx
mov dword ptr [esi + 040h], edx
mov eax, edx
je near ptr loc_54e875
test eax, 020000h
jne near ptr loc_54e875
mov al, byte ptr [esi + 036h]
shr al, 3
cmp al, 2
jne short loc_54e047
mov ecx, esi
call near ptr _ZN9CPhysical24CheckCollision_SimpleCarEv
test al, al
je short loc_54e036
mov al, byte ptr [esi + 036h]
mov cl, al
and cl, 0F8h
cmp cl, 010h
jne short loc_54e036
and al, 7
or al, 018h
mov byte ptr [esi + 036h], al
and al, 7
cmp al, 2
jne short loc_54e036
push esi
call near ptr _ZN8CCarCtrl26SwitchVehicleToRealPhysicsEP8CVehicle
add esp, 4
loc_54e036:
mov edx, dword ptr [esi + 01Ch]
and edx, 0FFFFFFEFh
or edx, 020h
mov dword ptr [esi + 01Ch], edx
jmp near ptr loc_54e881
loc_54e047:
cmp al, 0Ch
jne near ptr loc_54e397
cmp dword ptr [esi + 0594h], ebx
jne short loc_54e089
xor ecx, ecx
mov dword ptr [esi + 08E8h], ecx
mov dword ptr [esi + 08ECh], ecx
lea eax, [esi + 07D4h]
mov dword ptr [esi + 08F0h], ecx
lea edi, [esi + 0724h]
mov dword ptr [esp + 02Ch], eax
lea ebx, [esi + 08F8h]
mov dword ptr [esi + 08F4h], ecx
jmp short loc_54e0b9
loc_54e089:
xor eax, eax
mov dword ptr [esi + 07C0h], eax
mov dword ptr [esi + 07C4h], eax
lea edx, [esi + 0710h]
mov dword ptr [esi + 07C8h], eax
lea edi, [esi + 0660h]
mov dword ptr [esp + 02Ch], edx
lea ebx, [esi + 07D0h]
mov dword ptr [esi + 07CCh], eax
loc_54e0b9:
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
mov eax, dword ptr [eax + 02Ch]
xor edx, edx
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 028h], edx
mov dword ptr [esp + 030h], ebx
add edi, 020h
loc_54e0d8:
test byte ptr [eax + 7], 1
je short loc_54e0e2
xor ecx, ecx
jmp short loc_54e0e6
loc_54e0e2:
movsx ecx, byte ptr [eax + 6]
loc_54e0e6:
cmp dword ptr [esp + 010h], ecx
jge near ptr loc_54e306
mov ebp, dword ptr [eax + 010h]
mov ebx, dword ptr [esp + 028h]
mov eax, dword ptr [esi + 014h]
add ebp, ebx
push ebp
push eax
lea ecx, [esp + 0D8h]
push ecx
call near ptr _ZmlRK7CMatrixRK7CVector
mov ebx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 048h], eax
mov eax, dword ptr [esi + 014h]
add ebp, 010h
push ebp
push eax
lea ecx, [esp + 0F0h]
push ecx
mov dword ptr [esp + 04Ch], ebx
mov dword ptr [esp + 050h], edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov edx, dword ptr [eax + 4]
mov ebp, dword ptr [eax]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 068h], edx
mov dword ptr [esp + 070h], 0
mov edx, dword ptr [esp + 070h]
lea ecx, [edi - 010h]
mov dword ptr [ecx], edx
mov dword ptr [esp + 06Ch], eax
mov dword ptr [esp + 074h], 0
mov eax, dword ptr [esp + 074h]
mov dword ptr [esp + 078h], 03F800000h
mov edx, dword ptr [esp + 078h]
mov dword ptr [ecx + 4], eax
push esi
mov dword ptr [esp + 068h], ebp
mov dword ptr [ecx + 8], edx
mov byte ptr [edi], 03Ch
mov byte ptr [edi + 3], 1
mov dword ptr [edi + 8], 0
call near ptr sub_422370
fst dword ptr [esp + 03Ch]
fcomp dword ptr [esp + 058h]
add esp, 01Ch
fnstsw ax
test ah, 041h
jne short loc_54e1c3
mov eax, dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax + ecx*4], 0
mov ecx, dword ptr [esp + 038h]
lea eax, [edi - 020h]
mov edx, eax
mov dword ptr [edx], ebx
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 03Ch]
jmp near ptr loc_54e295
loc_54e1c3:
fld dword ptr [esp + 020h]
fcomp dword ptr [esp + 054h]
fnstsw ax
test ah, 041h
jne near ptr loc_54e272
fld dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 02Ch]
fsub dword ptr [esp + 020h]
mov eax, dword ptr [esp + 010h]
fld dword ptr [esp + 03Ch]
fsub dword ptr [esp + 054h]
fdivp st(1), st(0)
fld st(0)
fstp dword ptr [edx + eax*4]
fld dword ptr [esp + 04Ch]
fsub dword ptr [esp + 034h]
lea eax, [edi - 020h]
fld dword ptr [esp + 050h]
mov ecx, eax
fsub dword ptr [esp + 038h]
fstp dword ptr [esp + 074h]
fld dword ptr [esp + 054h]
fsub dword ptr [esp + 03Ch]
fstp dword ptr [esp + 078h]
fxch st(1)
fstp dword ptr [esp + 020h]
fmul dword ptr [esp + 020h]
fld dword ptr [esp + 074h]
fmul dword ptr [esp + 020h]
fld dword ptr [esp + 078h]
fmul dword ptr [esp + 020h]
fstp dword ptr [esp + 084h]
fxch st(1)
fadd dword ptr [esp + 034h]
fstp dword ptr [esp + 064h]
mov edx, dword ptr [esp + 064h]
mov dword ptr [ecx], edx
fadd dword ptr [esp + 038h]
fstp dword ptr [esp + 068h]
fld dword ptr [esp + 084h]
mov edx, dword ptr [esp + 068h]
fadd dword ptr [esp + 03Ch]
mov dword ptr [ecx + 4], edx
fstp dword ptr [esp + 06Ch]
mov edx, dword ptr [esp + 06Ch]
mov dword ptr [ecx + 8], edx
jmp short loc_54e298
loc_54e272:
mov eax, dword ptr [esp + 02Ch]
fld dword ptr ds:[unk_863b58]
mov ecx, dword ptr [esp + 010h]
fstp dword ptr [eax + ecx*4]
mov ecx, dword ptr [esp + 050h]
lea eax, [edi - 020h]
mov edx, eax
mov dword ptr [edx], ebp
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 054h]
loc_54e295:
mov dword ptr [edx + 8], ecx
loc_54e298:
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
je short loc_54e2a4
add ecx, 030h
jmp short loc_54e2a7
loc_54e2a4:
lea ecx, [esi + 4]
loc_54e2a7:
fld dword ptr [eax]
mov eax, dword ptr [esp + 030h]
fsub dword ptr [ecx]
mov ebp, dword ptr [esp + 010h]
mov ebx, dword ptr [esp + 028h]
mov edx, eax
fstp dword ptr [esp + 040h]
add eax, 0Ch
fld dword ptr [edi - 01Ch]
inc ebp
fsub dword ptr [ecx + 4]
add ebx, 020h
add edi, 02Ch
mov dword ptr [esp + 030h], eax
mov eax, dword ptr [esp + 018h]
fstp dword ptr [esp + 044h]
fld dword ptr [edi - 044h]
mov dword ptr [esp + 010h], ebp
fsub dword ptr [ecx + 8]
mov ecx, dword ptr [esp + 040h]
mov dword ptr [edx], ecx
mov ecx, dword ptr [esp + 044h]
mov dword ptr [edx + 4], ecx
fstp dword ptr [esp + 048h]
mov ecx, dword ptr [esp + 048h]
mov dword ptr [edx + 8], ecx
mov dword ptr [esp + 028h], ebx
xor edx, edx
jmp near ptr loc_54e0d8
loc_54e306:
mov eax, dword ptr [esi + 01Ch]
and eax, 0FFFFFFEFh
or eax, 020h
mov dword ptr [esi + 04Ch], edx
mov dword ptr [esi + 054h], edx
mov dword ptr [esi + 050h], edx
sub esp, 0Ch
mov dword ptr [esp + 04Ch], 0
mov edx, dword ptr [esp + 04Ch]
mov ecx, esp
mov dword ptr [ecx], edx
mov dword ptr [esi + 01Ch], eax
mov dword ptr [esp + 050h], 0
mov eax, dword ptr [esp + 050h]
mov dword ptr [ecx + 4], eax
mov dword ptr [esp + 054h], 03F800000h
mov edx, dword ptr [esp + 054h]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esi + 014h]
call near ptr _ZN7CMatrix13ForceUpVectorE7CVector
mov eax, dword ptr [esi]
mov edi, dword ptr [esi + 014h]
mov ecx, esi
call dword ptr [eax + 0D4h]
fstp dword ptr [esp + 018h]
push esi
call near ptr sub_422370
fadd dword ptr [esp + 01Ch]
add esp, 4
mov ecx, esi
fstp dword ptr [edi + 038h]
call near ptr _ZN9CPhysical10ApplySpeedEv
mov ecx, dword ptr [esi + 014h]
call near ptr _ZN7CMatrix15ReorthogonaliseEv
mov ecx, esi
call near ptr _ZN9CPhysical12RemoveAndAddEv
or byte ptr [esi + 042Bh], 1
jmp near ptr loc_54e888
loc_54e397:
mov ecx, dword ptr [esi + 09Ch]
lea eax, [esi + 044h]
mov edi, dword ptr [eax]
mov ebp, dword ptr [eax + 4]
mov edx, dword ptr [eax + 8]
mov eax, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esi + 014h]
mov dword ptr [esp + 028h], ecx
push eax
lea ecx, [esp + 08Ch]
mov byte ptr [esp + 01Bh], 0
mov byte ptr [esp + 02Bh], 0
mov dword ptr [esp + 088h], edx
call near ptr _ZN7CMatrixC2ERKS_
mov edx, dword ptr [esi]
lea eax, [esp + 027h]
push eax
lea ecx, [esp + 01Bh]
push ecx
mov ecx, esi
mov dword ptr [esp + 0F8h], ebx
call dword ptr [edx + 040h]
movzx edx, al
mov dword ptr [esp + 018h], edx
mov byte ptr [esp + 01Fh], al
mov al, byte ptr [esp + 017h]
test al, al
fild dword ptr [esp + 018h]
fdivr dword ptr [esp + 010h]
fstp dword ptr [esp + 030h]
je near ptr loc_54e4b0
mov ecx, esi
call near ptr _ZN9CPhysical10ApplySpeedEv
mov ecx, dword ptr [esi + 014h]
call near ptr _ZN7CMatrix15ReorthogonaliseEv
mov eax, dword ptr [esi + 040h]
mov edx, dword ptr [esi + 01Ch]
mov bl, byte ptr [esi + 01Ch]
and eax, 0FFFF6FFFh
and edx, 0FFFFFFFEh
or eax, 010000h
mov ecx, esi
and bl, 1
mov dword ptr [esi + 01Ch], edx
mov dword ptr [esi + 040h], eax
call near ptr _ZN9CPhysical14CheckCollisionEv
test al, al
mov ecx, dword ptr [esi + 01Ch]
je near ptr loc_54e5b1
mov eax, ecx
xor ebx, eax
mov eax, dword ptr [esi + 040h]
and ebx, 1
xor ecx, ebx
lea edx, [esp + 088h]
mov dword ptr [esi + 01Ch], ecx
mov ecx, dword ptr [esi + 014h]
and eax, 0FFFEFFFFh
push edx
mov dword ptr [esi + 040h], eax
call near ptr _ZN7CMatrixaSERKS_
mov dl, byte ptr [esi + 036h]
mov ecx, dword ptr [esp + 084h]
lea eax, [esi + 044h]
mov dword ptr [eax], edi
and dl, 7
cmp dl, 2
mov dword ptr [eax + 4], ebp
mov dword ptr [eax + 8], ecx
jne short loc_54e4b0
test byte ptr [esi + 0428h], 1
je short loc_54e4b0
fld dword ptr ds:[HIGHSPEED_ELASTICITY_MULT_COPCAR]
fmul dword ptr [esi + 09Ch]
fstp dword ptr [esi + 09Ch]
loc_54e4b0:
movzx bx, byte ptr [esp + 01Fh]
mov edi, 1
cmp bx, di
jbe near ptr loc_54e6b2
loc_54e4c4:
movzx ecx, di
mov dword ptr [esp + 018h], ecx
fild dword ptr [esp + 018h]
fmul dword ptr [esp + 030h]
fcom dword ptr ds:[unk_858c14]
fnstsw ax
test ah, 041h
jp short loc_54e4e8
fstp st(0)
fld dword ptr ds:[unk_858c14]
loc_54e4e8:
mov ecx, esi
fstp dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr _ZN9CPhysical10ApplySpeedEv
mov ecx, esi
call near ptr _ZN9CPhysical14CheckCollisionEv
test al, al
jne near ptr loc_54e7b5
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 3
jne short loc_54e541
fld dword ptr [esi + 04Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_54e541
mov eax, dword ptr [esi + 046Ch]
shr eax, 1
test al, 1
jne short loc_54e541
test byte ptr [esi + 046Ch], 1
je short loc_54e541
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [eax + 038h]
mov dword ptr [esp + 0C0h], ecx
loc_54e541:
mov ecx, dword ptr [esi + 014h]
lea edx, [esp + 088h]
push edx
call near ptr _ZN7CMatrixaSERKS_
fld dword ptr [esp + 010h]
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858c14]
fnstsw ax
test ah, 041h
jp short loc_54e56e
fstp st(0)
fld dword ptr ds:[unk_858c14]
loc_54e56e:
fstp dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 2
jne near ptr loc_54e6a8
mov eax, dword ptr [esi + 0590h]
test eax, eax
jne near ptr loc_54e668
mov ecx, 03F800000h
mov dword ptr [esi + 07D4h], ecx
mov dword ptr [esi + 07D8h], ecx
mov dword ptr [esi + 07DCh], ecx
mov dword ptr [esi + 07E0h], ecx
jmp near ptr loc_54e6a8
loc_54e5b1:
mov ebp, dword ptr [esi + 01Ch]
mov edi, dword ptr [esi + 040h]
mov al, byte ptr [esi + 036h]
xor ebx, ecx
and ebx, 1
xor ebp, ebx
and edi, 0FFFEFFFFh
and al, 7
cmp al, 2
mov dword ptr [esi + 01Ch], ebp
mov dword ptr [esi + 040h], edi
jne short loc_54e5da
or byte ptr [esi + 042Bh], 1
loc_54e5da:
mov edx, dword ptr [esi + 01Ch]
mov ecx, dword ptr [esi + 014h]
and edx, 0FFFFFFEFh
or edx, 020h
mov dword ptr [esi + 01Ch], edx
mov edx, dword ptr [esi + 040h]
and edx, 0FFFFF7FFh
mov dword ptr [esi + 040h], edx
fld dword ptr [ecx + 038h]
fsub dword ptr [esp + 0C0h]
mov eax, edx
fld dword ptr [ecx + 034h]
and eax, 0FFFFEFFFh
fsub dword ptr [esp + 0BCh]
fld dword ptr [ecx + 030h]
mov dword ptr [esi + 040h], eax
fsub dword ptr [esp + 0B8h]
mov eax, dword ptr [esp + 028h]
mov ecx, esi
mov dword ptr [esi + 09Ch], eax
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fsqrt
fstp dword ptr [esi + 0D4h]
call near ptr _ZN9CPhysical12RemoveAndAddEv
loc_54e64c:
lea ecx, [esp + 088h]
mov dword ptr [esp + 0F0h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
jmp near ptr loc_54e888
loc_54e668:
cmp eax, 9
jne short loc_54e68c
mov edx, 03F800000h
mov dword ptr [esi + 0710h], edx
mov dword ptr [esi + 0714h], edx
mov dword ptr [esi + 0718h], edx
mov dword ptr [esi + 071Ch], edx
jmp short loc_54e6a8
loc_54e68c:
cmp eax, 0Bh
jne short loc_54e6a8
mov eax, 03F800000h
mov dword ptr [esi + 07D4h], eax
mov dword ptr [esi + 07D8h], eax
mov dword ptr [esi + 07DCh], eax
loc_54e6a8:
inc edi
cmp di, bx
jb near ptr loc_54e4c4
loc_54e6b2:
mov ecx, esi
call near ptr _ZN9CPhysical10ApplySpeedEv
mov ecx, dword ptr [esi + 014h]
call near ptr _ZN7CMatrix15ReorthogonaliseEv
fld dword ptr [esi + 044h]
mov eax, dword ptr [esi + 040h]
fcomp dword ptr ds:[fZero]
and eax, 0FFFF6FFFh
mov dword ptr [esi + 040h], eax
mov ecx, eax
fnstsw ax
test ah, 044h
jp near ptr loc_54e835
fld dword ptr [esi + 048h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_54e835
fld dword ptr [esi + 04Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_54e835
fld dword ptr [esi + 050h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_54e835
fld dword ptr [esi + 054h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_54e835
fld dword ptr [esi + 058h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_54e835
test ch, 8
jne near ptr loc_54e835
mov al, byte ptr [esi + 036h]
test al, 0F8h
je near ptr loc_54e835
and al, 7
cmp al, 2
jne short loc_54e76c
test byte ptr [esi + 042Ch], al
jne near ptr loc_54e835
loc_54e76c:
cmp al, 3
jne short loc_54e79a
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_54e835
mov eax, dword ptr [esi + 0474h]
test ah, ah
js near ptr loc_54e835
test byte ptr [esi + 046Ch], 1
je near ptr loc_54e835
loc_54e79a:
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 3
jne near ptr loc_54e5da
or dword ptr [esi + 046Ch], 1
jmp near ptr loc_54e5da
loc_54e7b5:
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 3
jne short loc_54e7f3
fld dword ptr [esi + 04Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_54e7f3
mov edx, dword ptr [esi + 046Ch]
shr edx, 1
test dl, 1
jne short loc_54e7f3
test byte ptr [esi + 046Ch], 1
je short loc_54e7f3
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + 038h]
mov dword ptr [esp + 0C0h], eax
loc_54e7f3:
mov ecx, dword ptr [esi + 014h]
lea edx, [esp + 088h]
push edx
call near ptr _ZN7CMatrixaSERKS_
fld dword ptr [esp + 010h]
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858c14]
fnstsw ax
test ah, 041h
jp short loc_54e820
fstp st(0)
fld dword ptr ds:[unk_858c14]
loc_54e820:
mov eax, dword ptr [esp + 028h]
fstp dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov dword ptr [esi + 09Ch], eax
jmp near ptr loc_54e64c
loc_54e835:
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 2
jne short loc_54e847
or byte ptr [esi + 042Bh], 1
loc_54e847:
mov ecx, esi
call near ptr _ZN9CPhysical14CheckCollisionEv
test al, al
je near ptr loc_54e5da
mov ecx, dword ptr [esi + 014h]
lea eax, [esp + 088h]
push eax
call near ptr _ZN7CMatrixaSERKS_
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esi + 09Ch], ecx
jmp near ptr loc_54e64c
loc_54e875:
mov ecx, dword ptr [esi + 01Ch]
and ecx, 0FFFFFFEFh
or ecx, 020h
mov dword ptr [esi + 01Ch], ecx
loc_54e881:
mov ecx, esi
call near ptr _ZN9CPhysical12RemoveAndAddEv
loc_54e888:
mov ecx, dword ptr [esp + 0E8h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0E4h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
