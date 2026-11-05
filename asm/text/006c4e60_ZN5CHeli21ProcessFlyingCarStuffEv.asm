.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_:near
extern _Z24GetCurrentAtomicObjectCBP8RwObjectPv:near
extern _Z33_rpAtomicResyncInterpolatedSphereP8RpAtomic:near
extern _ZN21CAEVehicleAudioEntity13AddAudioEventEif:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CMatrix6AttachEP11RwMatrixTagb:near
extern _ZN7CMatrixD2Ev:near
extern _ZN8CVehicle13FlyingControlE12eFlightModelffff:near
extern _ZN8CVehicle16DoBladeCollisionE7CVectorR7CMatrixsff:near
extern _eh_handler_6c4e60:near
extern fOne:byte
extern sub_72c8b0:near
extern unk_858b1c:byte
extern unk_858b38:byte
extern unk_858c58:byte
extern unk_858cdc:byte
extern unk_858ef0:byte
extern unk_858f20:byte
extern unk_858fcc:byte
extern unk_859cd8:byte
extern unk_859ef8:byte
extern unk_85a700:byte
extern unk_866fbc:byte
extern unk_87179c:byte
extern unk_8717a0:byte
extern unk_8717a4:byte
extern unk_8717a8:byte
extern unk_8717ac:byte
extern unk_8717b0:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN5CHeli21ProcessFlyingCarStuffEv
public loc_6c4eeb
public loc_6c4ef8
public loc_6c4f31
public loc_6c4f3d
public loc_6c4f43
public loc_6c4f76
public loc_6c4f78
public loc_6c4fa2
public loc_6c4faf
public loc_6c4ff8
public loc_6c5016
public loc_6c501d
public loc_6c509b
public loc_6c50e7
public loc_6c50f1
public loc_6c50f9
public loc_6c5107
public loc_6c513a
public loc_6c5149
public loc_6c5183
public loc_6c5187
public loc_6c5193
public loc_6c5196
public loc_6c51b4
public loc_6c51c5
public loc_6c51c8
public loc_6c51e4
public loc_6c51ec
public loc_6c5200
public loc_6c5261
public loc_6c526f
public loc_6c5274
public loc_6c537b
public loc_6c53dc
public loc_6c5404
.text segment byte public use32 'CODE'
_ZN5CHeli21ProcessFlyingCarStuffEv:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6c4e60
push eax
mov dword ptr fs:[0], esp
sub esp, 0108h
push ebx
push esi
mov esi, ecx
mov al, byte ptr [esi + 036h]
shr al, 3
xor ebx, ebx
db 03Ah,0C3h ; cmp al, bl
je short loc_6c4ef8
cmp al, 8
je short loc_6c4ef8
cmp al, 3
je short loc_6c4ef8
mov eax, dword ptr [esi + 0384h]
test dword ptr [eax + 0CCh], 02000000h
je near ptr loc_6c5404
mov al, byte ptr [esi + 0428h]
and al, 0EFh
mov byte ptr [esi + 0428h], al
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_8717b0]
fcom dword ptr [esi + 084Ch]
fnstsw ax
test ah, 5
jp short loc_6c4eeb
fld dword ptr [esi + 084Ch]
mov byte ptr [esi + 0B8h], bl
fsub st(0), st(1)
fstp dword ptr [esi + 084Ch]
fstp st(0)
jmp near ptr loc_6c5200
loc_6c4eeb:
mov dword ptr [esi + 084Ch], ebx
fstp st(0)
jmp near ptr loc_6c5200
loc_6c4ef8:
fld dword ptr [esi + 084Ch]
fcomp dword ptr ds:[unk_8717ac]
fnstsw ax
test ah, 5
jp short loc_6c4f43
mov eax, dword ptr [esi + 040h]
test ah, 1
jne short loc_6c4f43
mov ax, word ptr [esi + 022h]
cmp ax, 01D1h
je short loc_6c4f31
cmp ax, 01F5h
je short loc_6c4f31
fld dword ptr [esi + 084Ch]
fadd dword ptr ds:[unk_858cdc]
jmp short loc_6c4f3d
loc_6c4f31:
fld dword ptr [esi + 084Ch]
fadd dword ptr ds:[unk_859cd8]
loc_6c4f3d:
fstp dword ptr [esi + 084Ch]
loc_6c4f43:
fld dword ptr [esi + 084Ch]
fcomp dword ptr ds:[unk_858fcc]
fnstsw ax
test ah, 041h
jne near ptr loc_6c501d
mov eax, dword ptr [esi + 040h]
xor cl, cl
test eax, 08000000h
je short loc_6c4f78
mov ax, word ptr [esi + 022h]
cmp ax, 01BFh
je short loc_6c4f76
cmp ax, 01A1h
jne short loc_6c4f78
loc_6c4f76:
mov cl, 1
loc_6c4f78:
mov al, byte ptr [esi + 042Ch]
test al, al
jns short loc_6c4fa2
mov ecx, dword ptr [esi + 0998h]
mov edx, dword ptr [esi + 0994h]
mov eax, dword ptr [esi + 0990h]
push ecx
mov ecx, dword ptr [esi + 098Ch]
push edx
push eax
push ecx
push 2
jmp short loc_6c5016
loc_6c4fa2:
cmp byte ptr [esi + 0960h], 4
jae short loc_6c4faf
db 03Ah,0CBh ; cmp cl, bl
je short loc_6c4ff8
loc_6c4faf:
fld dword ptr [esi + 0998h]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 041h
je short loc_6c4ff8
fld dword ptr [esi + 044h]
fabs
fcomp dword ptr ds:[unk_858b38]
fnstsw ax
test ah, 041h
je short loc_6c4ff8
fld dword ptr [esi + 048h]
fabs
fcomp dword ptr ds:[unk_858b38]
fnstsw ax
test ah, 041h
je short loc_6c4ff8
fld dword ptr [esi + 04Ch]
fabs
fcomp dword ptr ds:[unk_858b38]
fnstsw ax
test ah, 041h
jne short loc_6c501d
loc_6c4ff8:
mov edx, dword ptr [esi + 0998h]
mov eax, dword ptr [esi + 0994h]
mov ecx, dword ptr [esi + 0990h]
push edx
mov edx, dword ptr [esi + 098Ch]
push eax
push ecx
push edx
push 6
loc_6c5016:
mov ecx, esi
call near ptr _ZN8CVehicle13FlyingControlE12eFlightModelffff
loc_6c501d:
fld dword ptr [esi + 084Ch]
fcomp dword ptr ds:[unk_8717a8]
fnstsw ax
test ah, 041h
jne near ptr loc_6c5200
mov eax, dword ptr [esi + 0678h]
cmp eax, ebx
je near ptr loc_6c5200
mov dword ptr [esp + 06Ch], ebx
mov dword ptr [esp + 070h], ebx
push ebx
add eax, 010h
push eax
lea ecx, [esp + 034h]
mov dword ptr [esp + 0120h], ebx
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
mov ecx, dword ptr [esi + 0678h]
lea eax, [esp + 0Ch]
push eax
push offset _Z24GetCurrentAtomicObjectCBP8RwObjectPv
push ecx
mov dword ptr [esp + 018h], ebx
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
mov eax, dword ptr [esp + 018h]
add esp, 0Ch
cmp eax, ebx
je near ptr loc_6c513a
test byte ptr [eax + 04Ch], 2
je short loc_6c509b
push eax
call near ptr _Z33_rpAtomicResyncInterpolatedSphereP8RpAtomic
mov eax, dword ptr [esp + 010h]
add esp, 4
loc_6c509b:
fld dword ptr [eax + 028h]
fst dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
jne near ptr loc_6c513a
mov ax, word ptr [esi + 022h]
cmp ax, 01D1h
mov dword ptr [esp + 8], 03F800000h
je short loc_6c50f1
cmp ax, 01F5h
je short loc_6c50f1
cmp ax, 01D5h
je short loc_6c50e7
cmp ax, 01BFh
je short loc_6c50e7
cmp ax, 01A9h
jne short loc_6c50f9
mov dword ptr [esp + 8], 03F000000h
jmp short loc_6c50f9
loc_6c50e7:
mov dword ptr [esp + 8], 03F4CCCCDh
jmp short loc_6c50f9
loc_6c50f1:
mov dword ptr [esp + 8], 03F666666h
loc_6c50f9:
mov al, byte ptr [esi + 036h]
shr al, 3
db 03Ah,0C3h ; cmp al, bl
je short loc_6c5107
cmp al, 8
jne short loc_6c513a
loc_6c5107:
mov edx, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esi + 014h]
push edx
push ecx
mov ecx, dword ptr [esp + 068h]
push -3
push eax
mov eax, dword ptr [esp + 06Ch]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 080h]
mov dword ptr [edx + 4], ecx
mov ecx, esi
mov dword ptr [edx + 8], eax
call near ptr _ZN8CVehicle16DoBladeCollisionE7CVectorR7CMatrixsff
loc_6c513a:
mov cl, byte ptr [esi + 036h]
shr cl, 3
db 03Ah,0CBh ; cmp cl, bl
je short loc_6c5149
cmp cl, 3
jne short loc_6c51b4
loc_6c5149:
fld dword ptr [esi + 084Ch]
fcomp dword ptr ds:[unk_8717a4]
fnstsw ax
test ah, 041h
jne short loc_6c51b4
fld dword ptr [esi + 084Ch]
fmul dword ptr ds:[unk_866fbc]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6c5183
fstp st(0)
mov dword ptr [esp + 8], 03F800000h
jmp short loc_6c5187
loc_6c5183:
fstp dword ptr [esp + 8]
loc_6c5187:
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
je short loc_6c5193
add eax, 030h
jmp short loc_6c5196
loc_6c5193:
lea eax, [esi + 4]
loc_6c5196:
mov ecx, dword ptr [esp + 8]
push ecx
mov ecx, dword ptr [eax]
push 1
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
jmp short loc_6c51e4
loc_6c51b4:
cmp cl, 2
jne short loc_6c51ec
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
je short loc_6c51c5
add eax, 030h
jmp short loc_6c51c8
loc_6c51c5:
lea eax, [esi + 4]
loc_6c51c8:
mov edx, dword ptr [eax]
push 03F800000h
push 1
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
loc_6c51e4:
call near ptr sub_72c8b0
add esp, 014h
loc_6c51ec:
lea ecx, [esp + 02Ch]
mov dword ptr [esp + 0118h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
loc_6c5200:
mov ax, word ptr [esi + 022h]
cmp ax, 01D1h
je near ptr loc_6c5404
cmp ax, 01F5h
je near ptr loc_6c5404
fld dword ptr [esi + 084Ch]
fcomp dword ptr ds:[unk_8717a0]
fnstsw ax
test ah, 5
jp near ptr loc_6c5404
fld dword ptr [esi + 084Ch]
fcomp dword ptr ds:[unk_87179c]
fnstsw ax
test ah, 041h
jne near ptr loc_6c5404
mov edx, dword ptr [esi + 0678h]
cmp edx, ebx
je near ptr loc_6c5404
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
lea ecx, [eax + 030h]
jne short loc_6c5261
lea ecx, [esi + 4]
loc_6c5261:
mov eax, dword ptr ds:[unk_b6f03c]
cmp eax, ebx
je short loc_6c526f
add eax, 030h
jmp short loc_6c5274
loc_6c526f:
mov eax, offset unk_b6f02c
loc_6c5274:
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fstp dword ptr [esp + 8]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fstp dword ptr [esp + 0Ch]
fld dword ptr [eax]
fsub dword ptr [ecx]
fst dword ptr [esp + 020h]
fmul dword ptr [esp + 020h]
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 0Ch]
faddp st(1), st(0)
fld dword ptr [esp + 8]
fmul dword ptr [esp + 8]
faddp st(1), st(0)
fst dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_85a700]
fnstsw ax
test ah, 5
jp near ptr loc_6c5404
fld dword ptr [esi + 0958h]
fsub dword ptr [esi + 082Ch]
fabs
fcomp dword ptr ds:[unk_858f20]
fnstsw ax
test ah, 041h
jne near ptr loc_6c5404
mov dword ptr [esp + 0B4h], ebx
mov dword ptr [esp + 0B8h], ebx
mov dword ptr [esp + 0118h], 1
mov dword ptr [esp + 0108h], ebx
mov dword ptr [esp + 010Ch], ebx
push ebx
add edx, 010h
push edx
lea ecx, [esp + 07Ch]
mov byte ptr [esp + 0120h], 2
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
mov ecx, dword ptr [esp + 074h]
mov eax, dword ptr [esp + 07Ch]
mov edx, dword ptr [esp + 078h]
mov dword ptr [esp + 014h], ecx
lea ecx, [esp + 014h]
mov dword ptr [esp + 01Ch], eax
mov eax, dword ptr [esi + 014h]
push ecx
mov dword ptr [esp + 01Ch], edx
push eax
lea edx, [esp + 0C4h]
push edx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
fld dword ptr [esp + 01Ch]
fsqrt
mov ecx, dword ptr [eax]
mov dword ptr [esp + 020h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 024h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 028h], eax
add esp, 0Ch
fld dword ptr ds:[unk_858c58]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6c537b
fstp st(0)
fld dword ptr ds:[unk_858c58]
loc_6c537b:
fdivr dword ptr ds:[fOne]
fld dword ptr [esp + 020h]
fmul st(0), st(1)
fld st(1)
fmul dword ptr [esp + 0Ch]
fxch st(2)
fmul dword ptr [esp + 8]
fld dword ptr [esp + 01Ch]
fmul st(0), st(1)
fld dword ptr [esp + 018h]
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr [esp + 014h]
fmul st(0), st(3)
faddp st(1), st(0)
fxch st(3)
fxch st(1)
fstp st(0)
fstp st(0)
fstp st(0)
fabs
fcomp dword ptr ds:[unk_858ef0]
fnstsw ax
test ah, 041h
jne short loc_6c53dc
push ebx
push 05Eh
lea ecx, [esi + 0138h]
call near ptr _ZN21CAEVehicleAudioEntity13AddAudioEventEif
mov ecx, dword ptr [esi + 082Ch]
mov dword ptr [esi + 0958h], ecx
loc_6c53dc:
lea ecx, [esp + 0C8h]
mov byte ptr [esp + 0118h], 1
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esp + 074h]
mov dword ptr [esp + 0118h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
loc_6c5404:
mov ecx, dword ptr [esp + 0110h]
pop esi
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0114h
ret
db 090h,090h,090h,090h,090h
.text ends
end
