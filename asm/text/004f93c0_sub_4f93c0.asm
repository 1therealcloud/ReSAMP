.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESoundManager:byte
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESoundD2Ev:near
extern _eh_handler_4f93c0:near
public sub_4f93c0
public loc_4f9426
public loc_4f9435
public loc_4f9438
public loc_4f9488
public loc_4f9497
public loc_4f949a
public loc_4f94f2
public loc_4f9501
public loc_4f9504
public loc_4f9554
public loc_4f9563
public loc_4f9566
public loc_4f95b3
public def_4F941F
public loc_4f9637
public loc_4f9652
public jpt_4F941F
.text segment byte public use32 'CODE'
sub_4f93c0:
push -1
push offset _eh_handler_4f93c0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 080h
push esi
xor edx, edx
push edi
mov esi, ecx
mov dword ptr [esp + 01Ch], edx
movsx edi, word ptr [esp + 098h]
mov eax, dword ptr [esi + edi*8 + 0E8h]
cmp eax, edx
mov dword ptr [esp + 090h], edx
mov dword ptr [esp + 8], edx
mov dword ptr [esp + 0Ch], 03F800000h
mov dword ptr [esp + 010h], edx
db 0Fh,085h,024h,02h,00h,00h ; jne 0x4f9637
lea eax, [edi - 1]
cmp eax, 6
db 0Fh,087h,0E3h,01h,00h,00h ; ja 0x4f9602
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4f9680]
dd offset jpt_4F941F
loc_4f9426:
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
cmp ecx, edx
je short loc_4f9435
lea eax, [ecx + 030h]
jmp short loc_4f9438
loc_4f9435:
add eax, 4
loc_4f9438:
push edx
push edx
push edx
push edx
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
mov edx, dword ptr [esp + 0C8h]
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [esp + 0CCh]
push esi
push ecx
push edx
lea ecx, [esp + 04Ch]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov dword ptr [esp + 02Ch], 040800000h
jmp near ptr def_4F941F
loc_4f9488:
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
cmp ecx, edx
je short loc_4f9497
lea eax, [ecx + 030h]
jmp short loc_4f949a
loc_4f9497:
add eax, 4
loc_4f949a:
push edx
push edx
push edx
push edx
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
mov edx, dword ptr [esp + 0C8h]
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [esp + 0CCh]
push esi
push ecx
push edx
lea ecx, [esp + 04Ch]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov dword ptr [esp + 02Ch], 03F800000h
mov dword ptr [esp + 064h], 03ECCCCCDh
jmp near ptr def_4F941F
loc_4f94f2:
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
cmp ecx, edx
je short loc_4f9501
lea eax, [ecx + 030h]
jmp short loc_4f9504
loc_4f9501:
add eax, 4
loc_4f9504:
push edx
push edx
push edx
push edx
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
mov edx, dword ptr [esp + 0C8h]
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [esp + 0CCh]
push esi
push ecx
push edx
lea ecx, [esp + 04Ch]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov dword ptr [esp + 02Ch], 040C00000h
jmp near ptr def_4F941F
loc_4f9554:
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
cmp ecx, edx
je short loc_4f9563
lea eax, [ecx + 030h]
jmp short loc_4f9566
loc_4f9563:
add eax, 4
loc_4f9566:
push edx
push edx
push edx
push edx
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
mov edx, dword ptr [esp + 0C8h]
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [esp + 0CCh]
push esi
push ecx
push edx
lea ecx, [esp + 04Ch]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov dword ptr [esp + 02Ch], 040900000h
jmp short def_4F941F
loc_4f95b3:
mov ecx, dword ptr [esp + 8]
push edx
push edx
push edx
push edx
push 03F800000h
push 03F800000h
push 03F800000h
push edx
mov edx, dword ptr [esp + 02Ch]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 03Ch]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 0CCh]
push esi
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 0CCh]
push edx
push eax
lea ecx, [esp + 04Ch]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov dword ptr [esp + 02Ch], 042480000h
def_4F941F:
mov ecx, dword ptr [esp + 0A4h]
mov edx, dword ptr [esp + 0A8h]
lea eax, [esp + 014h]
mov dword ptr [esp + 028h], ecx
push eax
mov ecx, offset AESoundManager
mov dword ptr [esp + 034h], edx
mov word ptr [esp + 06Eh], 4
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov dword ptr [esi + edi*8 + 0E8h], eax
jmp short loc_4f9652
loc_4f9637:
mov ecx, dword ptr [esp + 0A4h]
mov edx, dword ptr [esp + 0A8h]
mov dword ptr [eax + 014h], ecx
mov esi, dword ptr [esi + edi*8 + 0E8h]
mov dword ptr [esi + 01Ch], edx
loc_4f9652:
lea ecx, [esp + 014h]
mov dword ptr [esp + 090h], 0FFFFFFFFh
call near ptr _ZN8CAESoundD2Ev
mov ecx, dword ptr [esp + 088h]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 08Ch
ret 014h
nop
jpt_4F941F:
dd offset loc_4f94f2
dd offset loc_4f9426
dd offset loc_4f9488
dd offset loc_4f9426
dd offset loc_4f9554
dd offset def_4F941F
dd offset loc_4f95b3
nop
nop
nop
nop
.text ends
end
