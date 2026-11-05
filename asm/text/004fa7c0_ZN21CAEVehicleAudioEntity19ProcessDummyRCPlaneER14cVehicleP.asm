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
extern unk_858b1c:byte
extern unk_858cc4:byte
extern unk_858fcc:byte
extern unk_8595f0:byte
extern unk_862d04:byte
extern unk_862d08:byte
extern unk_862d10:byte
extern unk_862d18:byte
extern unk_b6b9a0:byte
extern unk_b6ba04:byte
public _ZN21CAEVehicleAudioEntity19ProcessDummyRCPlaneER14cVehicleParams
public loc_4fa7fb
public loc_4fa850
public loc_4fa877
public loc_4fa884
public loc_4fa89b
public loc_4fa8cf
public loc_4fa8db
public loc_4fa8ea
public loc_4fa8f9
public loc_4fa945
public loc_4fa962
public loc_4fa972
public loc_4fa987
public loc_4fa9e4
public loc_4faa0e
public loc_4faa14
public loc_4faa34
public loc_4faa47
public loc_4faa49
public loc_4faa71
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity19ProcessDummyRCPlaneER14cVehicleParams:
sub esp, 010h
push esi
mov esi, ecx
cmp word ptr [esi + 0E0h], -1
mov dword ptr [esp + 8], 0
jne short loc_4fa7fb
xor eax, eax
mov ax, word ptr [esi + 0DCh]
push eax
call near ptr _ZN21CAEVehicleAudioEntity15RequestBankSlotEs
add esp, 4
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
mov word ptr [esi + 0E0h], ax
je near ptr loc_4faa71
loc_4fa7fb:
xor ecx, ecx
mov cx, word ptr [esi + 0E0h]
xor edx, edx
mov dx, word ptr [esi + 0DCh]
push ecx
mov ecx, offset AEAudioHardware
push edx
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_4fa877
mov ax, word ptr [esi + 0E0h]
db 066h,02Dh,07h,00h ; sub ax, 7
test ax, ax
jl short loc_4fa850
db 066h,03Dh,0Ah,00h ; cmp ax, 0xa
jge short loc_4fa850
movsx eax, ax
mov cx, word ptr [eax*4 + unk_b6b9a0]
cmp cx, word ptr [esi + 0DCh]
sete al
test al, al
jne near ptr loc_4faa71
loc_4fa850:
xor edx, edx
mov dx, word ptr [esi + 0DCh]
push edx
call near ptr _ZN21CAEVehicleAudioEntity15RequestBankSlotEs
add esp, 4
mov word ptr [esi + 0E0h], ax
mov byte ptr [esi + 0A9h], 0
pop esi
add esp, 010h
ret 4
loc_4fa877:
mov al, byte ptr [esi + 0A8h]
test al, al
push edi
je short loc_4fa89b
xor edi, edi
loc_4fa884:
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs
inc edi
cmp di, 0Ch
jl short loc_4fa884
pop edi
pop esi
add esp, 010h
ret 4
loc_4fa89b:
mov edi, dword ptr [esp + 01Ch]
mov eax, dword ptr [edi + 010h]
fld dword ptr [eax + 09C4h]
mov eax, dword ptr ds:[_ZN21CAEVehicleAudioEntity15s_pPlayerDriverE]
test eax, eax
fmul dword ptr ds:[unk_862d18]
fstp dword ptr [esp + 01Ch]
je short loc_4fa8cf
mov al, byte ptr [esi + 0A5h]
test al, al
je short loc_4fa8cf
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity16GetAccelAndBrakeER14cVehicleParams
jmp short loc_4fa8db
loc_4fa8cf:
mov word ptr [edi + 020h], 0
mov word ptr [edi + 022h], 0
loc_4fa8db:
cmp word ptr [edi + 020h], 0
jle short loc_4fa8ea
mov dword ptr [esp + 0Ch], 03DCCCCCDh
loc_4fa8ea:
cmp word ptr [edi + 022h], 0
jle short loc_4fa8f9
mov dword ptr [esp + 0Ch], 0BD4CCCCDh
loc_4fa8f9:
mov ecx, dword ptr [edi + 010h]
mov eax, dword ptr [ecx + 014h]
fld dword ptr [eax + 014h]
fadd dword ptr [eax + 010h]
fmul dword ptr ds:[fZero]
fadd dword ptr [eax + 018h]
fmul qword ptr ds:[unk_862d10]
fstp dword ptr [esp + 010h]
fld dword ptr [eax + 4]
fadd dword ptr [eax]
fmul dword ptr ds:[fZero]
fadd dword ptr [eax + 8]
fst dword ptr [esp + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4fa945
fld dword ptr [esp + 8]
fmul qword ptr ds:[unk_862d10]
fstp dword ptr [esp + 8]
loc_4fa945:
fld dword ptr [esp + 01Ch]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne near ptr loc_4faa14
mov dword ptr [esp + 01Ch], 03F800000h
loc_4fa962:
fld dword ptr [esp + 01Ch]
fsub dword ptr ds:[unk_858cc4]
fmul dword ptr ds:[unk_8595f0]
loc_4fa972:
fcom qword ptr ds:[unk_862d08]
fnstsw ax
test ah, 041h
je short loc_4fa987
fstp st(0)
fld qword ptr ds:[unk_862d08]
loc_4fa987:
push ecx
fstp dword ptr [esp]
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
add esp, 4
fadd dword ptr ds:[unk_b6ba04]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 8]
fmul dword ptr ds:[unk_858b1c]
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858fcc]
faddp st(1), st(0)
fadd dword ptr [esp + 0Ch]
fadd dword ptr ds:[fOne]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esi + 022Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4fa9e4
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [esi + 022Ch], edx
loc_4fa9e4:
fld dword ptr [esp + 01Ch]
fcomp dword ptr [esi + 022Ch]
fld dword ptr [esi + 022Ch]
fnstsw ax
test ah, 1
jne short loc_4faa34
fadd dword ptr ds:[unk_862d04]
fld dword ptr [esp + 01Ch]
fcomp st(1)
fnstsw ax
test ah, 5
jnp short loc_4faa47
loc_4faa0e:
fstp dword ptr [esp + 01Ch]
jmp short loc_4faa49
loc_4faa14:
fld dword ptr [esp + 01Ch]
fcomp dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 5
jp near ptr loc_4fa962
fld dword ptr ds:[fZero]
jmp near ptr loc_4fa972
loc_4faa34:
fsub dword ptr ds:[unk_862d04]
fld dword ptr [esp + 01Ch]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_4faa0e
loc_4faa47:
fstp st(0)
loc_4faa49:
mov eax, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 014h]
mov ecx, eax
mov dword ptr [esi + 022Ch], eax
push ecx
xor eax, eax
mov ax, word ptr [esi + 0E0h]
push edx
push 0
mov ecx, esi
push eax
push 2
call near ptr sub_4f93c0
pop edi
loc_4faa71:
pop esi
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
