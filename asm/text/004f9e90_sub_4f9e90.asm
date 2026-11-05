.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AESoundManager:byte
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern unk_8cbee0:byte
extern unk_8cbee4:byte
extern unk_8cbee8:byte
public sub_4f9e90
public loc_4f9eb7
public loc_4f9f17
public loc_4f9f1a
public loc_4f9f6a
public loc_4f9f92
public loc_4f9f95
public loc_4f9fe5
public loc_4fa01a
public loc_4fa01d
public loc_4fa068
public loc_4fa097
public loc_4fa0ac
.text segment byte public use32 'CODE'
sub_4f9e90:
push ebx
push esi
mov esi, ecx
cmp byte ptr [esi + 080h], 6
mov ax, word ptr [esp + 0Ch]
push edi
je short loc_4f9eb7
db 066h,03Dh,06h,00h ; cmp ax, 6
je short loc_4f9eb7
cmp word ptr [esi + 0E0h], -1
je near ptr loc_4fa0ac
loc_4f9eb7:
fld dword ptr [esp + 020h]
movsx ebx, ax
fadd dword ptr [esi + 0D8h]
mov eax, dword ptr [esi + ebx*8 + 0E8h]
test eax, eax
fstp dword ptr [esp + 020h]
jne near ptr loc_4fa097
mov eax, ebx
sub eax, 2
je near ptr loc_4f9fe5
dec eax
je near ptr loc_4f9f6a
sub eax, 3
jne near ptr loc_4fa0ac
push 2
push 027h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr loc_4fa0ac
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4f9f17
lea eax, [ecx + 030h]
jmp short loc_4f9f1a
loc_4f9f17:
add eax, 4
loc_4f9f1a:
mov ecx, dword ptr [esp + 020h]
push 0
push 0
push 0
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push ecx
mov ecx, dword ptr [eax]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 044h]
push esi
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esp + 044h]
push ecx
lea edi, [esi + 8]
push edx
mov ecx, edi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov eax, dword ptr ds:[unk_8cbee8]
jmp near ptr loc_4fa068
loc_4f9f6a:
push 013h
push 08Ah
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr loc_4fa0ac
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4f9f92
lea eax, [ecx + 030h]
jmp short loc_4f9f95
loc_4f9f92:
add eax, 4
loc_4f9f95:
mov ecx, dword ptr [esp + 020h]
push 0
push 0
push 0
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push ecx
mov ecx, dword ptr [eax]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 044h]
push esi
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esp + 044h]
push ecx
lea edi, [esi + 8]
push edx
mov ecx, edi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov eax, dword ptr ds:[unk_8cbee4]
jmp near ptr loc_4fa068
loc_4f9fe5:
xor ecx, ecx
mov cx, word ptr [esi + 0E0h]
xor edx, edx
mov dx, word ptr [esi + 0DCh]
push ecx
mov ecx, offset AEAudioHardware
push edx
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr loc_4fa0ac
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4fa01a
lea eax, [ecx + 030h]
jmp short loc_4fa01d
loc_4fa01a:
add eax, 4
loc_4fa01d:
mov ecx, dword ptr [esp + 020h]
push 0
push 0
push 0
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push ecx
mov ecx, dword ptr [eax]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 044h]
push esi
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esp + 044h]
push ecx
lea edi, [esi + 8]
push edx
mov ecx, edi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov eax, dword ptr ds:[unk_8cbee0]
loc_4fa068:
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [esi + 01Ch], ecx
push edi
mov ecx, offset AESoundManager
mov dword ptr [esi + 020h], eax
mov dword ptr [esi + 024h], edx
mov word ptr [esi + 05Eh], 4
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov dword ptr [esi + ebx*8 + 0E8h], eax
pop edi
pop esi
pop ebx
ret 014h
loc_4fa097:
mov ecx, dword ptr [esp + 020h]
mov dword ptr [eax + 014h], ecx
mov edx, dword ptr [esi + ebx*8 + 0E8h]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [edx + 01Ch], eax
loc_4fa0ac:
pop edi
pop esi
pop ebx
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
