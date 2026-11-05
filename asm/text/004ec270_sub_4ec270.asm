.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESoundManager:byte
extern CAudioManager__isWavLoaded:near
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESound24SetIndividualEnvironmentEtt:near
extern _ZN8CAESoundD2Ev:near
extern _eh_handler_4ec270:near
extern sub_4dc670:near
extern unk_85f3c4:byte
public sub_4ec270
public loc_4ec302
public loc_4ec33b
public loc_4ec352
public loc_4ec35f
public loc_4ec3c3
public loc_4ec3ec
public loc_4ec499
.text segment byte public use32 'CODE'
sub_4ec270:
push -1
push offset _eh_handler_4ec270
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 08Ch
push ebx
push ebp
push esi
xor esi, esi
push edi
mov edi, ecx
mov byte ptr [esp + 012h], 0
mov byte ptr [esp + 013h], 0
mov dword ptr [esp + 030h], esi
mov ebx, dword ptr [esp + 0ACh]
cmp bl, 4
mov dword ptr [esp + 0A4h], esi
jae near ptr loc_4ec499
movzx eax, bl
mov dword ptr [esp + 024h], eax
shl eax, 5
lea ebp, [eax + edi*1]
cmp dword ptr [ebp + 0A8h], esi
jl near ptr loc_4ec499
cmp dword ptr [ebp + 0ACh], esi
jl near ptr loc_4ec499
push ebx
call near ptr CAudioManager__isWavLoaded
cmp al, 1
jne near ptr loc_4ec499
mov eax, dword ptr [ebp + 0A4h]
cmp eax, 0FFFFh
jne short loc_4ec302
mov dword ptr [esp + 014h], 0C2C80000h
jmp short loc_4ec33b
loc_4ec302:
cmp bl, 2
mov ecx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx edx, byte ptr [eax + ecx*1]
mov dword ptr [esp + 014h], edx
fild dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
jae short loc_4ec33b
fld dword ptr [esp + 014h]
mov byte ptr [esp + 013h], 1
fcomp dword ptr ds:[unk_85f3c4]
fnstsw ax
test ah, 044h
jp short loc_4ec33b
mov dword ptr [esp + 014h], 040C00000h
loc_4ec33b:
mov eax, dword ptr [ebp + 09Ch]
cmp eax, esi
je short loc_4ec35f
mov ecx, dword ptr [eax + 014h]
cmp ecx, esi
lea edx, [ecx + 030h]
jne short loc_4ec352
lea edx, [eax + 4]
loc_4ec352:
mov eax, dword ptr [edx]
mov ecx, dword ptr [edx + 4]
mov esi, dword ptr [edx + 8]
jmp near ptr loc_4ec3ec
loc_4ec35f:
lea eax, [esp + 018h]
push eax
lea esi, [ebp + 090h]
push esi
mov dword ptr [esp + 020h], 0C47A0000h
mov dword ptr [esp + 024h], 0C47A0000h
mov dword ptr [esp + 028h], 0C47A0000h
call near ptr sub_4dc670
add esp, 8
test al, al
jne short loc_4ec3c3
lea ecx, [esp + 018h]
push ecx
push esi
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 028h], 0
call near ptr sub_4dc670
add esp, 8
test al, al
jne short loc_4ec3c3
mov eax, dword ptr [esi]
mov ecx, dword ptr [esi + 4]
mov esi, dword ptr [esi + 8]
jmp short loc_4ec3ec
loc_4ec3c3:
mov dword ptr [esp + 018h], 0
mov eax, dword ptr [esp + 018h]
mov dword ptr [esp + 01Ch], 03F800000h
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [esp + 020h], 0
mov esi, dword ptr [esp + 020h]
mov byte ptr [esp + 012h], 1
loc_4ec3ec:
mov edx, dword ptr [esp + 014h]
push 0
push 0
push 0
push 0
push 03F800000h
push 03F800000h
push 040000000h
push edx
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov dword ptr [edx + 4], ecx
xor eax, eax
mov ax, word ptr [ebp + 0ACh]
movzx cx, bl
push edi
mov dword ptr [edx + 8], esi
push eax
add ecx, 01Ah
push ecx
lea ecx, [esp + 060h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
movzx dx, byte ptr [esp + 012h]
lea ecx, [esp + 028h]
mov word ptr [esp + 07Eh], 0Eh
push edx
push 1
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
movzx si, byte ptr [esp + 013h]
lea ecx, [esp + 028h]
push esi
push 0100h
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
push esi
push 0200h
lea ecx, [esp + 030h]
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
push esi
push 0800h
lea ecx, [esp + 030h]
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
lea eax, [esp + 028h]
push eax
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov ecx, dword ptr [esp + 024h]
add ecx, 5
shl ecx, 5
mov dword ptr [ecx + edi*1], eax
loc_4ec499:
lea ecx, [esp + 028h]
mov dword ptr [esp + 0A4h], 0FFFFFFFFh
call near ptr _ZN8CAESoundD2Ev
mov ecx, dword ptr [esp + 09Ch]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 098h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
