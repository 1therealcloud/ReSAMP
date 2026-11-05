.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aIend:byte
extern sub_7d2be0:near
extern sub_7d2e10:near
extern sub_7d2e30:near
public sub_7db100
.text segment byte public use32 'CODE'
sub_7db100:
push ecx
xor al, al
push esi
mov esi, dword ptr [esp + 0Ch]
mov byte ptr [esp + 4], al
mov byte ptr [esp + 5], al
mov byte ptr [esp + 6], al
mov byte ptr [esp + 7], al
lea eax, [esp + 4]
push 4
push eax
push esi
call near ptr sub_7d2be0
push 4
push offset aIend
push esi
call near ptr sub_7d2be0
push esi
call near ptr sub_7d2e10
push 4
push offset aIend
push esi
call near ptr sub_7d2e30
mov eax, dword ptr [esi + 0110h]
push 4
mov ecx, eax
mov edx, eax
shr ecx, 018h
shr edx, 010h
mov byte ptr [esp + 038h], cl
mov byte ptr [esp + 039h], dl
mov ecx, eax
lea edx, [esp + 038h]
shr ecx, 8
push edx
push esi
mov byte ptr [esp + 042h], cl
mov byte ptr [esp + 043h], al
call near ptr sub_7d2be0
mov eax, dword ptr [esi + 068h]
add esp, 034h
or al, 010h
mov dword ptr [esi + 068h], eax
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
