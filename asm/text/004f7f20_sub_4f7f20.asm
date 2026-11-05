.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESoundManager:byte
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESoundD2Ev:near
extern _eh_handler_4f7f20:near
extern unk_8cbc2c:byte
extern unk_8cbc30:byte
public sub_4f7f20
public loc_4f7f7c
public loc_4f7f9f
public loc_4f7fab
public loc_4f7fba
public loc_4f7fbd
public loc_4f8036
.text segment byte public use32 'CODE'
sub_4f7f20:
push -1
push offset _eh_handler_4f7f20
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 078h
push ebx
push esi
xor ebx, ebx
push edi
mov esi, ecx
mov dword ptr [esp + 018h], ebx
fld dword ptr [esp + 09Ch]
movsx edi, word ptr [esp + 094h]
fadd dword ptr [esi + 0D8h]
mov eax, dword ptr [esi + edi*8 + 0E8h]
cmp eax, ebx
mov dword ptr [esp + 08Ch], ebx
je short loc_4f7f7c
mov ecx, dword ptr [esp + 098h]
fstp dword ptr [eax + 014h]
mov dword ptr [eax + 01Ch], ecx
jmp near ptr loc_4f8036
loc_4f7f7c:
mov eax, edi
fstp dword ptr [esp + 09Ch]
dec eax
je short loc_4f7f9f
dec eax
jne near ptr loc_4f8036
mov eax, dword ptr ds:[unk_8cbc2c]
mov edx, 1
mov dword ptr [esp + 0Ch], eax
jmp short loc_4f7fab
loc_4f7f9f:
mov ecx, dword ptr ds:[unk_8cbc30]
xor edx, edx
mov dword ptr [esp + 0Ch], ecx
loc_4f7fab:
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebx
je short loc_4f7fba
lea eax, [ecx + 030h]
jmp short loc_4f7fbd
loc_4f7fba:
add eax, 4
loc_4f7fbd:
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push ebx
mov ebx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], ebx
mov ebx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], ebx
mov dword ptr [ecx + 8], eax
xor ecx, ecx
mov cx, word ptr [esi + 0E0h]
push esi
push edx
push ecx
lea ecx, [esp + 048h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov edx, dword ptr [esp + 09Ch]
mov ecx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 098h]
mov dword ptr [esp + 024h], edx
lea edx, [esp + 010h]
mov dword ptr [esp + 028h], ecx
push edx
mov ecx, offset AESoundManager
mov dword ptr [esp + 030h], eax
mov word ptr [esp + 06Ah], 4
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov dword ptr [esi + edi*8 + 0E8h], eax
loc_4f8036:
lea ecx, [esp + 010h]
mov dword ptr [esp + 08Ch], 0FFFFFFFFh
call near ptr _ZN8CAESoundD2Ev
mov ecx, dword ptr [esp + 084h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
add esp, 084h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
