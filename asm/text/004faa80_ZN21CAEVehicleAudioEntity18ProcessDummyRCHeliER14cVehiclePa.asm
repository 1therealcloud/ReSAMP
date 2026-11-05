.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN15CAEAudioUtility10AudioLog10Ef:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN21CAEVehicleAudioEntity15RequestBankSlotEs:near
extern _ZN21CAEVehicleAudioEntity15s_pPlayerDriverE:byte
extern _ZN21CAEVehicleAudioEntity16GetAccelAndBrakeER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs:near
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern sub_4f93c0:near
extern unk_858b8c:byte
extern unk_858c98:byte
extern unk_858cc4:byte
extern unk_8595f0:byte
extern unk_862d00:byte
extern unk_862d04:byte
extern unk_862d08:byte
extern unk_862d1c:byte
extern unk_8cbf68:byte
extern unk_8cbf6c:byte
extern unk_b6b9a0:byte
public _ZN21CAEVehicleAudioEntity18ProcessDummyRCHeliER14cVehicleParams
public loc_4faabb
public loc_4fab10
public loc_4fab37
public loc_4fab44
public loc_4fab5b
public loc_4fab8f
public loc_4fab9b
public loc_4fabaa
public loc_4fabb9
public loc_4fabf5
public loc_4fabff
public loc_4fac1c
public loc_4fac2c
public loc_4fac41
public loc_4faca3
public loc_4faccd
public loc_4facd3
public loc_4facf3
public loc_4fad06
public loc_4fad08
public loc_4fad30
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity18ProcessDummyRCHeliER14cVehicleParams:
sub esp, 0Ch
push esi
mov esi, ecx
cmp word ptr [esi + 0E0h], -1
mov dword ptr [esp + 4], 0
jne short loc_4faabb
xor eax, eax
mov ax, word ptr [esi + 0DCh]
push eax
call near ptr _ZN21CAEVehicleAudioEntity15RequestBankSlotEs
add esp, 4
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
mov word ptr [esi + 0E0h], ax
je near ptr loc_4fad30
loc_4faabb:
xor ecx, ecx
mov cx, word ptr [esi + 0E0h]
xor edx, edx
mov dx, word ptr [esi + 0DCh]
push ecx
mov ecx, offset AEAudioHardware
push edx
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_4fab37
mov ax, word ptr [esi + 0E0h]
db 066h,02Dh,07h,00h ; sub ax, 7
test ax, ax
jl short loc_4fab10
db 066h,03Dh,0Ah,00h ; cmp ax, 0xa
jge short loc_4fab10
movsx eax, ax
mov cx, word ptr [eax*4 + unk_b6b9a0]
cmp cx, word ptr [esi + 0DCh]
sete al
test al, al
jne near ptr loc_4fad30
loc_4fab10:
xor edx, edx
mov dx, word ptr [esi + 0DCh]
push edx
call near ptr _ZN21CAEVehicleAudioEntity15RequestBankSlotEs
add esp, 4
mov word ptr [esi + 0E0h], ax
mov byte ptr [esi + 0A9h], 0
pop esi
add esp, 0Ch
ret 4
loc_4fab37:
mov al, byte ptr [esi + 0A8h]
test al, al
push edi
je short loc_4fab5b
xor edi, edi
loc_4fab44:
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs
inc edi
cmp di, 0Ch
jl short loc_4fab44
pop edi
pop esi
add esp, 0Ch
ret 4
loc_4fab5b:
mov edi, dword ptr [esp + 018h]
mov eax, dword ptr [edi + 010h]
fld dword ptr [eax + 084Ch]
mov eax, dword ptr ds:[_ZN21CAEVehicleAudioEntity15s_pPlayerDriverE]
test eax, eax
fmul dword ptr ds:[unk_862d1c]
fstp dword ptr [esp + 018h]
je short loc_4fab8f
mov al, byte ptr [esi + 0A5h]
test al, al
je short loc_4fab8f
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity16GetAccelAndBrakeER14cVehicleParams
jmp short loc_4fab9b
loc_4fab8f:
mov word ptr [edi + 020h], 0
mov word ptr [edi + 022h], 0
loc_4fab9b:
cmp word ptr [edi + 020h], 0
jle short loc_4fabaa
mov dword ptr [esp + 8], 03DCCCCCDh
loc_4fabaa:
cmp word ptr [edi + 022h], 0
jle short loc_4fabb9
mov dword ptr [esp + 8], 0BD4CCCCDh
loc_4fabb9:
mov ecx, dword ptr [edi + 010h]
mov eax, dword ptr [ecx + 014h]
fld dword ptr [eax + 024h]
add eax, 020h
fadd dword ptr [eax]
fmul dword ptr ds:[fZero]
fadd dword ptr [eax + 8]
fsubr dword ptr ds:[fOne]
fmul dword ptr ds:[unk_858b8c]
fdiv dword ptr ds:[unk_8cbf6c]
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_4fabf5
fstp dword ptr [esp + 0Ch]
jmp short loc_4fabff
loc_4fabf5:
fstp st(0)
mov dword ptr [esp + 0Ch], 03F800000h
loc_4fabff:
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne near ptr loc_4facd3
mov dword ptr [esp + 018h], 03F800000h
loc_4fac1c:
fld dword ptr [esp + 018h]
fsub dword ptr ds:[unk_858cc4]
fmul dword ptr ds:[unk_8595f0]
loc_4fac2c:
fcom qword ptr ds:[unk_862d08]
fnstsw ax
test ah, 041h
je short loc_4fac41
fstp st(0)
fld qword ptr ds:[unk_862d08]
loc_4fac41:
fstp dword ptr [esp + 018h]
mov edx, dword ptr [esp + 018h]
push edx
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
add esp, 4
fadd dword ptr ds:[unk_8cbf68]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_862d00]
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858cc4]
faddp st(1), st(0)
fadd dword ptr [esp + 8]
fadd dword ptr ds:[unk_858c98]
fstp dword ptr [esp + 018h]
fld dword ptr [esi + 022Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4faca3
mov eax, dword ptr [esp + 018h]
mov dword ptr [esi + 022Ch], eax
loc_4faca3:
fld dword ptr [esp + 018h]
fcomp dword ptr [esi + 022Ch]
fld dword ptr [esi + 022Ch]
fnstsw ax
test ah, 1
jne short loc_4facf3
fadd dword ptr ds:[unk_862d04]
fld dword ptr [esp + 018h]
fcomp st(1)
fnstsw ax
test ah, 5
jnp short loc_4fad06
loc_4faccd:
fstp dword ptr [esp + 018h]
jmp short loc_4fad08
loc_4facd3:
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 5
jp near ptr loc_4fac1c
fld dword ptr ds:[fZero]
jmp near ptr loc_4fac2c
loc_4facf3:
fsub dword ptr ds:[unk_862d04]
fld dword ptr [esp + 018h]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_4faccd
loc_4fad06:
fstp st(0)
loc_4fad08:
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 010h]
mov edx, ecx
mov dword ptr [esi + 022Ch], ecx
xor ecx, ecx
mov cx, word ptr [esi + 0E0h]
push edx
push eax
push 0
push ecx
push 2
mov ecx, esi
call near ptr sub_4f93c0
pop edi
loc_4fad30:
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
