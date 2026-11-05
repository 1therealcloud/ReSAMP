.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AESoundManager:byte
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN15CAEAudioUtility18ResolveProbabilityEf:near
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN16CAEAudioHardware13LoadSoundBankEts:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN19CAEAudioEnvironment22GetDistanceAttenuationEf:near
extern _ZN19CAEAudioEnvironment27GetPositionRelativeToCameraEP7CVectorS1_:near
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESoundD2Ev:near
extern _eh_handler_4dcbe0:near
extern unk_858b3c:byte
extern unk_85f0f8:byte
extern unk_85f0fc:byte
extern unk_8ae58c:byte
public sub_4dcbe0
public loc_4dcc74
public loc_4dce15
public loc_4dce26
public loc_4dcede
.text segment byte public use32 'CODE'
sub_4dcbe0:
push -1
push offset _eh_handler_4dcbe0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0A4h
push ebx
push ebp
push esi
xor ebx, ebx
push edi
mov esi, ecx
mov dword ptr [esp + 034h], 0BF800000h
mov dword ptr [esp + 038h], 0
mov dword ptr [esp + 03Ch], 0
mov dword ptr [esp + 028h], 03F800000h
mov dword ptr [esp + 02Ch], 0
mov dword ptr [esp + 030h], 0
mov dword ptr [esp + 048h], ebx
cmp dword ptr [esp + 0C4h], 081h
mov dword ptr [esp + 0BCh], ebx
jne near ptr loc_4dcede
push 4
push 034h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_4dcc74
push 4
push 034h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
jmp near ptr loc_4dcede
loc_4dcc74:
mov eax, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx ecx, byte ptr [eax + 081h]
movsx eax, byte ptr [esi + 07Ch]
inc eax
mov dword ptr [esp + 010h], ecx
cdq
mov ecx, 3
fild dword ptr [esp + 010h]
idiv ecx
fadd dword ptr [esp + 0CCh]
fstp dword ptr [esp + 014h]
mov ebp, dword ptr [esp + 014h]
push ebx
push 03D75C28Fh
push 4
push ebx
mov ebx, dword ptr [esp + 0D8h]
push 03F800000h
mov eax, ebx
movsx edi, dl
mov byte ptr [esi + 07Ch], dl
mov edx, dword ptr [edi*4 + unk_8ae58c]
push edx
mov edx, dword ptr [eax]
push 040000000h
push ebp
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push esi
mov dword ptr [ecx + 4], edx
push 4
mov dword ptr [ecx + 8], eax
push 4
lea ecx, [esp + 078h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea ecx, [esp + 040h]
push ecx
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov edx, dword ptr [edi*4 + unk_8ae58c]
push 0
push 03D75C28Fh
push 4
push 0
push 03F800000h
push edx
push 040800000h
push ebp
sub esp, 0Ch
mov ecx, esp
mov eax, ebx
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push esi
mov dword ptr [ecx + 4], edx
push 3
mov dword ptr [ecx + 8], eax
push 4
lea ecx, [esp + 078h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea ecx, [esp + 040h]
push ecx
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov edx, dword ptr [edi*4 + unk_8ae58c]
push 0
push 03D75C28Fh
push 4
push 0
push 03F800000h
push edx
push 040F00000h
push ebp
sub esp, 0Ch
mov eax, ebx
mov ecx, esp
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push esi
mov dword ptr [ecx + 4], edx
push 2
mov dword ptr [ecx + 8], eax
push 4
lea ecx, [esp + 078h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea ecx, [esp + 040h]
push ecx
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
lea edx, [esp + 01Ch]
push ebx
push edx
call near ptr _ZN19CAEAudioEnvironment27GetPositionRelativeToCameraEP7CVectorS1_
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 02Ch]
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 028h]
faddp st(1), st(0)
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 024h]
faddp st(1), st(0)
fsqrt
fmul dword ptr ds:[unk_85f0fc]
fstp dword ptr [esp + 018h]
mov eax, dword ptr [esp + 018h]
push eax
call near ptr _ZN19CAEAudioEnvironment22GetDistanceAttenuationEf
fadd dword ptr [esp + 020h]
push 03F000000h
fstp dword ptr [esp + 028h]
call near ptr _ZN15CAEAudioUtility18ResolveProbabilityEf
fld dword ptr [edi*4 + unk_8ae58c]
add esp, 010h
test al, al
je short loc_4dce15
fmul dword ptr ds:[unk_85f0f8]
fstp dword ptr [esp + 014h]
fld dword ptr [edi*4 + unk_8ae58c]
jmp short loc_4dce26
loc_4dce15:
fstp dword ptr [esp + 014h]
fld dword ptr [edi*4 + unk_8ae58c]
fmul dword ptr ds:[unk_85f0f8]
loc_4dce26:
mov ecx, dword ptr [esp + 014h]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 018h]
mov eax, dword ptr [esp + 034h]
fsub dword ptr ds:[unk_858b3c]
push 0
push 0
push 01405h
push 0
fstp dword ptr [esp + 028h]
mov edi, dword ptr [esp + 028h]
push 03F800000h
push ecx
mov ecx, dword ptr [esp + 050h]
push 041400000h
push edi
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 068h]
push esi
mov dword ptr [edx + 4], ecx
push 1
push 4
lea ecx, [esp + 078h]
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea ecx, [esp + 040h]
push ecx
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov edx, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 028h]
push 0
push 0
push 01405h
push 0
push 03F800000h
push edx
mov edx, dword ptr [esp + 044h]
push 041400000h
push edi
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 05Ch]
push esi
mov dword ptr [eax + 4], edx
push 1
mov dword ptr [eax + 8], ecx
push 4
lea ecx, [esp + 078h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea edx, [esp + 040h]
push edx
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_4dcede:
lea ecx, [esp + 040h]
mov dword ptr [esp + 0BCh], 0FFFFFFFFh
call near ptr _ZN8CAESoundD2Ev
mov ecx, dword ptr [esp + 0B4h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0B0h
ret 0Ch
db 090h,090h,090h
.text ends
end
