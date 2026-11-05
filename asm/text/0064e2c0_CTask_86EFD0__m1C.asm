.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern dummy_648E90:near
extern sub_64cce0:near
public CTask_86EFD0__m1C
public loc_64e2d2
public loc_64e2d9
public loc_64e2f3
public loc_64e33d
.text segment byte public use32 'CODE'
CTask_86EFD0__m1C:
push ecx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 010h]
test eax, eax
je short loc_64e2d2
mov al, byte ptr [esi + 8]
test al, al
je short loc_64e2d9
loc_64e2d2:
mov al, 1
pop esi
pop ecx
ret 4
loc_64e2d9:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne short loc_64e2f3
mov eax, dword ptr [esp + 0Ch]
push eax
mov ecx, esi
call near ptr sub_64cce0
xor al, al
pop esi
pop ecx
ret 4
loc_64e2f3:
push edi
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [edi + 046Ch]
test ah, 1
je short loc_64e33d
lea ecx, [esp + 010h]
push ecx
lea edx, [esp + 0Ch]
push edx
mov ecx, esi
call near ptr dummy_648E90
mov edx, dword ptr [esi + 0Ch]
fld dword ptr [edx + 020h]
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [ecx]
push ecx
fstp dword ptr [esp]
push edx
mov edx, dword ptr [esp + 010h]
push edx
mov edx, dword ptr [esi + 014h]
push edx
push edi
call dword ptr [eax + 070h]
pop edi
xor al, al
pop esi
pop ecx
ret 4
loc_64e33d:
pop edi
mov al, 1
pop esi
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
