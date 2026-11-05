.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AESoundManager:byte
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESoundD2Ev:near
extern __ftol2:near
extern _eh_handler_4f7a50:near
extern fOne:byte
extern fZero:byte
extern unk_85862c:byte
extern unk_858c54:byte
extern unk_859ef8:byte
extern unk_8cbc2c:byte
extern unk_8cbc30:byte
extern unk_8cbc34:byte
extern unk_8cbc38:byte
extern unk_8cbc3c:byte
extern unk_8cbcc0:byte
extern unk_8cbcc8:byte
extern unk_8cbccc:byte
public sub_4f7a50
public loc_4f7aad
public loc_4f7aba
public loc_4f7ac6
public loc_4f7ad4
public loc_4f7af1
public def_4F7AA6
public loc_4f7b1f
public loc_4f7b2f
public loc_4f7b3e
public loc_4f7b41
public loc_4f7ba7
public loc_4f7bb6
public loc_4f7bb9
public loc_4f7c1f
public loc_4f7c2e
public loc_4f7c31
public loc_4f7c77
public loc_4f7c86
public loc_4f7c89
public loc_4f7d22
public loc_4f7d38
public loc_4f7d4b
public loc_4f7d4d
public loc_4f7d62
public loc_4f7d75
public loc_4f7d77
public loc_4f7dc6
public loc_4f7dc8
public loc_4f7de3
public loc_4f7e0c
public loc_4f7e39
public loc_4f7e48
public loc_4f7e4b
public loc_4f7e8c
public loc_4f7ea3
public def_4F7B28
public loc_4f7edb
public jpt_4F7AA6
public jpt_4F7B28
.text segment byte public use32 'CODE'
sub_4f7a50:
push -1
push offset _eh_handler_4f7a50
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 080h
push ebx
push esi
push edi
mov esi, ecx
mov dword ptr [esp + 020h], 0
mov ax, word ptr [esi + 0E0h]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
mov dword ptr [esp + 094h], 0
db 074h,044h ; je 0x4f7ad4
mov ebx, dword ptr [esp + 09Ch]
movsx ecx, bx
lea edi, [ecx - 1]
cmp edi, 4
mov dword ptr [esp + 010h], ecx
db 077h,04Fh ; ja 0x4f7af5
db 0FFh,024h,0BDh ; jmp dword ptr [edi*4 + 0x4f7ef8]
dd offset jpt_4F7AA6
loc_4f7aad:
push eax
xor eax, eax
mov ax, word ptr [esi + 0DCh]
push eax
jmp short loc_4f7ac6
loc_4f7aba:
xor ecx, ecx
mov cx, word ptr [esi + 0DEh]
push 028h
push ecx
loc_4f7ac6:
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_4f7af1
loc_4f7ad4:
lea ecx, [esp + 018h]
mov dword ptr [esp + 094h], 0FFFFFFFFh
call near ptr _ZN8CAESoundD2Ev
db 066h,0Dh,0FFh,0FFh ; or ax, 0xffff
db 0E9h,0EAh,03h,00h,00h ; jmp 0x4f7edb
loc_4f7af1:
mov ecx, dword ptr [esp + 010h]
def_4F7AA6:
fld dword ptr [esp + 0A4h]
mov eax, dword ptr [esi + ecx*8 + 0E8h]
test eax, eax
fadd dword ptr [esi + 0D8h]
fstp dword ptr [esp + 0Ch]
je short loc_4f7b1f
cmp bx, 5
je short loc_4f7b1f
push ebx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs
loc_4f7b1f:
cmp edi, 4
db 0Fh,087h,082h,03h,00h,00h ; ja 0x4f7eaa
db 0FFh,024h,0BDh ; jmp dword ptr [edi*4 + 0x4f7f0c]
dd offset jpt_4F7B28
loc_4f7b2f:
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4f7b3e
lea eax, [ecx + 030h]
jmp short loc_4f7b41
loc_4f7b3e:
add eax, 4
loc_4f7b41:
mov ecx, dword ptr [eax]
push 0
push 0
push 0
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push 0
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
xor ecx, ecx
mov cx, word ptr [esi + 0E0h]
push esi
push 0
mov dword ptr [edx + 8], eax
push ecx
lea ecx, [esp + 050h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 0A0h]
mov ecx, dword ptr ds:[unk_8cbc30]
mov dword ptr [esp + 02Ch], edx
mov dword ptr [esp + 034h], eax
mov dword ptr [esp + 030h], ecx
jmp near ptr loc_4f7ea3
loc_4f7ba7:
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4f7bb6
lea eax, [ecx + 030h]
jmp short loc_4f7bb9
loc_4f7bb6:
add eax, 4
loc_4f7bb9:
mov ecx, dword ptr [eax]
push 0
push 0
push 0
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push 0
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
xor ecx, ecx
mov cx, word ptr [esi + 0E0h]
push esi
push 1
mov dword ptr [edx + 8], eax
push ecx
lea ecx, [esp + 050h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 0A0h]
mov ecx, dword ptr ds:[unk_8cbc2c]
mov dword ptr [esp + 02Ch], edx
mov dword ptr [esp + 034h], eax
mov dword ptr [esp + 030h], ecx
jmp near ptr loc_4f7ea3
loc_4f7c1f:
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4f7c2e
lea eax, [ecx + 030h]
jmp short loc_4f7c31
loc_4f7c2e:
add eax, 4
loc_4f7c31:
mov ecx, dword ptr [eax]
push 0
push 0
push 0
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push 0
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push esi
mov dword ptr [edx + 4], ecx
push 1
push 028h
lea ecx, [esp + 050h]
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov eax, dword ptr ds:[unk_8cbc38]
jmp near ptr loc_4f7e8c
loc_4f7c77:
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4f7c86
lea eax, [ecx + 030h]
jmp short loc_4f7c89
loc_4f7c86:
add eax, 4
loc_4f7c89:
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
push 0
mov dword ptr [ecx + 8], eax
push 028h
lea ecx, [esp + 050h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov edx, dword ptr [esp + 0A0h]
mov eax, dword ptr ds:[unk_8cbc34]
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esp + 034h], edx
mov edx, dword ptr ds:[unk_8cbccc]
mov dword ptr [esp + 030h], eax
mov eax, dword ptr [esi + 0150h]
mov dword ptr [esp + 02Ch], ecx
mov word ptr [esi + 014Ch], 0
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
lea edi, [edx + eax*1]
cmp edi, ecx
mov word ptr [esp + 06Eh], 024h
jbe near ptr def_4F7B28
sub ecx, eax
test ecx, ecx
mov dword ptr [esp + 014h], ecx
fild dword ptr [esp + 014h]
jge short loc_4f7d22
fadd dword ptr ds:[unk_858c54]
loc_4f7d22:
test edx, edx
fstp dword ptr [esp + 0Ch]
mov dword ptr [esp + 014h], edx
fild dword ptr [esp + 014h]
jge short loc_4f7d38
fadd dword ptr ds:[unk_858c54]
loc_4f7d38:
fld dword ptr [esp + 0Ch]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4f7d4b
fld dword ptr [esp + 0Ch]
jmp short loc_4f7d4d
loc_4f7d4b:
fld st(0)
loc_4f7d4d:
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 5
jp short loc_4f7d62
fld qword ptr ds:[unk_859ef8]
jmp short loc_4f7d77
loc_4f7d62:
fld dword ptr [esp + 0Ch]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4f7d75
fld dword ptr [esp + 0Ch]
jmp short loc_4f7d77
loc_4f7d75:
fld st(0)
loc_4f7d77:
movsx edx, word ptr ds:[unk_8cbcc8]
mov cx, word ptr [esi + 014Eh]
movsx eax, cx
fdivrp st(1), st(0)
mov dword ptr [esp + 014h], edx
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fstp dword ptr [esp + 0Ch]
fstp st(0)
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr [esp + 0Ch]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4f7dc6
movsx edx, cx
mov dword ptr [esp + 014h], edx
fild dword ptr [esp + 014h]
fmul dword ptr [esp + 0Ch]
jmp short loc_4f7dc8
loc_4f7dc6:
fld st(0)
loc_4f7dc8:
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_4f7de3
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_4f7e0c
loc_4f7de3:
movsx eax, cx
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr [esp + 0Ch]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4f7e0c
movsx ecx, cx
fstp st(0)
mov dword ptr [esp + 014h], ecx
fild dword ptr [esp + 014h]
fmul dword ptr [esp + 0Ch]
loc_4f7e0c:
fld st(0)
call near ptr __ftol2
fcomp dword ptr ds:[unk_85862c]
mov word ptr [esp + 074h], ax
fnstsw ax
test ah, 041h
jne near ptr def_4F7B28
mov edx, dword ptr ds:[unk_8cbcc0]
inc edx
mov word ptr [esi + 014Ch], dx
jmp short def_4F7B28
loc_4f7e39:
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4f7e48
lea eax, [ecx + 030h]
jmp short loc_4f7e4b
loc_4f7e48:
add eax, 4
loc_4f7e4b:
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
push 2
mov dword ptr [ecx + 8], eax
push 028h
lea ecx, [esp + 050h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov eax, dword ptr ds:[unk_8cbc3c]
loc_4f7e8c:
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 0A0h]
mov dword ptr [esp + 02Ch], ecx
mov dword ptr [esp + 034h], edx
mov dword ptr [esp + 030h], eax
loc_4f7ea3:
mov word ptr [esp + 06Eh], 4
def_4F7B28:
lea ecx, [esp + 018h]
push ecx
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov edx, dword ptr [esp + 010h]
lea ecx, [esp + 018h]
mov dword ptr [esi + edx*8 + 0E8h], eax
mov dword ptr [esp + 094h], 0FFFFFFFFh
call near ptr _ZN8CAESoundD2Ev
xor ax, ax
loc_4f7edb:
mov ecx, dword ptr [esp + 08Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
add esp, 08Ch
ret 0Ch
db 08Dh,049h,00h ; lea ecx, [ecx]
jpt_4F7AA6:
dd offset loc_4f7aad
dd offset loc_4f7aad
dd offset loc_4f7aba
dd offset loc_4f7aba
dd offset loc_4f7aba
jpt_4F7B28:
dd offset loc_4f7b2f
dd offset loc_4f7ba7
dd offset loc_4f7c1f
dd offset loc_4f7c77
dd offset loc_4f7e39
.text ends
end
