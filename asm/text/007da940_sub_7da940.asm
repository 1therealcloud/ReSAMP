.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7d2be0:near
extern sub_7d2e10:near
extern sub_7d2e30:near
public sub_7da940
public loc_7da9b5
.text segment byte public use32 'CODE'
sub_7da940:
push ebx
mov ebx, dword ptr [esp + 014h]
mov eax, ebx
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
shr eax, 018h
mov byte ptr [esp + 01Ch], al
mov ecx, ebx
mov edx, ebx
lea eax, [esp + 01Ch]
push 4
push eax
shr ecx, 010h
shr edx, 8
push esi
mov byte ptr [esp + 029h], cl
mov byte ptr [esp + 02Ah], dl
mov byte ptr [esp + 02Bh], bl
call near ptr sub_7d2be0
mov edi, dword ptr [esp + 020h]
push 4
push edi
push esi
call near ptr sub_7d2be0
push esi
call near ptr sub_7d2e10
push 4
push edi
push esi
call near ptr sub_7d2e30
mov edi, dword ptr [esp + 040h]
add esp, 028h
test edi, edi
je short loc_7da9b5
test ebx, ebx
jbe short loc_7da9b5
push ebx
push edi
push esi
call near ptr sub_7d2e30
push ebx
push edi
push esi
call near ptr sub_7d2be0
add esp, 018h
loc_7da9b5:
mov eax, dword ptr [esi + 0110h]
push 4
mov ecx, eax
mov edx, eax
shr ecx, 018h
shr edx, 010h
mov byte ptr [esp + 020h], cl
mov byte ptr [esp + 021h], dl
mov ecx, eax
lea edx, [esp + 020h]
shr ecx, 8
push edx
push esi
mov byte ptr [esp + 02Ah], cl
mov byte ptr [esp + 02Bh], al
call near ptr sub_7d2be0
add esp, 0Ch
pop edi
pop esi
pop ebx
ret
db 090h,090h
.text ends
end
