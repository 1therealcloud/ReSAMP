.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESoundManager:byte
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern unk_8ae5f0:byte
extern unk_8ae600:byte
extern unk_8ae610:byte
extern unk_8ae618:byte
public sub_4e28a0
public loc_4e292b
public loc_4e292e
public loc_4e299e
public loc_4e29a1
public loc_4e2a0e
public loc_4e2a11
public loc_4e2a6c
.text segment byte public use32 'CODE'
sub_4e28a0:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 094h]
test ecx, ecx
push edi
je near ptr loc_4e2a6c
mov al, byte ptr [esi + 098h]
test al, al
jne near ptr loc_4e2a6c
mov eax, dword ptr [esi + 0A0h]
test eax, eax
jne near ptr loc_4e2a6c
mov eax, dword ptr [esi + 09Ch]
test eax, eax
jne near ptr loc_4e2a6c
mov eax, dword ptr [esi + 0A4h]
test eax, eax
jne near ptr loc_4e2a6c
mov eax, dword ptr ds:[unk_8ae5f0]
mov edx, dword ptr ds:[unk_8ae600]
mov dword ptr [esi + 088h], eax
mov eax, dword ptr ds:[unk_8ae610]
mov dword ptr [esi + 084h], edx
mov edx, dword ptr ds:[unk_8ae618]
mov byte ptr [esi + 098h], 1
mov dword ptr [esi + 08Ch], eax
mov dword ptr [esi + 090h], edx
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_4e292b
add eax, 030h
jmp short loc_4e292e
loc_4e292b:
lea eax, [ecx + 4]
loc_4e292e:
mov edx, dword ptr [eax]
push 0
push 0
push 0
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push 0C2C80000h
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push esi
mov dword ptr [ecx + 4], edx
push 01Ah
lea edi, [esi + 8]
mov dword ptr [ecx + 8], eax
push 013h
mov ecx, edi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
push edi
mov ecx, offset AESoundManager
mov dword ptr [esi + 024h], 03F800000h
mov word ptr [esi + 05Eh], 4
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov dword ptr [esi + 09Ch], eax
mov eax, dword ptr [esi + 094h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4e299e
lea eax, [ecx + 030h]
jmp short loc_4e29a1
loc_4e299e:
add eax, 4
loc_4e29a1:
mov edx, dword ptr [eax]
push 0
push 0
push 0
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push 0C2C80000h
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push esi
mov dword ptr [ecx + 4], edx
push 0Ah
mov dword ptr [ecx + 8], eax
push 5
mov ecx, edi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
push edi
mov ecx, offset AESoundManager
mov dword ptr [esi + 024h], 03F800000h
mov word ptr [esi + 05Eh], 4
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov dword ptr [esi + 0A0h], eax
mov eax, dword ptr [esi + 094h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4e2a0e
lea eax, [ecx + 030h]
jmp short loc_4e2a11
loc_4e2a0e:
add eax, 4
loc_4e2a11:
mov edx, dword ptr [eax]
push 0
push 0
push 0
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push 0C2C80000h
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push esi
mov dword ptr [ecx + 4], edx
push 0
mov dword ptr [ecx + 8], eax
push 0
mov ecx, edi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
push edi
mov ecx, offset AESoundManager
mov dword ptr [esi + 024h], 03F800000h
mov word ptr [esi + 05Eh], 4
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov dword ptr [esi + 0A4h], eax
loc_4e2a6c:
pop edi
pop esi
ret
db 090h
.text ends
end
