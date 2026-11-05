.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AESoundManager:byte
extern _ZN10CCullZones12PlayerNoRainEv:near
extern _ZN10CCullZones9CamNoRainEv:near
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN16CAEAudioHardware13LoadSoundBankEts:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN5CGame8currAreaE:byte
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESoundD2Ev:near
extern _eh_handler_506800:near
extern fZero:byte
extern g_blendDist_:byte
extern unk_858c54:byte
extern unk_858ee8:byte
extern unk_862e38:byte
extern unk_862e40:byte
extern unk_862e44:byte
extern unk_8cc300:byte
extern unk_c812c4:byte
public _ZN21CAEWeatherAudioEntity13AddAudioEventEi
public loc_5068ba
public loc_5068cf
public loc_5069fb
public loc_506a03
public loc_506a80
public loc_506a88
public loc_506aed
.text segment byte public use32 'CODE'
_ZN21CAEWeatherAudioEntity13AddAudioEventEi:
push -1
push offset _eh_handler_506800
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 094h
push ebx
push ebp
push esi
xor ebx, ebx
push edi
mov esi, ecx
mov dword ptr [esp + 024h], 0BF67EF9Eh
mov dword ptr [esp + 028h], 03ED89375h
mov dword ptr [esp + 02Ch], 0
mov dword ptr [esp + 018h], 03F67EF9Eh
mov dword ptr [esp + 01Ch], 03ED89375h
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 038h], ebx
cmp dword ptr [esp + 0B4h], 08Dh
mov dword ptr [esp + 0ACh], ebx
jne near ptr loc_506aed
cmp dword ptr ds:[_ZN5CGame8currAreaE], ebx
jne near ptr loc_506aed
call near ptr _ZN10CCullZones12PlayerNoRainEv
test al, al
jne near ptr loc_506aed
call near ptr _ZN10CCullZones9CamNoRainEv
test al, al
jne near ptr loc_506aed
push 4
push 034h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_5068ba
push 4
push 034h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
jmp near ptr loc_506aed
loc_5068ba:
mov eax, dword ptr ds:[unk_c812c4]
fild dword ptr ds:[unk_c812c4]
test eax, eax
jge short loc_5068cf
fadd dword ptr ds:[unk_858c54]
loc_5068cf:
fmul dword ptr ds:[unk_862e40]
mov ecx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx edx, byte ptr [ecx + 08Dh]
movsx eax, byte ptr [esi + 07Ch]
mov dword ptr [esp + 010h], edx
fadd qword ptr ds:[unk_862e38]
inc eax
fldlg2
cdq
fxch st(1)
mov ecx, 3
idiv ecx
fyl2x
push ebx
mov ebp, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 030h]
push ebx
push 7
push ebx
mov ebx, dword ptr [esp + 034h]
push 03F800000h
push ecx
lea ecx, [esp + 048h]
movsx edi, dl
mov byte ptr [esi + 07Ch], dl
fild dword ptr [esp + 028h]
fxch st(1)
fmul dword ptr ds:[g_blendDist_]
faddp st(1), st(0)
fstp dword ptr [esp + 02Ch]
fld dword ptr [edi*4 + unk_8cc300]
fmul dword ptr ds:[unk_862e44]
fstp dword ptr [esp]
push 03F800000h
push 0C2C80000h
sub esp, 0Ch
mov edx, esp
push esi
mov dword ptr [edx], ebx
push 4
mov dword ptr [edx + 4], ebp
push 4
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea ecx, [esp + 030h]
push ecx
mov ecx, offset AESoundManager
mov dword ptr [esp + 040h], 1
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
fld dword ptr [edi*4 + unk_8cc300]
fmul dword ptr ds:[unk_858ee8]
mov eax, dword ptr [esp + 018h]
push 0
push 0
push 7
push 0
push 03F800000h
push ecx
mov ecx, dword ptr [esp + 034h]
fstp dword ptr [esp]
push 03F800000h
push 0C2C80000h
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 04Ch]
push esi
mov dword ptr [edx + 4], ecx
push 4
push 4
lea ecx, [esp + 068h]
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea ecx, [esp + 030h]
push ecx
mov ecx, offset AESoundManager
mov dword ptr [esp + 040h], 1
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_5069fb
mov edx, dword ptr [esp + 014h]
mov dword ptr [esp + 010h], edx
jmp short loc_506a03
loc_5069fb:
mov dword ptr [esp + 010h], 0
loc_506a03:
fld dword ptr [edi*4 + unk_8cc300]
mov eax, dword ptr [esp + 010h]
fmul dword ptr ds:[unk_862e44]
push 0
mov edx, dword ptr [esp + 030h]
push 0
push 0407h
push 0
push 03F800000h
push ecx
fstp dword ptr [esp]
push 03F800000h
push eax
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], ebx
push esi
mov dword ptr [ecx + 4], ebp
push 1
mov dword ptr [ecx + 8], edx
push 4
lea ecx, [esp + 068h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea eax, [esp + 030h]
mov ebx, 2
push eax
mov ecx, offset AESoundManager
mov dword ptr [esp + 040h], ebx
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_506a80
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esp + 010h], ecx
jmp short loc_506a88
loc_506a80:
mov dword ptr [esp + 010h], 0
loc_506a88:
fld dword ptr [edi*4 + unk_8cc300]
mov edx, dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858ee8]
push 0
push 0
push 0407h
push 0
push 03F800000h
push ecx
mov ecx, dword ptr [esp + 030h]
fstp dword ptr [esp]
push 03F800000h
push edx
mov edx, dword ptr [esp + 03Ch]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 04Ch]
push esi
mov dword ptr [eax + 4], edx
push 1
mov dword ptr [eax + 8], ecx
push 4
lea ecx, [esp + 068h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea edx, [esp + 030h]
push edx
mov ecx, offset AESoundManager
mov dword ptr [esp + 040h], ebx
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_506aed:
lea ecx, [esp + 030h]
mov dword ptr [esp + 0ACh], 0FFFFFFFFh
call near ptr _ZN8CAESoundD2Ev
mov ecx, dword ptr [esp + 0A4h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0A0h
ret 4
db 090h,090h,090h,090h
.text ends
end
