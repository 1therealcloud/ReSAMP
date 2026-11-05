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
extern _ZN8CAESoundD2Ev:near
extern _eh_handler_4dd0d0:near
extern unk_858b3c:byte
extern unk_858cc8:byte
extern unk_85f100:byte
extern unk_8ae598:byte
extern unk_b612ec:byte
public _ZN18CAEFireAudioEntity14PlayFireSoundsEiR7CVector
public loc_4dd223
public loc_4dd234
.text segment byte public use32 'CODE'
_ZN18CAEFireAudioEntity14PlayFireSoundsEiR7CVector:
push -1
push offset _eh_handler_4dd0d0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 078h
push ebx
push esi
push edi
mov esi, ecx
mov dword ptr [esp + 018h], 0
movsx eax, byte ptr ds:[unk_b612ec]
inc eax
cdq
mov ecx, 5
idiv ecx
mov ecx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
mov eax, dword ptr [esp + 094h]
mov edi, dword ptr [esp + 098h]
push 0
push 0
push 4
push 0
push 03F800000h
mov dword ptr [esp + 0A0h], 0
mov byte ptr ds:[unk_b612ec], dl
movsx eax, byte ptr [ecx + eax*1]
mov dword ptr [esp + 020h], eax
movsx ebx, dl
fild dword ptr [esp + 020h]
mov ecx, dword ptr [ebx*4 + unk_8ae598]
push ecx
push 040000000h
fstp dword ptr [esp + 028h]
mov edx, dword ptr [esp + 028h]
push edx
sub esp, 0Ch
mov ecx, esp
mov eax, edi
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push esi
mov dword ptr [ecx + 4], edx
push 0
mov dword ptr [ecx + 8], eax
push 4
lea ecx, [esp + 048h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea ecx, [esp + 010h]
push ecx
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
push 013h
push 08Ah
mov ecx, offset AEAudioHardware
mov dword ptr [esi + 07Ch], eax
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je short loc_4dd223
fld dword ptr [ebx*4 + unk_8ae598]
mov eax, dword ptr [edi]
fmul dword ptr ds:[unk_858cc8]
push 0
push 0
push 4
push 0
push 03F800000h
push ecx
mov ecx, dword ptr [edi + 4]
fstp dword ptr [esp]
fld dword ptr [esp + 024h]
push 040000000h
fsub dword ptr ds:[unk_85f100]
sub esp, 010h
mov edx, esp
fstp dword ptr [esp + 0Ch]
mov dword ptr [edx], eax
mov eax, dword ptr [edi + 8]
push esi
mov dword ptr [edx + 4], ecx
push 01Ah
push 013h
lea ecx, [esp + 048h]
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
fld dword ptr [esp + 0Ch]
fadd dword ptr ds:[unk_858b3c]
lea ecx, [esp + 010h]
push ecx
mov ecx, offset AESoundManager
fstp dword ptr [esp + 024h]
mov dword ptr [esp + 020h], 1
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
jmp short loc_4dd234
loc_4dd223:
push 013h
push 08Ah
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
loc_4dd234:
lea ecx, [esp + 010h]
mov dword ptr [esp + 08Ch], 0FFFFFFFFh
call near ptr _ZN8CAESoundD2Ev
mov ecx, dword ptr [esp + 084h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
add esp, 084h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
