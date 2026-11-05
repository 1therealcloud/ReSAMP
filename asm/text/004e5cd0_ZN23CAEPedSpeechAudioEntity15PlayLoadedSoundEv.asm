.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESoundManager:byte
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN18CTaskComplexFacial10SetRequestEiiii:near
extern _ZN21CAEVehicleAudioEntity25s_pPlayerAttachedForRadioE:byte
extern _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE:byte
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESoundD2Ev:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern _eh_handler_4e5cd0:near
extern unk_8c80ec:byte
extern unk_8c80f0:byte
extern unk_8c80f4:byte
extern unk_b613e5:byte
public _ZN23CAEPedSpeechAudioEntity15PlayLoadedSoundEv
public loc_4e5d2c
public loc_4e5d2f
public loc_4e5d94
public loc_4e5dec
public loc_4e5df6
public loc_4e5e08
public loc_4e5e81
public loc_4e5e8a
public loc_4e5ed4
public loc_4e5ee4
public loc_4e5eef
.text segment byte public use32 'CODE'
_ZN23CAEPedSpeechAudioEntity15PlayLoadedSoundEv:
push -1
push offset _eh_handler_4e5cd0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 080h
push ebx
push esi
xor ebx, ebx
push edi
mov esi, ecx
mov dword ptr [esp + 0Ch], 0
mov dword ptr [esp + 010h], 03F800000h
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 020h], ebx
mov eax, dword ptr [esi + 4]
cmp eax, ebx
mov dword ptr [esp + 094h], ebx
je near ptr loc_4e5ee4
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebx
je short loc_4e5d2c
lea eax, [ecx + 030h]
jmp short loc_4e5d2f
loc_4e5d2c:
add eax, 4
loc_4e5d2f:
cmp byte ptr [esi + 09Bh], bl
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
je short loc_4e5d94
mov eax, dword ptr ds:[unk_8c80ec]
mov edx, dword ptr [esp + 028h]
push eax
mov eax, dword ptr [esp + 030h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 040h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
xor ecx, ecx
mov cx, word ptr [esi + 0A8h]
xor eax, eax
mov ax, word ptr [esi + 0A4h]
add cx, 014h
push esi
push eax
push ecx
lea ecx, [esp + 050h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov word ptr [esp + 06Eh], 0307h
jmp short loc_4e5df6
loc_4e5d94:
mov edx, dword ptr [esi + 0ACh]
push edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
xor ecx, ecx
mov cx, word ptr [esi + 0A4h]
xor edx, edx
mov dx, word ptr [esi + 0A8h]
add dx, 014h
push esi
push ecx
lea ecx, [esp + 04Ch]
push edx
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
cmp dword ptr ds:[_ZN21CAEVehicleAudioEntity25s_pPlayerAttachedForRadioE], ebx
mov word ptr [esp + 06Eh], 6
je short loc_4e5dec
mov eax, dword ptr ds:[unk_8c80f0]
mov dword ptr [esp + 030h], eax
jmp short loc_4e5df6
loc_4e5dec:
mov ecx, dword ptr ds:[unk_8c80f4]
mov dword ptr [esp + 030h], ecx
loc_4e5df6:
cmp byte ptr [esi + 09Ch], bl
je short loc_4e5e08
mov edx, dword ptr ds:[unk_8c80ec]
mov dword ptr [esp + 02Ch], edx
loc_4e5e08:
lea eax, [esp + 018h]
push eax
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
or edi, 0FFFFFFFFh
cmp eax, ebx
mov dword ptr [esi + 0A0h], eax
je short loc_4e5e8a
movsx ecx, word ptr [esi + 0A8h]
imul ecx, ecx, 01Ch
add ecx, offset _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE
mov dword ptr [ecx + 8], eax
movsx eax, word ptr [esi + 0A8h]
imul eax, eax, 01Ch
add eax, offset _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE
mov word ptr [eax], 5
mov ax, word ptr [esi + 0B0h]
cmp ax, 0152h
je short loc_4e5e81
cmp ax, 0151h
je short loc_4e5e81
mov ecx, dword ptr [esi + 4]
mov eax, dword ptr [ecx + 047Ch]
push ebx
push edi
push 0AF0h
push 7
push 3
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov ecx, eax
call near ptr _ZN18CTaskComplexFacial10SetRequestEiiii
loc_4e5e81:
mov dword ptr [esp + 094h], edi
jmp short loc_4e5eef
loc_4e5e8a:
movsx eax, word ptr [esi + 0A8h]
imul eax, eax, 01Ch
add eax, offset _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE
mov word ptr [eax], bx
mov dword ptr [eax + 4], ebx
mov dword ptr [eax + 8], ebx
mov word ptr [eax + 0Ch], di
mov word ptr [eax + 0Eh], di
mov dword ptr [eax + 010h], ebx
mov word ptr [eax + 014h], di
mov word ptr [eax + 016h], di
mov byte ptr [eax + 019h], bl
mov byte ptr [eax + 01Ah], bl
mov byte ptr [eax + 018h], bl
cmp word ptr [esi + 092h], 2
mov byte ptr [esi + 098h], bl
jne short loc_4e5ed4
mov byte ptr ds:[unk_b613e5], bl
loc_4e5ed4:
mov word ptr [esi + 0A8h], di
mov dword ptr [esp + 094h], edi
jmp short loc_4e5eef
loc_4e5ee4:
mov dword ptr [esp + 094h], 0FFFFFFFFh
loc_4e5eef:
lea ecx, [esp + 018h]
call near ptr _ZN8CAESoundD2Ev
mov ecx, dword ptr [esp + 08Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
add esp, 08Ch
ret
.text ends
end
