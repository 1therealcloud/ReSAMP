.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AESoundManager:byte
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESoundD2Ev:near
extern __ftol2:near
extern _eh_handler_4db150:near
extern _floor:near
extern g_blendDist_:byte
extern sub_4daa50:near
extern sub_4daac0:near
extern unk_85862c:byte
extern unk_858b3c:byte
extern unk_858b58:byte
extern unk_858c58:byte
extern unk_858c80:byte
extern unk_859014:byte
extern unk_8ad910:byte
extern unk_8ad914:byte
public sub_4db150
public loc_4db190
public loc_4db1c3
public loc_4db1e6
public loc_4db233
public loc_4db249
public loc_4db255
public loc_4db26c
public loc_4db2b2
public loc_4db2dc
public loc_4db2f6
public loc_4db373
public loc_4db40d
public loc_4db41f
.text segment byte public use32 'CODE'
sub_4db150:
push -1
push offset _eh_handler_4db150
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 090h
push ebx
push ebp
push esi
xor eax, eax
push edi
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 034h], eax
mov dword ptr [esp + 0A8h], eax
mov dword ptr [esp + 024h], eax
jmp short loc_4db190
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4db190:
test eax, eax
mov eax, dword ptr [esp + 0B0h]
mov ebp, 2
jne short loc_4db1c3
mov ecx, dword ptr [esp + 0B4h]
mov bl, byte ptr [esp + 0B8h]
mov dword ptr [esp + 020h], eax
mov al, byte ptr [esp + 0BCh]
mov dword ptr [esp + 01Ch], ecx
mov byte ptr [esp + 013h], al
jmp short loc_4db1e6
loc_4db1c3:
mov cl, byte ptr [esp + 0B8h]
mov edx, dword ptr [esp + 0B4h]
mov bl, byte ptr [esp + 0BCh]
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 020h], edx
mov byte ptr [esp + 013h], cl
mov al, cl
loc_4db1e6:
cmp bl, 0C3h
mov byte ptr [esp + 028h], bl
jae near ptr loc_4db40d
cmp bl, 0C0h
jne short loc_4db233
db 03Ah,0C3h ; cmp al, bl
jne near ptr loc_4db41f
mov ebp, 01Dh
push ebp
push 0128h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr loc_4db41f
fld dword ptr [esp + 0C0h]
fmul dword ptr ds:[unk_858c80]
fstp dword ptr [esp + 0C0h]
jmp short loc_4db26c
loc_4db233:
cmp al, 0C0h
je near ptr loc_4db41f
cmp bl, 0C1h
jne short loc_4db249
push 01Dh
push 0A0h
jmp short loc_4db255
loc_4db249:
cmp bl, 0C2h
jne short loc_4db26c
push 01Dh
push 0E2h
loc_4db255:
mov ecx, offset AEAudioHardware
mov ebp, 01Dh
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr loc_4db41f
loc_4db26c:
mov edx, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 018h]
push edx
call near ptr sub_4daa50
mov edi, eax
cmp di, -1
je near ptr loc_4db40d
mov al, byte ptr [esp + 013h]
movzx ecx, al
shl ecx, 4
cmp bl, 0BCh
fild dword ptr [ecx + unk_8ad914]
fmul dword ptr [esp + 0C0h]
fmul dword ptr ds:[unk_858c58]
jne short loc_4db2b2
cmp al, 03Eh
jne short loc_4db2b2
fmul dword ptr ds:[unk_85862c]
loc_4db2b2:
fmul dword ptr ds:[unk_858b58]
sub esp, 8
fst dword ptr [esp + 01Ch]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
db 066h,03Dh,064h,00h ; cmp ax, 0x64
jle short loc_4db2dc
mov eax, 064h
jmp short loc_4db2f6
loc_4db2dc:
fld dword ptr [esp + 014h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
movsx eax, ax
loc_4db2f6:
mov ecx, 064h
sub ecx, eax
cmp cx, 064h
jge near ptr loc_4db40d
mov edx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx eax, byte ptr [edx + 074h]
movzx esi, bl
mov dword ptr [esp + 014h], eax
mov edx, esi
shl edx, 4
fild dword ptr [esp + 014h]
mov ebx, dword ptr [edx + unk_8ad910]
lea eax, [edx + unk_8ad910]
movsx edx, cx
fsub dword ptr ds:[unk_858b3c]
cmp edx, ebx
fst dword ptr [esp + 014h]
jle short loc_4db373
mov ecx, 064h
sub ecx, edx
mov dword ptr [esp + 014h], ecx
fild dword ptr [esp + 014h]
mov edx, 064h
sub edx, ebx
mov dword ptr [esp + 014h], edx
fidiv dword ptr [esp + 014h]
xor ecx, ecx
mov cx, bx
fldlg2
fxch st(1)
fyl2x
fmul dword ptr ds:[g_blendDist_]
faddp st(1), st(0)
fst dword ptr [esp + 014h]
loc_4db373:
fcomp dword ptr ds:[unk_859014]
fnstsw ax
test ah, 041h
jnp near ptr loc_4db40d
mov eax, dword ptr [esp + 014h]
push ecx
mov ecx, dword ptr [esp + 0C8h]
mov ebx, dword ptr [esp + 01Ch]
push 03CA3D70Ah
push 0424h
push 0
push 03F800000h
push 03F800000h
push 040000000h
push eax
mov eax, dword ptr [ecx]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
push ebx
mov dword ptr [edx + 4], eax
push edi
mov dword ptr [edx + 8], ecx
push ebp
lea ecx, [esp + 064h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea edx, [esp + 02Ch]
push edx
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
test eax, eax
mov word ptr [ebx + esi*2 + 07Ch], di
je short loc_4db40d
mov ecx, dword ptr [esp + 0B8h]
mov edx, dword ptr [esp + 01Ch]
push 1
push eax
mov eax, dword ptr [esp + 0C4h]
push eax
mov eax, dword ptr [esp + 02Ch]
push ecx
push edx
push eax
mov ecx, ebx
call near ptr sub_4daac0
loc_4db40d:
mov eax, dword ptr [esp + 024h]
inc eax
cmp eax, 2
mov dword ptr [esp + 024h], eax
jl near ptr loc_4db190
loc_4db41f:
lea ecx, [esp + 02Ch]
mov dword ptr [esp + 0A8h], 0FFFFFFFFh
call near ptr _ZN8CAESoundD2Ev
mov ecx, dword ptr [esp + 0A0h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 09Ch
ret 018h
db 090h,090h
.text ends
end
