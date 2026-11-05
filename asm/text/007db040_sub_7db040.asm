.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aIdat:byte
extern sub_7d2be0:near
extern sub_7d2e10:near
extern sub_7d2e30:near
public sub_7db040
public loc_7db0b9
.text segment byte public use32 'CODE'
sub_7db040:
push ebx
mov ebx, dword ptr [esp + 010h]
mov eax, ebx
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
shr eax, 018h
mov byte ptr [esp + 018h], al
mov ecx, ebx
mov edx, ebx
lea eax, [esp + 018h]
push 4
push eax
shr ecx, 010h
shr edx, 8
push esi
mov byte ptr [esp + 025h], cl
mov byte ptr [esp + 026h], dl
mov byte ptr [esp + 027h], bl
call near ptr sub_7d2be0
push 4
push offset aIdat
push esi
call near ptr sub_7d2be0
push esi
call near ptr sub_7d2e10
push 4
push offset aIdat
push esi
call near ptr sub_7d2e30
mov edi, dword ptr [esp + 03Ch]
add esp, 028h
test edi, edi
je short loc_7db0b9
test ebx, ebx
jbe short loc_7db0b9
push ebx
push edi
push esi
call near ptr sub_7d2e30
push ebx
push edi
push esi
call near ptr sub_7d2be0
add esp, 018h
loc_7db0b9:
mov eax, dword ptr [esi + 0110h]
push 4
mov ecx, eax
mov edx, eax
shr ecx, 018h
shr edx, 010h
mov byte ptr [esp + 01Ch], cl
mov byte ptr [esp + 01Dh], dl
mov ecx, eax
lea edx, [esp + 01Ch]
shr ecx, 8
push edx
push esi
mov byte ptr [esp + 026h], cl
mov byte ptr [esp + 027h], al
call near ptr sub_7d2be0
mov eax, dword ptr [esi + 068h]
add esp, 0Ch
or al, 4
mov dword ptr [esi + 068h], eax
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
