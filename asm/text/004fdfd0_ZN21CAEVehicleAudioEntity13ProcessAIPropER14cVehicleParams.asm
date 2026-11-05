.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN15CAEAudioUtility10AudioLog10Ef:near
extern _ZN15CAEAudioUtility18GetPiecewiseLinearEfsPA2_f:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN21CAEVehicleAudioEntity15RequestBankSlotEs:near
extern _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs:near
extern _ZN7CMatrixD2Ev:near
extern __ftol2:near
extern _eh_handler_4fdfd0:near
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern sniperZoomValue:byte
extern sub_4f93c0:near
extern unk_858b1c:byte
extern unk_858bf4:byte
extern unk_858c24:byte
extern unk_858cb0:byte
extern unk_858fcc:byte
extern unk_859000:byte
extern unk_859a3c:byte
extern unk_85a5c4:byte
extern unk_862d04:byte
extern unk_862d10:byte
extern unk_862d18:byte
extern unk_862d38:byte
extern unk_8cbe00:byte
extern unk_b6b9a0:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN21CAEVehicleAudioEntity13ProcessAIPropER14cVehicleParams
public loc_4fe02c
public loc_4fe07d
public loc_4fe09d
public loc_4fe0be
public loc_4fe0f6
public loc_4fe10a
public loc_4fe135
public loc_4fe16e
public loc_4fe176
public loc_4fe18a
public loc_4fe196
public loc_4fe1c6
public loc_4fe1ce
public loc_4fe239
public loc_4fe293
public loc_4fe2c3
public loc_4fe2dc
public loc_4fe2de
public loc_4fe2f9
public loc_4fe308
public loc_4fe30b
public loc_4fe35f
public loc_4fe39c
public loc_4fe3ab
public loc_4fe3b5
public loc_4fe3f3
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity13ProcessAIPropER14cVehicleParams:
push -1
push offset _eh_handler_4fdfd0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 054h
push ebp
push esi
xor ebp, ebp
push edi
mov esi, ecx
mov dword ptr [esp + 058h], ebp
mov dword ptr [esp + 05Ch], ebp
mov ax, word ptr [esi + 0DCh]
or edi, 0FFFFFFFFh
cmp ax, di
mov dword ptr [esp + 068h], ebp
je near ptr loc_4fe09d
cmp word ptr [esi + 0E0h], di
jne short loc_4fe02c
push eax
call near ptr _ZN21CAEVehicleAudioEntity15RequestBankSlotEs
add esp, 4
cmp ax, di
mov word ptr [esi + 0E0h], ax
je short loc_4fe09d
loc_4fe02c:
xor eax, eax
mov ax, word ptr [esi + 0E0h]
xor ecx, ecx
mov cx, word ptr [esi + 0DCh]
push eax
push ecx
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_4fe0be
mov ax, word ptr [esi + 0E0h]
db 066h,02Dh,07h,00h ; sub ax, 7
cmp ax, bp
jl short loc_4fe07d
db 066h,03Dh,0Ah,00h ; cmp ax, 0xa
jge short loc_4fe07d
movsx edx, ax
mov ax, word ptr [edx*4 + unk_b6b9a0]
cmp ax, word ptr [esi + 0DCh]
sete al
test al, al
jne short loc_4fe09d
loc_4fe07d:
xor ecx, ecx
mov cx, word ptr [esi + 0DCh]
push ecx
call near ptr _ZN21CAEVehicleAudioEntity15RequestBankSlotEs
add esp, 4
mov word ptr [esi + 0E0h], ax
mov byte ptr [esi + 0A9h], 0
loc_4fe09d:
lea ecx, [esp + 018h]
mov dword ptr [esp + 068h], edi
call near ptr _ZN7CMatrixD2Ev
pop edi
pop esi
pop ebp
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
loc_4fe0be:
push 013h
push 08Ah
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je short loc_4fe09d
mov edx, dword ptr [esp + 070h]
mov edi, dword ptr [edx + 010h]
mov cl, byte ptr [edi + 0424h]
mov al, byte ptr [edi + 0428h]
test cl, cl
push ebx
setge bl
test al, 010h
jne short loc_4fe10a
test bl, bl
jne short loc_4fe10a
xor edi, edi
loc_4fe0f6:
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs
inc edi
cmp di, 0Ch
jl short loc_4fe0f6
jmp near ptr loc_4fe3f3
loc_4fe10a:
fld dword ptr [edi + 049Ch]
fmul dword ptr ds:[sniperZoomValue]
call near ptr __ftol2
fld dword ptr [edi + 04A0h]
fmul dword ptr ds:[sniperZoomValue]
mov ebp, eax
call near ptr __ftol2
cmp bp, ax
jle short loc_4fe135
mov eax, ebp
loc_4fe135:
movsx eax, ax
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859a3c]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jnp short loc_4fe16e
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_4fe176
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_4fe176
loc_4fe16e:
fstp st(0)
fld dword ptr ds:[fOne]
loc_4fe176:
test bl, bl
jne short loc_4fe18a
fstp st(0)
fld dword ptr [edi + 09C4h]
fmul dword ptr ds:[unk_862d18]
jmp short loc_4fe196
loc_4fe18a:
fmul dword ptr ds:[unk_858c24]
fadd dword ptr ds:[unk_858cb0]
loc_4fe196:
fstp dword ptr [esp + 010h]
fld dword ptr ds:[fOne]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jnp short loc_4fe1c6
fld dword ptr ds:[fZero]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne short loc_4fe1ce
mov dword ptr [esp + 010h], 0
jmp short loc_4fe1ce
loc_4fe1c6:
mov dword ptr [esp + 010h], 03F800000h
loc_4fe1ce:
mov ecx, dword ptr [esp + 010h]
push offset unk_8cbe00
push 3
push ecx
call near ptr _ZN15CAEAudioUtility18GetPiecewiseLinearEfsPA2_f
fstp dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 080h]
mov eax, dword ptr [edx + 010h]
mov eax, dword ptr [eax + 014h]
fld dword ptr [eax + 014h]
add esp, 0Ch
fadd dword ptr [eax + 010h]
fmul dword ptr ds:[fZero]
fadd dword ptr [eax + 018h]
fmul qword ptr ds:[unk_862d10]
fstp dword ptr [esp + 014h]
fld dword ptr [eax + 4]
fadd dword ptr [eax]
fmul dword ptr ds:[fZero]
fadd dword ptr [eax + 8]
fst dword ptr [esp + 074h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4fe239
fld dword ptr [esp + 074h]
fmul qword ptr ds:[unk_862d10]
fstp dword ptr [esp + 074h]
loc_4fe239:
mov edi, dword ptr [esp + 010h]
push edi
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
add esp, 4
fadd dword ptr ds:[unk_859000]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 074h]
fmul dword ptr ds:[unk_858b1c]
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858fcc]
faddp st(1), st(0)
fadd dword ptr ds:[fOne]
fstp dword ptr [esp + 074h]
fld dword ptr [esi + 022Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4fe293
mov ecx, dword ptr [esp + 074h]
mov dword ptr [esi + 022Ch], ecx
loc_4fe293:
fld dword ptr [esp + 074h]
fcomp dword ptr [esi + 022Ch]
fld dword ptr [esi + 022Ch]
fnstsw ax
test ah, 1
jne short loc_4fe2c3
fadd dword ptr ds:[unk_862d04]
fld dword ptr [esp + 074h]
fcomp st(1)
fnstsw ax
test ah, 5
jnp short loc_4fe2dc
fstp dword ptr [esp + 074h]
jmp short loc_4fe2de
loc_4fe2c3:
fsub dword ptr ds:[unk_862d04]
fld dword ptr [esp + 074h]
fcomp st(1)
fnstsw ax
test ah, 041h
je short loc_4fe2dc
fstp dword ptr [esp + 074h]
jmp short loc_4fe2de
loc_4fe2dc:
fstp st(0)
loc_4fe2de:
mov edx, dword ptr [esp + 074h]
mov dword ptr [esi + 022Ch], edx
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
lea edx, [eax + 030h]
jne short loc_4fe2f9
mov edx, offset unk_b6f02c
loc_4fe2f9:
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4fe308
lea eax, [ecx + 030h]
jmp short loc_4fe30b
loc_4fe308:
add eax, 4
loc_4fe30b:
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax]
fsub dword ptr [edx]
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
fst dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858bf4]
fnstsw ax
test ah, 5
jp short loc_4fe39c
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_862d38]
fnstsw ax
test ah, 5
jp short loc_4fe35f
mov dword ptr [esp + 010h], 0C2C80000h
jmp short loc_4fe3b5
loc_4fe35f:
fld dword ptr [esp + 010h]
fsub dword ptr ds:[unk_862d38]
fmul dword ptr ds:[unk_85a5c4]
fstp dword ptr [esp + 014h]
mov eax, dword ptr [esp + 014h]
push eax
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
push edi
fstp dword ptr [esp + 01Ch]
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
add esp, 8
fadd dword ptr [esp + 014h]
jmp short loc_4fe3ab
loc_4fe39c:
push edi
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
add esp, 4
loc_4fe3ab:
fadd dword ptr ds:[unk_859000]
fstp dword ptr [esp + 010h]
loc_4fe3b5:
mov ecx, dword ptr [esp + 074h]
mov edx, dword ptr [esp + 018h]
push ecx
xor eax, eax
mov ax, word ptr [esi + 0E0h]
push edx
push 1
mov ecx, esi
push eax
push 2
call near ptr sub_4f93c0
mov ecx, dword ptr [esp + 010h]
xor edx, edx
mov dx, word ptr [esi + 0E0h]
push 03F800000h
push ecx
push 0
mov ecx, esi
push edx
push 1
call near ptr sub_4f93c0
loc_4fe3f3:
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 06Ch], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov ecx, dword ptr [esp + 064h]
pop ebx
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
