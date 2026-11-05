.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESoundManager:byte
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN6CTimer31m_snTimeInMillisecondsPauseModeE:byte
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESound18StopSoundAndForgetEv:near
extern _ZN8CAESoundD2Ev:near
extern _eh_handler_4f2cb0:near
public sub_4f2cb0
public loc_4f2cea
public loc_4f2cf9
public loc_4f2d13
public loc_4f2db9
.text segment byte public use32 'CODE'
sub_4f2cb0:
push -1
push offset _eh_handler_4f2cb0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 078h
push ebx
push ebp
push esi
xor ebx, ebx
push edi
mov esi, ecx
mov dword ptr [esp + 01Ch], ebx
mov ecx, dword ptr [esi + 0A0h]
cmp ecx, ebx
mov dword ptr [esp + 090h], ebx
je short loc_4f2cea
call near ptr _ZN8CAESound18StopSoundAndForgetEv
loc_4f2cea:
mov ecx, dword ptr [esi + 0A4h]
cmp ecx, ebx
je short loc_4f2cf9
call near ptr _ZN8CAESound18StopSoundAndForgetEv
loc_4f2cf9:
xor eax, eax
mov ax, word ptr [esi + 09Ah]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
jne short loc_4f2d13
push 063h
push ebx
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
add esp, 8
loc_4f2d13:
mov edi, dword ptr [esp + 0B4h]
mov ebp, dword ptr [esp + 0A8h]
mov ecx, dword ptr [esp + 0A4h]
push ebx
push ebx
or edi, 024h
push edi
push ebx
mov ebx, dword ptr [esp + 0C0h]
push ebx
push ebp
mov dword ptr [esp + 028h], eax
mov eax, dword ptr [esp + 0C4h]
push eax
mov eax, dword ptr [esp + 0B4h]
push ecx
mov ecx, dword ptr [esp + 0BCh]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 0CCh]
mov dword ptr [edx + 4], ecx
xor ecx, ecx
mov cx, word ptr [esi + 07Eh]
mov dword ptr [edx + 8], eax
xor edx, edx
mov dx, word ptr [esi + 07Ch]
push esi
push ecx
lea ecx, [esp + 048h]
push edx
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov ax, word ptr [esp + 010h]
lea ecx, [esp + 014h]
push ecx
mov ecx, offset AESoundManager
mov word ptr [esp + 074h], ax
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov dword ptr [esi + 0A0h], eax
xor eax, eax
mov ax, word ptr [esi + 09Ch]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
jne short loc_4f2db9
push 063h
push 0
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
add esp, 8
loc_4f2db9:
mov edx, dword ptr [esp + 0ACh]
mov ecx, dword ptr [esp + 098h]
push 0
push 0
push edi
push 0
push ebx
push ebp
push edx
mov edx, dword ptr [esp + 0B8h]
push 0C2C80000h
mov dword ptr [esp + 030h], eax
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 0CCh]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
xor edx, edx
mov dx, word ptr [esi + 080h]
xor eax, eax
mov ax, word ptr [esi + 07Ch]
push esi
lea ecx, [esp + 044h]
push edx
push eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov cx, word ptr [esp + 010h]
lea edx, [esp + 014h]
mov word ptr [esp + 070h], cx
push edx
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
movzx ecx, word ptr [esi + 08Eh]
mov dword ptr [esi + 0A4h], eax
movzx eax, word ptr [esi + 090h]
mov edi, dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE]
push eax
push ecx
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
add eax, edi
add esp, 8
lea ecx, [esp + 014h]
mov dword ptr [esi + 094h], eax
mov byte ptr [esi + 098h], 1
mov dword ptr [esp + 090h], 0FFFFFFFFh
call near ptr _ZN8CAESoundD2Ev
mov ecx, dword ptr [esp + 088h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 084h
ret 020h
db 090h,090h,090h,090h,090h
.text ends
end
