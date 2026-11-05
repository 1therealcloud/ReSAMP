.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aGama:byte
extern sub_7d2be0:near
extern sub_7d2e10:near
extern sub_7d2e30:near
public sub_7db290
.text segment byte public use32 'CODE'
sub_7db290:
push ecx
mov eax, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 0Ch]
mov ecx, eax
mov edx, eax
mov byte ptr [esp + 013h], al
shr ecx, 018h
shr edx, 010h
mov byte ptr [esp + 010h], cl
mov byte ptr [esp + 011h], dl
mov ecx, eax
lea edx, [esp + 4]
push 4
xor al, al
shr ecx, 8
push edx
push esi
mov byte ptr [esp + 01Eh], cl
mov byte ptr [esp + 010h], al
mov byte ptr [esp + 011h], al
mov byte ptr [esp + 012h], al
mov byte ptr [esp + 013h], 4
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
lea eax, [esp + 038h]
push 4
push eax
push esi
call near ptr sub_7d2e30
lea ecx, [esp + 044h]
push 4
push ecx
push esi
call near ptr sub_7d2be0
mov eax, dword ptr [esi + 0110h]
add esp, 040h
mov edx, eax
mov ecx, eax
shr edx, 018h
mov byte ptr [esp + 0Ch], dl
mov edx, eax
mov byte ptr [esp + 0Fh], al
lea eax, [esp + 0Ch]
push 4
push eax
shr ecx, 010h
shr edx, 8
push esi
mov byte ptr [esp + 019h], cl
mov byte ptr [esp + 01Ah], dl
call near ptr sub_7d2be0
add esp, 0Ch
pop esi
pop ecx
ret
db 090h,090h
.text ends
end
