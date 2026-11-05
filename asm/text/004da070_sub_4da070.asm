.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESoundManager:byte
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern unk_858c54:byte
public sub_4da070
public loc_4da096
public loc_4da09d
public loc_4da0a4
public loc_4da0b3
public loc_4da0ba
public loc_4da0c5
public loc_4da0d6
public loc_4da0d9
public loc_4da156
public loc_4da162
public loc_4da16d
public loc_4da178
.text segment byte public use32 'CODE'
sub_4da070:
push ecx
push ebx
mov ebx, dword ptr [esp + 0Ch]
push ebp
push esi
lea eax, [ebx - 07Bh]
cmp eax, 5
push edi
mov esi, ecx
mov dword ptr [esp + 010h], 03F800000h
db 0Fh,087h,0DEh,00h,00h,00h ; ja 0x4da16d
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4da178]
dd offset loc_4da178
loc_4da096:
mov eax, 033h
jmp short loc_4da0d9
loc_4da09d:
mov eax, 044h
jmp short loc_4da0d9
loc_4da0a4:
mov eax, 038h
mov dword ptr [esp + 010h], 03F400000h
jmp short loc_4da0d9
loc_4da0b3:
mov eax, 038h
jmp short loc_4da0d9
loc_4da0ba:
push 012h
push 0Fh
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
jmp short loc_4da0d6
loc_4da0c5:
push 012h
push 0Fh
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
mov dword ptr [esp + 018h], 03F0F5C29h
loc_4da0d6:
add esp, 8
loc_4da0d9:
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
push 0
push 0
push 0
push 0
push 03F800000h
push ecx
movsx ecx, byte ptr [edx + ebx*1]
mov edx, dword ptr [esp + 034h]
mov ebp, dword ptr [edx]
mov dword ptr [esp + 030h], ecx
push 03FC00000h
sub esp, 010h
fild dword ptr [esp + 044h]
mov ecx, esp
lea edi, [esi + 8]
fstp dword ptr [esp + 0Ch]
mov dword ptr [ecx], ebp
mov ebp, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
push esi
mov dword ptr [ecx + 4], ebp
push eax
mov dword ptr [ecx + 8], edx
push 2
mov ecx, edi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov eax, dword ptr [esp + 020h]
test eax, eax
jbe short loc_4da162
mov dword ptr [esi + 024h], 0
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, eax
test ecx, ecx
mov dword ptr [esp + 018h], ecx
fild dword ptr [esp + 018h]
jge short loc_4da156
fadd dword ptr ds:[unk_858c54]
loc_4da156:
fstp dword ptr [esi + 018h]
mov dword ptr [esi + 014h], ebx
mov word ptr [esi + 05Eh], 4
loc_4da162:
push edi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_4da16d:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret 0Ch
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4da178:
dd offset loc_4da096
dd offset loc_4da09d
dd offset loc_4da0a4
dd offset loc_4da0b3
dd offset loc_4da0ba
dd offset loc_4da0c5
.text ends
end
