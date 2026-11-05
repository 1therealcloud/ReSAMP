.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESoundManager:byte
extern MI_GRASSHOUSE:byte
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern unk_858c54:byte
public sub_4dab60
public loc_4dab82
public loc_4daba0
public loc_4daba3
public loc_4dac0b
public loc_4dac0e
public loc_4dac8d
public loc_4dacae
public loc_4dacd1
public loc_4dace0
public loc_4dacf1
public loc_4dad10
public loc_4dad21
public loc_4dad43
public loc_4dad4a
public loc_4dad4d
public loc_4dad9a
public loc_4dada0
public loc_4dadac
.text segment byte public use32 'CODE'
sub_4dab60:
push ebx
mov ebx, dword ptr [esp + 8]
test ebx, ebx
push esi
push edi
mov esi, ecx
db 0Fh,084h,029h,02h,00h,00h ; je 0x4dad9a
mov ax, word ptr [ebx + 022h]
cmp ax, 0158h
jne short loc_4dab82
mov al, 02Dh
jmp near ptr loc_4dacf1
loc_4dab82:
movzx ecx, word ptr ds:[MI_GRASSHOUSE]
movsx eax, ax
cmp eax, ecx
jne near ptr loc_4dacae
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_4daba0
add eax, 030h
jmp short loc_4daba3
loc_4daba0:
lea eax, [ebx + 4]
loc_4daba3:
mov edx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx ecx, byte ptr [edx + 07Dh]
push 0
push 0
push 0
push 0
push 03F800000h
push 03F400000h
mov dword ptr [esp + 028h], ecx
mov ecx, dword ptr [eax]
push 03FC00000h
fild dword ptr [esp + 02Ch]
sub esp, 010h
mov edx, esp
lea edi, [esi + 8]
fstp dword ptr [esp + 0Ch]
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push esi
mov dword ptr [edx + 4], ecx
push 038h
push 2
mov ecx, edi
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
push edi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_4dac0b
lea ebx, [eax + 030h]
jmp short loc_4dac0e
loc_4dac0b:
add ebx, 4
loc_4dac0e:
push 012h
push 0Fh
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
mov ecx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx edx, byte ptr [ecx + 080h]
add esp, 8
push 0
push 0
push 0
push 0
push 03F800000h
push 03F0F5C29h
mov dword ptr [esp + 028h], edx
mov edx, dword ptr [ebx]
push 03FC00000h
fild dword ptr [esp + 02Ch]
sub esp, 010h
mov ecx, esp
fstp dword ptr [esp + 0Ch]
mov dword ptr [ecx], edx
mov edx, dword ptr [ebx + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [ebx + 8]
push esi
push eax
mov dword ptr [ecx + 8], edx
push 2
mov ecx, edi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov dword ptr [esi + 024h], 0
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 0258h
test eax, eax
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
jge short loc_4dac8d
fadd dword ptr ds:[unk_858c54]
loc_4dac8d:
fstp dword ptr [esi + 018h]
mov ecx, offset AESoundManager
push edi
mov dword ptr [esi + 014h], 080h
mov word ptr [esi + 05Eh], 4
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
pop edi
pop esi
pop ebx
ret 4
loc_4dacae:
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx + 014h]
mov eax, dword ptr [edx + 02Ch]
test eax, eax
db 0Fh,084h,0D7h,00h,00h,00h ; je 0x4dad9a
cmp word ptr [eax], 0
jle short loc_4dacd1
mov eax, dword ptr [eax + 8]
mov al, byte ptr [eax + 010h]
jmp short loc_4dacf1
loc_4dacd1:
cmp word ptr [eax + 2], 0
jle short loc_4dace0
mov ecx, dword ptr [eax + 0Ch]
mov al, byte ptr [ecx + 018h]
jmp short loc_4dacf1
loc_4dace0:
cmp word ptr [eax + 4], 0
db 0Fh,08Eh,0AFh,00h,00h,00h ; jle 0x4dad9a
mov edx, dword ptr [eax + 018h]
mov al, byte ptr [edx + 6]
loc_4dacf1:
movzx eax, al
add eax, -02Ah
cmp eax, 084h
db 0Fh,087h,098h,00h,00h,00h ; ja 0x4dad9a
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x4dadac]
dd offset loc_4dadac
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4dada0]
dd offset loc_4dada0
loc_4dad10:
push 02Ch
push 029h
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
add esp, 8
test ax, ax
jl short loc_4dad9a
loc_4dad21:
mov ecx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx edx, byte ptr [ecx + 074h]
mov ecx, dword ptr [ebx + 014h]
test ecx, ecx
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
je short loc_4dad4a
add ecx, 030h
jmp short loc_4dad4d
loc_4dad43:
mov eax, 0Bh
jmp short loc_4dad21
loc_4dad4a:
lea ecx, [ebx + 4]
loc_4dad4d:
mov edx, dword ptr [esp + 010h]
mov ebx, dword ptr [ecx]
push 0
push 03D70D845h
push 0
push 0
push 03F800000h
push 03F800000h
push 040000000h
push edx
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ebx
mov ebx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
push esi
mov dword ptr [edx + 4], ebx
push eax
lea edi, [esi + 8]
mov dword ptr [edx + 8], ecx
push 2
mov ecx, edi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov ecx, offset AESoundManager
push edi
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_4dad9a:
pop edi
pop esi
pop ebx
ret 4
loc_4dada0:
dd offset loc_4dad10
dd offset loc_4dad43
dd offset loc_4dad9a
loc_4dadac:
db 00h,02h,02h,01h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h
db 02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,00h,02h,02h,02h
db 02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h
db 02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h
db 02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h
db 02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h
db 02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h
db 02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h
db 02h,02h,00h,00h,00h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
