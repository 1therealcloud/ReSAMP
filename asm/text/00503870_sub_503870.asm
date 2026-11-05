.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESoundManager:byte
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity:near
public sub_503870
public loc_503893
public loc_503896
public loc_503906
.text segment byte public use32 'CODE'
sub_503870:
push ebx
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + 09Ch]
test eax, eax
jne near ptr loc_503906
mov ebx, dword ptr [esp + 010h]
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_503893
add eax, 030h
jmp short loc_503896
loc_503893:
lea eax, [ebx + 4]
loc_503896:
mov ecx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx edx, byte ptr [ecx + 09Eh]
push 0
push 0
push 084h
push 0
push 03F800000h
push 03F800000h
push 03F28F5C3h
mov dword ptr [esp + 02Ch], edx
mov edx, dword ptr [eax]
sub esp, 010h
fild dword ptr [esp + 03Ch]
mov ecx, esp
lea esi, [edi + 8]
fstp dword ptr [esp + 0Ch]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push edi
mov dword ptr [ecx + 4], edx
push 0Ah
mov dword ptr [ecx + 8], eax
push 5
mov ecx, esi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
push ebx
mov ecx, esi
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
push esi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov dword ptr [edi + 09Ch], eax
loc_503906:
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h
.text ends
end
