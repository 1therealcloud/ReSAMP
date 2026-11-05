.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN22CAETwinLoopSoundEntity18StopSoundAndForgetEv:near
extern _ZN8CAESoundD2Ev:near
extern _eh_handler_4fa630:near
extern sub_4f28a0:near
extern sub_4f29a0:near
extern sub_4f2cb0:near
extern unk_8cbef8:byte
public _ZN21CAEVehicleAudioEntity19PlayTrainBrakeSoundEsff
public loc_4fa6ba
public loc_4fa6bd
public loc_4fa6ea
public loc_4fa6f1
public loc_4fa714
public loc_4fa729
public loc_4fa767
public loc_4fa76a
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity19PlayTrainBrakeSoundEsff:
push -1
push offset _eh_handler_4fa630
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 078h
push ebx
push esi
push edi
mov esi, ecx
mov dword ptr [esp + 018h], 0
xor eax, eax
mov ax, word ptr [esi + 0DEh]
or ebx, 0FFFFFFFFh
cmp ax, bx
mov dword ptr [esp + 08Ch], 0
je short loc_4fa6ea
push 028h
push eax
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je short loc_4fa6ea
fld dword ptr [esp + 09Ch]
mov ax, word ptr [esi + 0156h]
fadd dword ptr [esi + 0D8h]
mov edi, dword ptr [esp + 094h]
cmp ax, di
fstp dword ptr [esp + 0Ch]
jne short loc_4fa714
cmp ax, bx
je short loc_4fa6ea
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4fa6ba
lea eax, [ecx + 030h]
jmp short loc_4fa6bd
loc_4fa6ba:
add eax, 4
loc_4fa6bd:
mov ecx, dword ptr [esp + 098h]
mov edx, dword ptr [esp + 0Ch]
push ecx
push edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
lea ecx, [esi + 0184h]
call near ptr sub_4f29a0
loc_4fa6ea:
mov dword ptr [esp + 08Ch], ebx
loc_4fa6f1:
lea ecx, [esp + 010h]
call near ptr _ZN8CAESoundD2Ev
mov ecx, dword ptr [esp + 084h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
add esp, 084h
ret 0Ch
loc_4fa714:
cmp word ptr [esi + 020Ch], 0
je short loc_4fa729
lea ecx, [esi + 0184h]
call near ptr _ZN22CAETwinLoopSoundEntity18StopSoundAndForgetEv
loc_4fa729:
cmp di, bx
mov word ptr [esi + 0156h], di
je short loc_4fa6ea
push -1
push -1
push 03E8h
push 0C8h
push esi
lea ecx, [edi + 1]
push ecx
push edi
lea ebx, [esi + 0184h]
push 028h
mov ecx, ebx
call near ptr sub_4f28a0
mov esi, dword ptr [esi + 4]
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_4fa767
add eax, 030h
jmp short loc_4fa76a
loc_4fa767:
lea eax, [esi + 4]
loc_4fa76a:
mov edx, dword ptr ds:[unk_8cbef8]
mov ecx, dword ptr [esp + 098h]
push 0
push 03F800000h
push edx
mov edx, dword ptr [esp + 018h]
push ecx
push edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, ebx
call near ptr sub_4f2cb0
mov dword ptr [esp + 08Ch], 0FFFFFFFFh
jmp near ptr loc_4fa6f1
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
