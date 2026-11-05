.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AESoundManager:byte
extern AudioEngine:byte
extern _ZN12CAudioEngine19IsLoadingTuneActiveEv:near
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN16CAEAudioHardware13LoadSoundBankEts:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity:near
extern unk_858c54:byte
public sub_4e2350
public loc_4e239b
public loc_4e23d1
public loc_4e23f8
public loc_4e2415
public loc_4e243e
public loc_4e2466
public loc_4e248f
public loc_4e24b4
public loc_4e24b7
public loc_4e251d
public loc_4e252b
public loc_4e2549
public loc_4e254c
public loc_4e25b2
public loc_4e25c0
public loc_4e25e8
public loc_4e25eb
public loc_4e264e
public loc_4e2666
public loc_4e2674
public loc_4e2680
.text segment byte public use32 'CODE'
sub_4e2350:
sub esp, 0Ch
push ebx
push ebp
push esi
push edi
push 5
mov esi, ecx
push 08Fh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_4e239b
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine19IsLoadingTuneActiveEv
test al, al
db 0Fh,085h,0F4h,02h,00h,00h ; jne 0x4e2674
push 5
push 08Fh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret 4
loc_4e239b:
mov ebp, dword ptr [esp + 020h]
mov eax, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx ecx, byte ptr [eax + ebp*1]
mov edi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esp + 020h], ecx
lea eax, [ebp - 045h]
cmp eax, 4
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], edi
fstp dword ptr [esp + 018h]
db 0Fh,087h,0F6h,01h,00h,00h ; ja 0x4e25c0
db 0FFh,024h,085h,080h,026h,04Eh,00h ; jmp dword ptr [eax*4 + 0x4e2680]
loc_4e23d1:
push 02Bh
push 028h
mov dword ptr [esp + 01Ch], 03Ah
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [esp + 028h]
add esp, 8
add edi, 01F4h
add eax, 0855h
loc_4e23f8:
mov dword ptr [esp + 020h], eax
mov eax, dword ptr [esi + 094h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je near ptr loc_4e24b4
lea eax, [ecx + 030h]
jmp near ptr loc_4e24b7
loc_4e2415:
push 027h
push 024h
mov dword ptr [esp + 01Ch], 032h
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [esp + 028h]
add esp, 8
add edi, 03A5h
add eax, 0A49h
jmp short loc_4e23f8
loc_4e243e:
push 02Bh
push 028h
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [esp + 028h]
add esp, 8
add edi, 0384h
add eax, 0AF0h
mov dword ptr [esp + 020h], eax
jmp near ptr loc_4e252b
loc_4e2466:
push 02Bh
push 028h
mov dword ptr [esp + 01Ch], 03Ah
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [esp + 028h]
add esp, 8
add edi, 021h
add eax, 016Eh
jmp near ptr loc_4e23f8
loc_4e248f:
push 027h
push 024h
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [esp + 028h]
add esp, 8
add edi, 010Ah
add eax, 0341h
mov dword ptr [esp + 020h], eax
jmp short loc_4e252b
loc_4e24b4:
add eax, 4
loc_4e24b7:
mov edx, dword ptr [esp + 018h]
push 0
push 0
push 084h
push 0
push 03F800000h
push 0
push 040000000h
push edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [esp + 040h]
push esi
push ecx
lea ebx, [esi + 8]
push 5
mov ecx, ebx
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov edx, dword ptr [esi + 094h]
push edx
mov ecx, ebx
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
test edi, edi
mov dword ptr [esp + 014h], edi
fild dword ptr [esp + 014h]
mov dword ptr [esi + 014h], ebp
jge short loc_4e251d
fadd dword ptr ds:[unk_858c54]
loc_4e251d:
push ebx
fstp dword ptr [esi + 018h]
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_4e252b:
cmp word ptr [esp + 010h], 0
jl near ptr loc_4e25c0
mov eax, dword ptr [esi + 094h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4e2549
lea eax, [ecx + 030h]
jmp short loc_4e254c
loc_4e2549:
add eax, 4
loc_4e254c:
mov ecx, dword ptr [esp + 018h]
push 0
push 0
push 084h
push 0
push 03F800000h
push 0
push 040000000h
push ecx
mov ecx, dword ptr [eax]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 03Ch]
push esi
push ecx
lea ebx, [esi + 8]
push 5
mov ecx, ebx
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov edx, dword ptr [esi + 094h]
push edx
mov ecx, ebx
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
test edi, edi
mov dword ptr [esp + 014h], edi
fild dword ptr [esp + 014h]
mov dword ptr [esi + 014h], ebp
jge short loc_4e25b2
fadd dword ptr ds:[unk_858c54]
loc_4e25b2:
push ebx
fstp dword ptr [esi + 018h]
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_4e25c0:
push 029h
push 0
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr loc_4e2666
mov eax, dword ptr [esi + 094h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4e25e8
lea eax, [ecx + 030h]
jmp short loc_4e25eb
loc_4e25e8:
add eax, 4
loc_4e25eb:
mov ecx, dword ptr [esp + 018h]
push 0
push 0
push 084h
push 0
push 03F800000h
push 0
push 040000000h
push ecx
mov ecx, dword ptr [eax]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push esi
mov dword ptr [edx + 4], ecx
push 0
lea edi, [esi + 8]
push 029h
mov ecx, edi
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov ecx, dword ptr [esi + 094h]
push ecx
mov ecx, edi
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
fild dword ptr [esp + 020h]
mov edx, dword ptr [esp + 020h]
test edx, edx
mov dword ptr [esi + 014h], ebp
jge short loc_4e264e
fadd dword ptr ds:[unk_858c54]
loc_4e264e:
push edi
fstp dword ptr [esi + 018h]
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret 4
loc_4e2666:
push 029h
push 0
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
loc_4e2674:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret 4
db 08Bh,0FFh
loc_4e2680:
dd offset loc_4e23d1
db 015h,024h,04Eh,00h,03Eh,024h,04Eh,00h,066h,024h,04Eh,00h,08Fh,024h,04Eh,00h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
