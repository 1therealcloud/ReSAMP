.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AESoundManager:byte
extern AudioEngine:byte
extern CVector__Magnitude:near
extern _ZN12CAudioEngine19IsLoadingTuneActiveEv:near
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN16CAEAudioHardware13LoadSoundBankEts:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity:near
extern _ZNK16CPedIntelligence11GetTaskSwimEv:near
extern g_blendDist_:byte
extern sub_4ef5d0:near
extern unk_858b44:byte
extern unk_858c54:byte
extern unk_858cc8:byte
extern unk_858ccc:byte
extern unk_858ef4:byte
extern unk_859014:byte
extern unk_85f0a4:byte
extern unk_85f0a8:byte
public sub_4dae40
public loc_4dae7c
public loc_4daec9
public loc_4daf05
public loc_4daf50
public loc_4daf6c
public loc_4daf76
public loc_4daf90
public loc_4dafb2
public loc_4dafeb
public loc_4daff1
public loc_4db02d
public loc_4db033
public loc_4db047
public loc_4db04d
public loc_4db051
public loc_4db061
public loc_4db064
public loc_4db0cd
public loc_4db0d0
public loc_4db12a
public loc_4db138
.text segment byte public use32 'CODE'
sub_4dae40:
sub esp, 8
push ebx
push ebp
mov ebp, dword ptr [esp + 014h]
fld dword ptr [ebp + 04Ch]
push esi
fcomp dword ptr ds:[unk_858ef4]
push edi
mov edi, ecx
fnstsw ax
test ah, 041h
jne short loc_4dae7c
fld dword ptr [esp + 020h]
fcomp dword ptr ds:[unk_859014]
fnstsw ax
test ah, 044h
jp short loc_4dae7c
mov bl, byte ptr [esp + 024h]
test bl, bl
je near ptr loc_4db138
jmp short loc_4daec9
loc_4dae7c:
mov bl, byte ptr [esp + 024h]
test bl, bl
jne short loc_4daec9
push ebp
push edi
push 1
mov ecx, offset AESoundManager
call near ptr sub_4ef5d0
test ax, ax
jne near ptr loc_4db138
push ebp
push edi
push 2
mov ecx, offset AESoundManager
call near ptr sub_4ef5d0
test ax, ax
jne near ptr loc_4db138
push ebp
push edi
push 3
mov ecx, offset AESoundManager
call near ptr sub_4ef5d0
test ax, ax
jne near ptr loc_4db138
loc_4daec9:
push 2
push 027h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_4daf05
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine19IsLoadingTuneActiveEv
test al, al
jne near ptr loc_4db138
push 2
push 027h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret 0Ch
loc_4daf05:
mov eax, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx ecx, byte ptr [eax + 076h]
mov al, byte ptr [ebp + 036h]
mov esi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esp + 024h], ecx
and al, 7
cmp al, 3
fild dword ptr [esp + 024h]
fstp dword ptr [esp + 024h]
jne short loc_4daf50
test bl, bl
je near ptr loc_4db138
mov ecx, dword ptr [ebp + 047Ch]
call near ptr _ZNK16CPedIntelligence11GetTaskSwimEv
test eax, eax
jne near ptr loc_4db138
fld dword ptr [esp + 024h]
fsub dword ptr ds:[unk_858b44]
jmp short loc_4daf76
loc_4daf50:
cmp al, 2
jne short loc_4daf6c
mov dword ptr [esp + 01Ch], 03F70A3D7h
add esi, 0F8h
mov dword ptr [esp + 010h], 3
jmp short loc_4daf90
loc_4daf6c:
fld dword ptr [esp + 024h]
fsub dword ptr ds:[unk_858ccc]
loc_4daf76:
fstp dword ptr [esp + 024h]
add esi, 0A6h
mov dword ptr [esp + 01Ch], 03FA147AEh
mov dword ptr [esp + 010h], 2
loc_4daf90:
fld dword ptr [esp + 020h]
mov dword ptr [esp + 014h], esi
fcomp dword ptr ds:[unk_859014]
fnstsw ax
test ah, 041h
jne short loc_4dafb2
fld dword ptr [esp + 024h]
fadd dword ptr [esp + 020h]
jmp near ptr loc_4db051
loc_4dafb2:
fld dword ptr [ebp + 04Ch]
lea esi, [ebp + 044h]
fld dword ptr [esi + 4]
fld dword ptr [esi]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fcomp dword ptr ds:[unk_858cc8]
fnstsw ax
test ah, 5
jp short loc_4dafeb
mov ecx, esi
call near ptr CVector__Magnitude
jmp short loc_4daff1
loc_4dafeb:
fld dword ptr ds:[unk_858cc8]
loc_4daff1:
fmul dword ptr ds:[unk_85f0a8]
fldlg2
fxch st(1)
fyl2x
fmul dword ptr ds:[g_blendDist_]
fcomp dword ptr ds:[unk_85f0a4]
fnstsw ax
test ah, 041h
jne short loc_4db047
mov ecx, esi
call near ptr CVector__Magnitude
fcomp dword ptr ds:[unk_858cc8]
fnstsw ax
test ah, 5
jp short loc_4db02d
mov ecx, esi
call near ptr CVector__Magnitude
jmp short loc_4db033
loc_4db02d:
fld dword ptr ds:[unk_858cc8]
loc_4db033:
fmul dword ptr ds:[unk_85f0a8]
fldlg2
fxch st(1)
fyl2x
fmul dword ptr ds:[g_blendDist_]
jmp short loc_4db04d
loc_4db047:
fld dword ptr ds:[unk_85f0a4]
loc_4db04d:
fadd dword ptr [esp + 024h]
loc_4db051:
mov eax, dword ptr [ebp + 014h]
fstp dword ptr [esp + 024h]
test eax, eax
je short loc_4db061
add eax, 030h
jmp short loc_4db064
loc_4db061:
lea eax, [ebp + 4]
loc_4db064:
mov edx, dword ptr [esp + 01Ch]
mov ebx, dword ptr [esp + 024h]
push 0
push 0
push 084h
push 0
push 03F800000h
push edx
mov edx, dword ptr [eax]
push 040200000h
push ebx
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push edi
mov dword ptr [ecx + 4], edx
push 043h
lea esi, [edi + 8]
mov dword ptr [ecx + 8], eax
push 2
mov ecx, esi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
push ebp
mov ecx, esi
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
push esi
mov ecx, offset AESoundManager
mov dword ptr [edi + 014h], 1
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_4db0cd
add eax, 030h
jmp short loc_4db0d0
loc_4db0cd:
lea eax, [ebp + 4]
loc_4db0d0:
mov edx, dword ptr [eax]
push 0
push 0
push 084h
push 0
push 03F800000h
push 0
push 040200000h
push ebx
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push edi
mov dword ptr [ecx + 4], edx
push 042h
mov dword ptr [ecx + 8], eax
push 2
mov ecx, esi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
push ebp
mov ecx, esi
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
fild dword ptr [esp + 014h]
mov edx, dword ptr [esp + 014h]
test edx, edx
mov ecx, dword ptr [esp + 010h]
mov dword ptr [edi + 014h], ecx
jge short loc_4db12a
fadd dword ptr ds:[unk_858c54]
loc_4db12a:
push esi
fstp dword ptr [edi + 018h]
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_4db138:
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
