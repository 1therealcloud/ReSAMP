.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AESoundManager:byte
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESoundD2Ev:near
extern _eh_handler_4f9710:near
extern unk_8cc1d8:byte
extern unk_8cc1da:byte
public sub_4f9710
public loc_4f976d
public loc_4f9779
public loc_4f978c
public loc_4f97a9
public loc_4f97f0
public loc_4f97f3
public loc_4f9870
public loc_4f989a
public loc_4f989d
public loc_4f98ef
public loc_4f98fe
public loc_4f9901
public loc_4f9951
public loc_4f9986
public loc_4f99a1
.text segment byte public use32 'CODE'
sub_4f9710:
push -1
push offset _eh_handler_4f9710
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 074h
push ebx
push esi
push edi
mov esi, ecx
mov dword ptr [esp + 014h], 0
mov cx, word ptr [esi + 0E0h]
cmp cx, -1
mov dword ptr [esp + 088h], 0
je near ptr loc_4f99a1
mov bx, word ptr [esp + 090h]
movsx edi, bx
mov eax, edi
dec eax
je short loc_4f978c
dec eax
je short loc_4f976d
dec eax
jne short loc_4f97a9
push 2
push 027h
jmp short loc_4f9779
loc_4f976d:
xor eax, eax
mov ax, word ptr [esi + 0DEh]
push 028h
push eax
loc_4f9779:
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_4f97a9
jmp near ptr loc_4f99a1
loc_4f978c:
push ecx
xor ecx, ecx
mov cx, word ptr [esi + 0DCh]
push ecx
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr loc_4f99a1
loc_4f97a9:
cmp bx, 3
jne near ptr loc_4f9870
mov eax, dword ptr [esi + 0100h]
test eax, eax
jne near ptr loc_4f99a1
push 3
push 0
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
movsx eax, ax
shl eax, 2
mov dx, word ptr [eax + unk_8cc1d8]
mov di, word ptr [eax + unk_8cc1da]
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
add esp, 8
test ecx, ecx
je short loc_4f97f0
lea eax, [ecx + 030h]
jmp short loc_4f97f3
loc_4f97f0:
add eax, 4
loc_4f97f3:
mov ecx, dword ptr [esp + 09Ch]
mov ebx, dword ptr [eax]
push 0
push 0
push 0
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push ecx
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], ebx
mov ebx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push esi
mov dword ptr [ecx + 4], ebx
push edx
mov dword ptr [ecx + 8], eax
push 2
lea ecx, [esp + 044h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov ecx, dword ptr [esp + 09Ch]
mov edx, dword ptr [esp + 0A0h]
lea eax, [esp + 0Ch]
mov dword ptr [esp + 020h], ecx
push eax
mov ecx, offset AESoundManager
mov dword ptr [esp + 02Ch], edx
mov word ptr [esp + 066h], 024h
mov word ptr [esp + 06Ch], di
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov dword ptr [esi + 0100h], eax
jmp near ptr loc_4f99a1
loc_4f9870:
mov eax, dword ptr [esi + edi*8 + 0E8h]
test eax, eax
jne near ptr loc_4f9986
mov eax, edi
dec eax
je short loc_4f98ef
dec eax
jne near ptr loc_4f99a1
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4f989a
lea eax, [ecx + 030h]
jmp short loc_4f989d
loc_4f989a:
add eax, 4
loc_4f989d:
mov edx, dword ptr [eax]
push 0
push 0
push 0
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push 0
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 0C0h]
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [esp + 0C4h]
push esi
push ecx
push edx
lea ecx, [esp + 044h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov dword ptr [esp + 024h], 03FC00000h
jmp short loc_4f9951
loc_4f98ef:
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4f98fe
lea eax, [ecx + 030h]
jmp short loc_4f9901
loc_4f98fe:
add eax, 4
loc_4f9901:
mov edx, dword ptr [eax]
push 0
push 0
push 0
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push 0
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 0C0h]
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [esp + 0C4h]
push esi
push ecx
push edx
lea ecx, [esp + 044h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov dword ptr [esp + 024h], 040200000h
loc_4f9951:
mov ecx, dword ptr [esp + 0A0h]
mov eax, dword ptr [esp + 09Ch]
lea edx, [esp + 0Ch]
mov dword ptr [esp + 028h], ecx
push edx
mov ecx, offset AESoundManager
mov dword ptr [esp + 024h], eax
mov word ptr [esp + 066h], 4
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov dword ptr [esi + edi*8 + 0E8h], eax
jmp short loc_4f99a1
loc_4f9986:
mov ecx, dword ptr [esp + 09Ch]
mov edx, dword ptr [esp + 0A0h]
mov dword ptr [eax + 014h], ecx
mov esi, dword ptr [esi + edi*8 + 0E8h]
mov dword ptr [esi + 01Ch], edx
loc_4f99a1:
lea ecx, [esp + 0Ch]
mov dword ptr [esp + 088h], 0FFFFFFFFh
call near ptr _ZN8CAESoundD2Ev
mov ecx, dword ptr [esp + 080h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
add esp, 080h
ret 014h
db 090h
.text ends
end
