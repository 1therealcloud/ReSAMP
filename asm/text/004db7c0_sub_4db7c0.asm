.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESoundManager:byte
extern _CSurfaceData__isAudConcrete:near
extern _CSurfaceData__isAudGravel:near
extern _CSurfaceData__isAudMetal:near
extern _CSurfaceData__isAudTile:near
extern _CSurfaceData__isAudWater:near
extern _CSurfaceData__isAudWood:near
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN15CAEAudioUtility18ResolveProbabilityEf:near
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESoundD2Ev:near
extern _eh_handler_4db7c0:near
extern g_surfaceInfos:byte
extern unk_858b44:byte
extern unk_85991c:byte
extern unk_85f0ac:byte
public sub_4db7c0
public loc_4db820
public loc_4db83c
public loc_4db850
public loc_4db882
public loc_4db891
public loc_4db8ad
public loc_4db8e0
public loc_4db900
public loc_4db919
public loc_4db946
public loc_4db960
public loc_4db977
public loc_4db9da
.text segment byte public use32 'CODE'
sub_4db7c0:
push -1
push offset _eh_handler_4db7c0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 07Ch
push esi
push edi
mov edi, ecx
mov dword ptr [esp + 0Ch], 03FC00000h
mov dword ptr [esp + 018h], 0
mov al, byte ptr [esp + 094h]
cmp al, 0C3h
mov dword ptr [esp + 08Ch], 0
jae near ptr loc_4db9da
cmp al, 03Eh
mov ecx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx edx, byte ptr [ecx + 075h]
mov dword ptr [esp + 8], edx
fild dword ptr [esp + 8]
fstp dword ptr [esp + 8]
jne short loc_4db83c
loc_4db820:
push 9
push 7
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
mov esi, eax
add esp, 8
cmp si, word ptr [edi + 0202h]
je short loc_4db820
jmp near ptr loc_4db977
loc_4db83c:
movzx esi, al
push esi
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isAudWater
test al, al
je short loc_4db882
mov edi, edi
loc_4db850:
push 012h
push 010h
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
mov esi, eax
add esp, 8
cmp si, word ptr [edi + 0202h]
je short loc_4db850
fld dword ptr [esp + 8]
mov dword ptr [esp + 0Ch], 040000000h
fadd dword ptr ds:[unk_858b44]
fstp dword ptr [esp + 8]
jmp near ptr loc_4db977
loc_4db882:
push esi
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isAudWood
test al, al
je short loc_4db8ad
loc_4db891:
push 015h
push 013h
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
mov esi, eax
add esp, 8
cmp si, word ptr [edi + 0202h]
je short loc_4db891
jmp near ptr loc_4db977
loc_4db8ad:
push esi
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isAudMetal
test al, al
je short loc_4db919
fld dword ptr ds:[unk_85991c]
push ecx
fsub dword ptr [esp + 0A0h]
fmul dword ptr ds:[unk_85f0ac]
fstp dword ptr [esp]
call near ptr _ZN15CAEAudioUtility18ResolveProbabilityEf
add esp, 4
test al, al
je short loc_4db900
nop
loc_4db8e0:
push 0Ch
push 0Ah
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
mov esi, eax
add esp, 8
cmp si, word ptr [edi + 0202h]
je short loc_4db8e0
jmp near ptr loc_4db977
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4db900:
push 6
push 4
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
mov esi, eax
add esp, 8
cmp si, word ptr [edi + 0202h]
je short loc_4db900
jmp short loc_4db977
loc_4db919:
push esi
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isAudConcrete
test al, al
jne short loc_4db960
push esi
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isAudGravel
test al, al
jne short loc_4db960
push esi
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isAudTile
test al, al
jne short loc_4db960
loc_4db946:
push 3
push 1
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
mov esi, eax
add esp, 8
cmp si, word ptr [edi + 0202h]
je short loc_4db946
jmp short loc_4db977
nop
loc_4db960:
push 0Fh
push 0Dh
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
mov esi, eax
add esp, 8
cmp si, word ptr [edi + 0202h]
je short loc_4db960
loc_4db977:
test si, si
jl short loc_4db9da
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 098h]
push 0
push 03CA3D70Ah
push 0
push 0
push 03F800000h
push 03F800000h
push eax
push ecx
mov ecx, dword ptr [edx]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
push edi
mov dword ptr [eax + 4], ecx
push esi
push 3
lea ecx, [esp + 048h]
mov dword ptr [eax + 8], edx
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea eax, [esp + 010h]
push eax
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov word ptr [edi + 0202h], si
loc_4db9da:
lea ecx, [esp + 010h]
mov dword ptr [esp + 08Ch], 0FFFFFFFFh
call near ptr _ZN8CAESoundD2Ev
mov ecx, dword ptr [esp + 084h]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 088h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
