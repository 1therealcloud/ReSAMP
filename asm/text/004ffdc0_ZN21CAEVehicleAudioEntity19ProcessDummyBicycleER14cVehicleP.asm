.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN15CAEAudioUtility10AudioLog10Ef:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN21CAEVehicleAudioEntity15RequestBankSlotEs:near
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern sub_4f60b0:near
extern sub_4f9710:near
extern unk_858c48:byte
extern unk_858c84:byte
extern unk_85a310:byte
extern unk_8cbd5c:byte
extern unk_8cbd60:byte
extern unk_8cbd64:byte
extern unk_8cbebc:byte
extern unk_8cbec0:byte
extern unk_b6b9a0:byte
extern unk_b6ba6c:byte
extern unk_b6ba70:byte
extern unk_b6bac8:byte
public _ZN21CAEVehicleAudioEntity19ProcessDummyBicycleER14cVehicleParams
public loc_4ffdf3
public loc_4ffe48
public loc_4ffe6f
public loc_4ffe9a
public loc_4ffeb8
public loc_4ffec0
public loc_4ffed9
public loc_4fff50
public loc_4fff82
public loc_4fff8c
public loc_500029
public loc_500031
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity19ProcessDummyBicycleER14cVehicleParams:
sub esp, 0Ch
push esi
mov esi, ecx
cmp word ptr [esi + 0E0h], -1
jne short loc_4ffdf3
xor eax, eax
mov ax, word ptr [esi + 0DCh]
push eax
call near ptr _ZN21CAEVehicleAudioEntity15RequestBankSlotEs
add esp, 4
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
mov word ptr [esi + 0E0h], ax
je near ptr loc_500031
loc_4ffdf3:
xor ecx, ecx
mov cx, word ptr [esi + 0E0h]
xor edx, edx
mov dx, word ptr [esi + 0DCh]
push ecx
mov ecx, offset AEAudioHardware
push edx
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_4ffe6f
mov ax, word ptr [esi + 0E0h]
db 066h,02Dh,07h,00h ; sub ax, 7
test ax, ax
jl short loc_4ffe48
db 066h,03Dh,0Ah,00h ; cmp ax, 0xa
jge short loc_4ffe48
movsx eax, ax
mov cx, word ptr [eax*4 + unk_b6b9a0]
cmp cx, word ptr [esi + 0DCh]
sete al
test al, al
jne near ptr loc_500031
loc_4ffe48:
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
loc_4ffe6f:
push ebx
push edi
mov edi, dword ptr [esp + 01Ch]
mov edx, dword ptr [edi + 014h]
fld dword ptr [edi + 01Ch]
fdiv dword ptr [edx + 058h]
mov eax, dword ptr [edi + 010h]
movzx cx, byte ptr [eax + 0804h]
fcom dword ptr ds:[fZero]
fld st(0)
fnstsw ax
test ah, 5
jp short loc_4ffe9a
fchs
loc_4ffe9a:
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 5
jp short loc_4ffeb8
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4ffec0
fchs
jmp short loc_4ffec0
loc_4ffeb8:
fstp st(0)
fld qword ptr ds:[unk_85a310]
loc_4ffec0:
fst dword ptr [esp + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_4ffed9
mov dword ptr [esp + 01Ch], 0
loc_4ffed9:
movsx eax, cx
mov dword ptr [esp + 0Ch], eax
push ecx
fild dword ptr [esp + 010h]
fst dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c84]
fmul dword ptr [esp + 020h]
fstp dword ptr [esp]
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
mov ecx, dword ptr [edi + 010h]
add esp, 4
fadd dword ptr [esi + 0D8h]
fadd dword ptr ds:[unk_8cbebc]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_b6ba6c]
fmul dword ptr ds:[unk_858c48]
fld dword ptr ds:[unk_b6ba6c]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
fadd dword ptr ds:[unk_8cbd5c]
fld dword ptr [ecx + 0648h]
fsin
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4fff50
fchs
loc_4fff50:
fmul dword ptr ds:[unk_8cbd60]
mov al, byte ptr [ecx + 0834h]
test al, al
fadd dword ptr ds:[fOne]
fmul st(0), st(1)
fstp dword ptr [esp + 010h]
fstp st(0)
je short loc_4fff82
mov ecx, dword ptr [esp + 01Ch]
push ecx
mov ecx, esi
call near ptr sub_4f60b0
fstp dword ptr [esp + 0Ch]
mov bl, 1
jmp short loc_4fff8c
loc_4fff82:
mov dword ptr [esp + 0Ch], 0
xor bl, bl
loc_4fff8c:
mov edx, dword ptr [esp + 0Ch]
push edx
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
mov eax, dword ptr [esp + 014h]
mov edi, dword ptr [esp + 018h]
fadd dword ptr [esi + 0D8h]
add esp, 4
xor ecx, ecx
fadd dword ptr ds:[unk_8cbec0]
mov cx, word ptr [esi + 0E0h]
push eax
push edi
fstp dword ptr [esp + 014h]
push 0
fld dword ptr ds:[unk_b6ba70]
fmul dword ptr [esp + 028h]
push ecx
fadd dword ptr ds:[unk_8cbd64]
push 1
mov ecx, esi
fstp dword ptr [esp + 030h]
call near ptr sub_4f9710
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 0Ch]
xor ecx, ecx
mov cx, word ptr [esi + 0E0h]
push edx
push eax
push 1
push ecx
push 2
mov ecx, esi
call near ptr sub_4f9710
test bl, bl
jne short loc_500029
mov al, byte ptr ds:[unk_b6bac8]
test al, al
je short loc_500029
xor edx, edx
mov dx, word ptr [esi + 0E0h]
push 03F800000h
push edi
push 1
mov ecx, esi
push edx
push 3
call near ptr sub_4f9710
loc_500029:
pop edi
mov byte ptr ds:[unk_b6bac8], bl
pop ebx
loc_500031:
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
