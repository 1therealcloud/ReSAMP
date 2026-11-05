.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AESoundManager:byte
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN16CAEAudioHardware13LoadSoundBankEts:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESound24SetIndividualEnvironmentEtt:near
extern _ZN8CAESoundD2Ev:near
extern _eh_handler_4dc6d0:near
extern fZero:byte
public _ZN18CAEDoorAudioEntity13PlayDoorSoundEsiR7CVectorff
public loc_4dc725
public loc_4dc764
public loc_4dc793
public loc_4dc79d
public loc_4dc7c3
public loc_4dc826
.text segment byte public use32 'CODE'
_ZN18CAEDoorAudioEntity13PlayDoorSoundEsiR7CVectorff:
push -1
push offset _eh_handler_4dc6d0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 084h
push ebx
push ebp
push esi
xor eax, eax
push edi
mov ebp, ecx
xor bl, bl
mov dword ptr [esp + 028h], eax
push 01Fh
push 033h
mov ecx, offset AEAudioHardware
mov dword ptr [esp + 0A4h], eax
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_4dc725
push 01Fh
push 033h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
jmp near ptr loc_4dc826
loc_4dc725:
mov eax, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
mov edi, dword ptr [esp + 0A8h]
movsx ecx, byte ptr [eax + edi*1]
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr [esp + 0ACh]
mov edx, dword ptr [ecx]
fild dword ptr [esp + 010h]
mov eax, 0C47A0000h
cmp edx, eax
fadd dword ptr [esp + 0B0h]
fstp dword ptr [esp + 010h]
jne short loc_4dc764
cmp dword ptr [ecx + 4], eax
jne short loc_4dc764
cmp dword ptr [ecx + 8], eax
je short loc_4dc79d
loc_4dc764:
fld dword ptr [ecx]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_4dc793
fld dword ptr [ecx + 4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_4dc793
fld dword ptr [ecx + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_4dc79d
loc_4dc793:
mov eax, dword ptr [ecx]
mov edx, dword ptr [ecx + 4]
mov esi, dword ptr [ecx + 8]
jmp short loc_4dc7c3
loc_4dc79d:
mov dword ptr [esp + 014h], 0
mov eax, dword ptr [esp + 014h]
mov dword ptr [esp + 018h], 03F800000h
mov edx, dword ptr [esp + 018h]
mov dword ptr [esp + 01Ch], 0
mov esi, dword ptr [esp + 01Ch]
mov bl, 1
loc_4dc7c3:
mov ecx, dword ptr [esp + 0B4h]
push 0
push 0
push 4
push 0
push 03F800000h
push ecx
mov ecx, dword ptr [esp + 028h]
push 040000000h
push ecx
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], eax
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 0D0h]
push ebp
push edx
mov dword ptr [ecx + 8], esi
push 01Fh
lea ecx, [esp + 058h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
movzx ax, bl
lea ecx, [esp + 020h]
push eax
push 1
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
lea ecx, [esp + 020h]
push ecx
mov ecx, offset AESoundManager
mov dword ptr [esp + 030h], edi
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_4dc826:
lea ecx, [esp + 020h]
mov dword ptr [esp + 09Ch], 0FFFFFFFFh
call near ptr _ZN8CAESoundD2Ev
mov ecx, dword ptr [esp + 094h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 090h
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
