.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aGama:byte
extern sub_7d2be0:near
extern sub_7d2e10:near
extern sub_7d2e30:near
extern unk_859060:byte
extern unk_8830b8:byte
public sub_7db190
.text segment byte public use32 'CODE'
sub_7db190:
sub esp, 010h
fld qword ptr [esp + 018h]
fmul qword ptr ds:[unk_8830b8]
push esi
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 0Ch]
fnstcw word ptr [esp + 6]
fld dword ptr [esp + 0Ch]
mov ax, word ptr [esp + 6]
or ah, 0Ch
mov word ptr [esp + 01Ch], ax
fldcw word ptr [esp + 01Ch]
fistp dword ptr [esp + 010h]
fldcw word ptr [esp + 6]
mov eax, dword ptr [esp + 010h]
mov esi, dword ptr [esp + 018h]
mov ecx, eax
mov edx, eax
shr ecx, 018h
shr edx, 010h
mov byte ptr [esp + 8], cl
mov byte ptr [esp + 9], dl
mov ecx, eax
lea edx, [esp + 01Ch]
mov byte ptr [esp + 0Bh], al
push 4
shr ecx, 8
xor al, al
push edx
push esi
mov byte ptr [esp + 016h], cl
mov byte ptr [esp + 028h], al
mov byte ptr [esp + 029h], al
mov byte ptr [esp + 02Ah], al
mov byte ptr [esp + 02Bh], 4
call near ptr sub_7d2be0
push 4
push offset aGama
push esi
call near ptr sub_7d2be0
push esi
call near ptr sub_7d2e10
push 4
push offset aGama
push esi
call near ptr sub_7d2e30
lea eax, [esp + 030h]
push 4
push eax
push esi
call near ptr sub_7d2e30
lea ecx, [esp + 03Ch]
push 4
push ecx
push esi
call near ptr sub_7d2be0
mov eax, dword ptr [esi + 0110h]
add esp, 040h
mov edx, eax
mov ecx, eax
shr edx, 018h
mov byte ptr [esp + 018h], dl
mov edx, eax
mov byte ptr [esp + 01Bh], al
lea eax, [esp + 018h]
push 4
push eax
shr ecx, 010h
shr edx, 8
push esi
mov byte ptr [esp + 025h], cl
mov byte ptr [esp + 026h], dl
call near ptr sub_7d2be0
add esp, 0Ch
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
