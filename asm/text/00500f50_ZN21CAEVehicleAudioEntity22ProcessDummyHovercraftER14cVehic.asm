.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN21CAEVehicleAudioEntity15RequestBankSlotEs:near
extern _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs:near
extern _ZN21CAEVehicleAudioEntity25UpdateGenericVehicleSoundEssssfff:near
extern _ZN4CPad13GetAccelerateEv:near
extern _ZN4CPad6GetPadEi:near
extern _ZN4CPad8GetBrakeEv:near
extern fOne:byte
extern fZero:byte
extern unk_858b1c:byte
extern unk_858cdc:byte
extern unk_85901c:byte
extern unk_862d04:byte
extern unk_862d18:byte
extern unk_862d68:byte
extern unk_8cbfac:byte
extern unk_8cbfb4:byte
extern unk_8cbfbc:byte
extern unk_b6b9a0:byte
extern unk_b6ba90:byte
extern unk_b6ba94:byte
public _ZN21CAEVehicleAudioEntity22ProcessDummyHovercraftER14cVehicleParams
public loc_500f8e
public loc_500fe3
public loc_501009
public loc_50104d
public loc_50106f
public loc_50108c
public loc_50109d
public loc_5010ba
public loc_5010c9
public loc_5010cd
public loc_5010ff
public loc_501115
public loc_50111d
public loc_50112a
public loc_50112e
public loc_50113c
public loc_501170
public loc_501178
public loc_5011cb
public loc_5011f5
public loc_5011fb
public loc_50120e
public loc_501210
public loc_50124d
public loc_501250
public loc_501260
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity22ProcessDummyHovercraftER14cVehicleParams:
push ecx
push ebx
push esi
push 0
mov esi, ecx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [esi + 0E0h], -1
mov ebx, eax
jne short loc_500f8e
xor eax, eax
mov ax, word ptr [esi + 0DCh]
push eax
call near ptr _ZN21CAEVehicleAudioEntity15RequestBankSlotEs
add esp, 4
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
mov word ptr [esi + 0E0h], ax
je near ptr loc_501260
loc_500f8e:
xor ecx, ecx
mov cx, word ptr [esi + 0E0h]
xor edx, edx
mov dx, word ptr [esi + 0DCh]
push ecx
mov ecx, offset AEAudioHardware
push edx
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_501009
mov ax, word ptr [esi + 0E0h]
db 066h,02Dh,07h,00h ; sub ax, 7
test ax, ax
jl short loc_500fe3
db 066h,03Dh,0Ah,00h ; cmp ax, 0xa
jge short loc_500fe3
movsx eax, ax
mov cx, word ptr [eax*4 + unk_b6b9a0]
cmp cx, word ptr [esi + 0DCh]
sete al
test al, al
jne near ptr loc_501260
loc_500fe3:
xor edx, edx
mov dx, word ptr [esi + 0DCh]
push edx
call near ptr _ZN21CAEVehicleAudioEntity15RequestBankSlotEs
add esp, 4
mov word ptr [esi + 0E0h], ax
mov byte ptr [esi + 0A9h], 0
pop esi
pop ebx
pop ecx
ret 4
loc_501009:
mov edx, dword ptr [esp + 010h]
mov ecx, dword ptr [edx + 010h]
test byte ptr [ecx + 0428h], 010h
push edi
mov dword ptr [esp + 0Ch], ecx
je near ptr loc_50124d
mov al, byte ptr [esi + 0A8h]
test al, al
jne near ptr loc_50124d
fld dword ptr [ecx + 0988h]
fmul dword ptr ds:[unk_862d68]
fcom dword ptr ds:[fZero]
fld st(0)
fnstsw ax
test ah, 5
jp short loc_50104d
fchs
loc_50104d:
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jnp short loc_50108c
fcom dword ptr ds:[fZero]
fld st(0)
fnstsw ax
test ah, 5
jp short loc_50106f
fchs
loc_50106f:
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_50108c
fstp st(0)
mov dword ptr [esp + 014h], 0
jmp short loc_5010cd
loc_50108c:
fcom dword ptr ds:[fZero]
fld st(0)
fnstsw ax
test ah, 5
jp short loc_50109d
fchs
loc_50109d:
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_5010ba
fstp st(0)
mov dword ptr [esp + 014h], 03F800000h
jmp short loc_5010cd
loc_5010ba:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_5010c9
fchs
loc_5010c9:
fstp dword ptr [esp + 014h]
loc_5010cd:
test byte ptr [ecx + 036h], 0F8h
push ebp
jne short loc_501115
fld dword ptr [edx + 01Ch]
mov ecx, ebx
fcomp dword ptr ds:[unk_858cdc]
fnstsw ax
test ah, 5
jp short loc_5010ff
xor ebp, ebp
call near ptr _ZN4CPad13GetAccelerateEv
mov ecx, ebx
mov di, ax
call near ptr _ZN4CPad8GetBrakeEv
mov ecx, dword ptr [esp + 010h]
sub edi, eax
jmp short loc_50111d
loc_5010ff:
call near ptr _ZN4CPad8GetBrakeEv
mov ecx, ebx
mov ebp, eax
call near ptr _ZN4CPad13GetAccelerateEv
mov ecx, dword ptr [esp + 010h]
mov edi, eax
jmp short loc_50111d
loc_501115:
mov edi, dword ptr [esp + 018h]
mov ebp, dword ptr [esp + 018h]
loc_50111d:
test di, di
jle short loc_50112a
fld dword ptr ds:[unk_858b1c]
jmp short loc_50112e
loc_50112a:
fld dword ptr [esp + 018h]
loc_50112e:
test bp, bp
pop ebp
jle short loc_50113c
fstp st(0)
fld dword ptr ds:[unk_85901c]
loc_50113c:
fld dword ptr [ecx + 09C4h]
fmul dword ptr ds:[unk_862d18]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jnp short loc_501170
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_501178
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_501178
loc_501170:
fstp st(0)
fld dword ptr ds:[fOne]
loc_501178:
fld dword ptr ds:[unk_b6ba90]
fmul st(0), st(1)
fadd dword ptr ds:[unk_8cbfac]
fstp dword ptr [esp + 0Ch]
fld dword ptr ds:[unk_b6ba94]
fmul st(0), st(1)
fld dword ptr ds:[unk_8cbfbc]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fadd dword ptr ds:[unk_8cbfb4]
fadd st(0), st(2)
fstp dword ptr [esp + 014h]
fstp st(0)
fstp st(0)
fld dword ptr [esi + 022Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_5011cb
mov eax, dword ptr [esp + 014h]
mov dword ptr [esi + 022Ch], eax
loc_5011cb:
fld dword ptr [esp + 014h]
fcomp dword ptr [esi + 022Ch]
fld dword ptr [esi + 022Ch]
fnstsw ax
test ah, 1
jne short loc_5011fb
fadd dword ptr ds:[unk_862d04]
fld dword ptr [esp + 014h]
fcomp st(1)
fnstsw ax
test ah, 5
jnp short loc_50120e
loc_5011f5:
fstp dword ptr [esp + 014h]
jmp short loc_501210
loc_5011fb:
fsub dword ptr ds:[unk_862d04]
fld dword ptr [esp + 014h]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_5011f5
loc_50120e:
fstp st(0)
loc_501210:
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 0Ch]
push 040600000h
push edx
mov eax, ecx
mov dword ptr [esi + 022Ch], ecx
xor ecx, ecx
mov cx, word ptr [esi + 0DCh]
xor edx, edx
mov dx, word ptr [esi + 0E0h]
push eax
push 0
push ecx
mov ecx, esi
push edx
push 1
call near ptr _ZN21CAEVehicleAudioEntity25UpdateGenericVehicleSoundEssssfff
pop edi
pop esi
pop ebx
pop ecx
ret 4
loc_50124d:
xor edi, edi
nop
loc_501250:
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs
inc edi
cmp di, 0Ch
jl short loc_501250
pop edi
loc_501260:
pop esi
pop ebx
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
