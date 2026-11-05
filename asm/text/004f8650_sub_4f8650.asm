.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESoundManager:byte
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESound24SetIndividualEnvironmentEtt:near
extern _ZN8CAESound9StopSoundEv:near
extern _ZN8CAESoundD2Ev:near
extern _eh_handler_4f8650:near
extern unk_8cbd20:byte
public sub_4f8650
public loc_4f86e1
public loc_4f8709
public loc_4f872b
public loc_4f872e
public loc_4f87a1
public loc_4f87a8
.text segment byte public use32 'CODE'
sub_4f8650:
push -1
push offset _eh_handler_4f8650
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 078h
push ebx
push esi
push edi
mov esi, ecx
mov dword ptr [esp + 018h], 0
fld dword ptr [esp + 09Ch]
fadd dword ptr [esi + 0D8h]
mov ax, word ptr [esi + 0164h]
mov edi, dword ptr [esp + 094h]
cmp ax, di
fstp dword ptr [esp + 0Ch]
mov dword ptr [esp + 08Ch], 0
jne short loc_4f86e1
or ebx, 0FFFFFFFFh
cmp ax, bx
je near ptr loc_4f87a1
mov eax, dword ptr [esi + 0168h]
test eax, eax
mov dword ptr [esp + 08Ch], ebx
je near ptr loc_4f87a8
mov ecx, dword ptr [esp + 098h]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 01Ch], ecx
mov esi, dword ptr [esi + 0168h]
mov dword ptr [esi + 014h], edx
jmp near ptr loc_4f87a8
loc_4f86e1:
mov ecx, dword ptr [esi + 0168h]
test ecx, ecx
je short loc_4f8709
push 0
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0168h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0168h], 0
loc_4f8709:
or ebx, 0FFFFFFFFh
cmp di, bx
mov word ptr [esi + 0164h], di
je near ptr loc_4f87a1
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4f872b
lea eax, [ecx + 030h]
jmp short loc_4f872e
loc_4f872b:
add eax, 4
loc_4f872e:
mov edx, dword ptr [eax]
push 0
push 0
push 0
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push 0
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push esi
mov dword ptr [ecx + 4], edx
push edi
mov dword ptr [ecx + 8], eax
push 013h
lea ecx, [esp + 048h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 098h]
mov eax, dword ptr ds:[unk_8cbd20]
mov dword ptr [esp + 024h], ecx
lea ecx, [esp + 010h]
push ecx
mov ecx, offset AESoundManager
mov dword ptr [esp + 030h], edx
mov word ptr [esp + 06Ah], 4
mov dword ptr [esp + 02Ch], eax
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov dword ptr [esi + 0168h], eax
loc_4f87a1:
mov dword ptr [esp + 08Ch], ebx
loc_4f87a8:
lea ecx, [esp + 010h]
call near ptr _ZN8CAESoundD2Ev
mov ecx, dword ptr [esp + 084h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
add esp, 084h
ret 0Ch
db 090h,090h,090h,090h,090h
.text ends
end
