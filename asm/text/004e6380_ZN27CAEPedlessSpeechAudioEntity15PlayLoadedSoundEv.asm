.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESoundManager:byte
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE:byte
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity:near
extern sub_4e4e80:near
extern unk_8c80ec:byte
extern unk_8c8134:byte
extern unk_8c8138:byte
extern unk_b613e5:byte
extern unk_b61c40:byte
public _ZN27CAEPedlessSpeechAudioEntity15PlayLoadedSoundEv
public loc_4e63c3
public loc_4e63c6
public loc_4e642b
public loc_4e6475
public loc_4e6486
public loc_4e64a1
public loc_4e64e1
public loc_4e652e
public loc_4e653d
.text segment byte public use32 'CODE'
_ZN27CAEPedlessSpeechAudioEntity15PlayLoadedSoundEv:
sub esp, 0Ch
push ebx
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0114h]
lea ebp, [esi + 0114h]
xor ebx, ebx
cmp eax, ebx
push edi
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 014h], 03F800000h
mov dword ptr [esp + 018h], 0
je near ptr loc_4e653d
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebx
je short loc_4e63c3
lea eax, [ecx + 030h]
jmp short loc_4e63c6
loc_4e63c3:
add eax, 4
loc_4e63c6:
cmp byte ptr [esi + 09Bh], bl
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
lea edi, [esi + 8]
push 03F800000h
je short loc_4e642b
mov eax, dword ptr ds:[unk_8c80ec]
mov edx, dword ptr [esp + 02Ch]
push eax
mov eax, dword ptr [esp + 034h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 044h]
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
mov ecx, edi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov word ptr [esi + 05Eh], 0387h
jmp short loc_4e6475
loc_4e642b:
mov edx, dword ptr ds:[unk_8c8138]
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
mov ecx, edi
push edx
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov eax, dword ptr ds:[unk_8c8134]
mov word ptr [esi + 05Eh], 086h
mov dword ptr [esi + 020h], eax
loc_4e6475:
cmp byte ptr [esi + 09Ch], bl
je short loc_4e6486
mov ecx, dword ptr ds:[unk_8c80ec]
mov dword ptr [esi + 01Ch], ecx
loc_4e6486:
mov eax, dword ptr [ebp]
cmp eax, ebx
je short loc_4e64a1
push eax
mov ecx, edi
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
mov ecx, dword ptr [ebp]
push ebp
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [ebp], ebx
loc_4e64a1:
push edi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
cmp eax, ebx
mov dword ptr [esi + 0A0h], eax
je short loc_4e64e1
movsx edx, word ptr [esi + 0A8h]
imul edx, edx, 01Ch
mov dword ptr [edx + unk_b61c40], eax
movsx eax, word ptr [esi + 0A8h]
imul eax, eax, 01Ch
mov word ptr [eax + _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE], 5
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
loc_4e64e1:
movsx eax, word ptr [esi + 0A8h]
imul eax, eax, 01Ch
add eax, offset _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE
or ecx, 0FFFFFFFFh
mov word ptr [eax], bx
mov dword ptr [eax + 4], ebx
mov dword ptr [eax + 8], ebx
mov word ptr [eax + 0Ch], cx
mov word ptr [eax + 0Eh], cx
mov dword ptr [eax + 010h], ebx
mov word ptr [eax + 014h], cx
mov word ptr [eax + 016h], cx
mov byte ptr [eax + 019h], bl
mov byte ptr [eax + 01Ah], bl
mov byte ptr [eax + 018h], bl
cmp word ptr [esi + 092h], 2
mov byte ptr [esi + 098h], bl
jne short loc_4e652e
mov byte ptr ds:[unk_b613e5], bl
loc_4e652e:
mov word ptr [esi + 0A8h], cx
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
loc_4e653d:
pop edi
mov ecx, esi
pop esi
pop ebp
pop ebx
add esp, 0Ch
jmp near ptr sub_4e4e80
db 090h,090h,090h,090h,090h
.text ends
end
