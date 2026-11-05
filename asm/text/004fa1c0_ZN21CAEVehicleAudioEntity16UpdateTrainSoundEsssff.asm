.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AESoundManager:byte
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern unk_8cbef4:byte
extern unk_8cbefc:byte
extern unk_8cbf00:byte
extern unk_8cbf18:byte
extern unk_8cbf1c:byte
public _ZN21CAEVehicleAudioEntity16UpdateTrainSoundEsssff
public loc_4fa21a
public loc_4fa21d
public loc_4fa270
public loc_4fa29c
public loc_4fa29f
public loc_4fa2fd
public loc_4fa308
public loc_4fa334
public loc_4fa337
public loc_4fa392
public loc_4fa398
public loc_4fa39b
public loc_4fa3c7
public loc_4fa3dc
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity16UpdateTrainSoundEsssff:
push ebx
push esi
mov esi, ecx
mov cx, word ptr [esi + 0E0h]
cmp cx, -1
push edi
je near ptr loc_4fa3dc
fld dword ptr [esp + 020h]
movsx ebx, word ptr [esp + 010h]
fadd dword ptr [esi + 0D8h]
mov eax, dword ptr [esi + ebx*8 + 0E8h]
test eax, eax
fstp dword ptr [esp + 020h]
jne near ptr loc_4fa3c7
mov eax, ebx
dec eax
je near ptr loc_4fa308
dec eax
je short loc_4fa270
dec eax
jne near ptr loc_4fa3dc
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4fa21a
lea eax, [ecx + 030h]
jmp short loc_4fa21d
loc_4fa21a:
add eax, 4
loc_4fa21d:
mov ecx, dword ptr [esp + 020h]
push 0
push 0
push 0
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push ecx
mov ecx, dword ptr [eax]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 044h]
push esi
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esp + 044h]
push ecx
lea edi, [esi + 8]
push edx
mov ecx, edi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov eax, dword ptr ds:[unk_8cbef4]
mov dword ptr [esi + 020h], eax
jmp near ptr loc_4fa39b
loc_4fa270:
push ecx
xor ecx, ecx
mov cx, word ptr [esi + 0DCh]
push ecx
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr loc_4fa3dc
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4fa29c
lea eax, [ecx + 030h]
jmp short loc_4fa29f
loc_4fa29c:
add eax, 4
loc_4fa29f:
mov edx, dword ptr [esp + 020h]
push 0
push 0
push 0
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 040h]
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [esp + 044h]
push esi
push ecx
lea edi, [esi + 8]
push edx
mov ecx, edi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
cmp word ptr [esi + 0DCh], 085h
jne short loc_4fa2fd
mov eax, dword ptr ds:[unk_8cbf1c]
mov dword ptr [esi + 020h], eax
jmp near ptr loc_4fa39b
loc_4fa2fd:
mov ecx, dword ptr ds:[unk_8cbf00]
jmp near ptr loc_4fa398
loc_4fa308:
xor edx, edx
mov dx, word ptr [esi + 0DCh]
push ecx
mov ecx, offset AEAudioHardware
push edx
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr loc_4fa3dc
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4fa334
lea eax, [ecx + 030h]
jmp short loc_4fa337
loc_4fa334:
add eax, 4
loc_4fa337:
mov ecx, dword ptr [esp + 020h]
push 0
push 0
push 0
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push ecx
mov ecx, dword ptr [eax]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 044h]
push esi
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esp + 044h]
push ecx
lea edi, [esi + 8]
push edx
mov ecx, edi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
cmp word ptr [esi + 0DCh], 085h
jne short loc_4fa392
mov eax, dword ptr ds:[unk_8cbf18]
mov dword ptr [esi + 020h], eax
jmp short loc_4fa39b
loc_4fa392:
mov ecx, dword ptr ds:[unk_8cbefc]
loc_4fa398:
mov dword ptr [esi + 020h], ecx
loc_4fa39b:
mov edx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 01Ch]
push edi
mov ecx, offset AESoundManager
mov dword ptr [esi + 01Ch], edx
mov dword ptr [esi + 024h], eax
mov word ptr [esi + 05Eh], 4
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov dword ptr [esi + ebx*8 + 0E8h], eax
pop edi
pop esi
pop ebx
ret 014h
loc_4fa3c7:
mov ecx, dword ptr [esp + 020h]
mov dword ptr [eax + 014h], ecx
mov edx, dword ptr [esi + ebx*8 + 0E8h]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [edx + 01Ch], eax
loc_4fa3dc:
pop edi
pop esi
pop ebx
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
