.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESoundManager:byte
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESoundD2Ev:near
extern _eh_handler_4dd270:near
extern g_blendDist_:byte
public _ZN18CAEFireAudioEntity15PlayWaterSoundsEiR7CVector
.text segment byte public use32 'CODE'
_ZN18CAEFireAudioEntity15PlayWaterSoundsEiR7CVector:
push -1
push offset _eh_handler_4dd270
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 078h
push esi
push edi
mov esi, ecx
mov dword ptr [esp + 014h], 0
mov ecx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
mov eax, dword ptr [esp + 090h]
movsx edx, byte ptr [ecx + eax*1]
mov edi, dword ptr [esp + 094h]
push 0
push 0
push 4
push 0
mov dword ptr [esp + 018h], edx
push 03F19999Ah
push 03F400000h
fild dword ptr [esp + 020h]
push 040000000h
mov ecx, edi
mov dword ptr [esp + 0A4h], 0
fstp dword ptr [esp + 024h]
mov eax, dword ptr [esp + 024h]
push eax
mov eax, dword ptr [ecx]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
push esi
mov dword ptr [edx + 4], eax
push 3
mov dword ptr [edx + 8], ecx
push 2
lea ecx, [esp + 044h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea edx, [esp + 0Ch]
push edx
mov ecx, offset AESoundManager
mov dword ptr [esp + 01Ch], 3
mov dword ptr [esp + 030h], 03D75C290h
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
fld dword ptr [esp + 8]
push 0
fadd dword ptr ds:[g_blendDist_]
push 0
push 4
push 0
push 03F19999Ah
push 03FE3D70Ah
push 040000000h
mov dword ptr [esi + 07Ch], eax
mov ecx, dword ptr [edi]
mov edx, dword ptr [edi + 4]
sub esp, 010h
fstp dword ptr [esp + 0Ch]
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [edi + 8]
push esi
mov dword ptr [eax + 4], edx
push 0
mov dword ptr [eax + 8], ecx
push 0
lea ecx, [esp + 044h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea edx, [esp + 0Ch]
push edx
mov ecx, offset AESoundManager
mov dword ptr [esp + 030h], 03D75C290h
mov dword ptr [esp + 01Ch], 4
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
lea ecx, [esp + 0Ch]
mov dword ptr [esi + 080h], eax
mov dword ptr [esp + 088h], 0FFFFFFFFh
call near ptr _ZN8CAESoundD2Ev
mov ecx, dword ptr [esp + 080h]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 084h
ret 8
.text ends
end
