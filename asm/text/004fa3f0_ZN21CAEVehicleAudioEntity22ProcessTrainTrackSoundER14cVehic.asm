.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN15CAEAudioUtility10AudioLog10Ef:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN21CAEVehicleAudioEntity15RequestBankSlotEs:near
extern _ZN21CAEVehicleAudioEntity16UpdateTrainSoundEsssff:near
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern unk_858c14:byte
extern unk_8cbf08:byte
extern unk_8cbf14:byte
extern unk_8cbf2c:byte
extern unk_8cbf38:byte
extern unk_8cbf54:byte
extern unk_b6b9a0:byte
extern unk_b6ba78:byte
extern unk_b6ba84:byte
public _ZN21CAEVehicleAudioEntity22ProcessTrainTrackSoundER14cVehicleParams
public loc_4fa423
public loc_4fa478
public loc_4fa498
public loc_4fa4b6
public loc_4fa4c7
public loc_4fa4ff
public loc_4fa52b
public loc_4fa53c
public loc_4fa54f
public loc_4fa56a
public loc_4fa585
public loc_4fa5a0
public loc_4fa5bb
public loc_4fa5bd
public loc_4fa5dc
public loc_4fa5e1
public loc_4fa624
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity22ProcessTrainTrackSoundER14cVehicleParams:
sub esp, 0Ch
push edi
mov edi, ecx
cmp word ptr [edi + 0E0h], -1
jne short loc_4fa423
xor eax, eax
mov ax, word ptr [edi + 0DCh]
push eax
call near ptr _ZN21CAEVehicleAudioEntity15RequestBankSlotEs
add esp, 4
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
mov word ptr [edi + 0E0h], ax
je near ptr loc_4fa624
loc_4fa423:
xor ecx, ecx
mov cx, word ptr [edi + 0E0h]
xor edx, edx
mov dx, word ptr [edi + 0DCh]
push ecx
mov ecx, offset AEAudioHardware
push edx
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_4fa498
mov ax, word ptr [edi + 0E0h]
db 066h,02Dh,07h,00h ; sub ax, 7
test ax, ax
jl short loc_4fa478
db 066h,03Dh,0Ah,00h ; cmp ax, 0xa
jge short loc_4fa478
movsx eax, ax
mov cx, word ptr [eax*4 + unk_b6b9a0]
cmp cx, word ptr [edi + 0DCh]
sete al
test al, al
jne near ptr loc_4fa624
loc_4fa478:
xor edx, edx
mov dx, word ptr [edi + 0DCh]
push edx
call near ptr _ZN21CAEVehicleAudioEntity15RequestBankSlotEs
add esp, 4
mov word ptr [edi + 0E0h], ax
pop edi
add esp, 0Ch
ret 4
loc_4fa498:
cmp word ptr [edi + 0DCh], 085h
jne short loc_4fa4b6
mov eax, dword ptr ds:[unk_8cbf38]
mov ecx, dword ptr ds:[unk_8cbf2c]
mov edx, dword ptr ds:[unk_b6ba84]
jmp short loc_4fa4c7
loc_4fa4b6:
mov eax, dword ptr ds:[unk_8cbf14]
mov ecx, dword ptr ds:[unk_8cbf08]
mov edx, dword ptr ds:[unk_b6ba78]
loc_4fa4c7:
mov dword ptr [esp + 4], eax
mov eax, dword ptr [esp + 014h]
push esi
mov esi, dword ptr [eax + 010h]
test byte ptr [esi + 05B9h], 1
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 0Ch], edx
jne short loc_4fa53c
fld dword ptr [esi + 05A4h]
fcomp dword ptr ds:[fZero]
fld dword ptr [esi + 05A4h]
fnstsw ax
test ah, 5
jp short loc_4fa4ff
fchs
loc_4fa4ff:
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jnp short loc_4fa54f
fld dword ptr [esi + 05A4h]
fcomp dword ptr ds:[fZero]
fld dword ptr [esi + 05A4h]
fnstsw ax
test ah, 5
jp short loc_4fa52b
fchs
loc_4fa52b:
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_4fa54f
loc_4fa53c:
fld dword ptr ds:[fZero]
mov dword ptr [esp + 8], 0C2C80000h
jmp near ptr loc_4fa5dc
loc_4fa54f:
fld dword ptr [esi + 05A4h]
fcomp dword ptr ds:[fZero]
fld dword ptr [esi + 05A4h]
fnstsw ax
test ah, 5
jp short loc_4fa56a
fchs
loc_4fa56a:
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_4fa585
mov dword ptr [esp + 018h], 03F800000h
jmp short loc_4fa5bd
loc_4fa585:
fld dword ptr [esi + 05A4h]
fcomp dword ptr ds:[fZero]
fld dword ptr [esi + 05A4h]
fnstsw ax
test ah, 5
jp short loc_4fa5a0
fchs
loc_4fa5a0:
fcom dword ptr ds:[unk_858c14]
fst dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp short loc_4fa5bb
mov dword ptr [esp + 8], 0C2C80000h
jmp short loc_4fa5dc
loc_4fa5bb:
fstp st(0)
loc_4fa5bd:
mov ecx, dword ptr [esp + 018h]
push ecx
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
add esp, 4
fadd dword ptr [esp + 8]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 018h]
loc_4fa5dc:
mov eax, esi
xor ecx, ecx
pop esi
loc_4fa5e1:
mov eax, dword ptr [eax + 05D0h]
inc ecx
test eax, eax
jne short loc_4fa5e1
mov edx, dword ptr [esp + 4]
fmul dword ptr [esp + 8]
push edx
movsx eax, cx
cdq
mov ecx, 5
idiv ecx
push ecx
fadd dword ptr [esp + 014h]
mov ecx, edi
fmul dword ptr [edx*4 + unk_8cbf54]
xor edx, edx
mov dx, word ptr [edi + 0E0h]
fstp dword ptr [esp]
push 2
push edx
push 2
call near ptr _ZN21CAEVehicleAudioEntity16UpdateTrainSoundEsssff
loc_4fa624:
pop edi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
