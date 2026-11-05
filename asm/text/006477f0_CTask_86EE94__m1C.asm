.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK8CVehicle8IsDriverEPK4CPed:near
extern sub_5e0820:near
extern sub_64e610:near
extern sub_64f1e0:near
public CTask_86EE94__m1C
public loc_647800
public loc_647829
public loc_647870
public loc_64787f
public loc_64788a
public loc_6478a3
.text segment byte public use32 'CODE'
CTask_86EE94__m1C:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
test ecx, ecx
jne short loc_647800
mov al, 1
pop esi
ret 4
loc_647800:
push ebx
mov ebx, dword ptr [esp + 0Ch]
push edi
push ebx
call near ptr _ZNK8CVehicle8IsDriverEPK4CPed
test al, al
mov eax, dword ptr [esi + 8]
je short loc_647829
mov ecx, dword ptr [esi + 0Ch]
push 1
push eax
push ecx
mov ecx, ebx
call near ptr sub_5e0820
pop edi
pop ebx
mov al, 1
pop esi
ret 4
loc_647829:
mov edx, dword ptr [esi + 0Ch]
push 0
push edx
push eax
call near ptr sub_64e610
mov ecx, dword ptr [esi + 8]
mov dl, byte ptr [ecx + 0487h]
add esp, 0Ch
db 084h,0D0h ; test al, dl
je short loc_64788a
mov eax, dword ptr [ecx + 0460h]
test eax, eax
jne short loc_6478a3
mov edx, dword ptr [esi + 0Ch]
push edx
push ecx
call near ptr sub_64f1e0
add esp, 8
xor ecx, ecx
test eax, eax
jle short loc_64788a
mov edi, dword ptr [esi + 8]
lea edx, [edi + 0464h]
jmp short loc_647870
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_647870:
cmp dword ptr [edx], 0
jne short loc_64787f
inc ecx
add edx, 4
cmp ecx, eax
jl short loc_647870
jmp short loc_64788a
loc_64787f:
mov eax, dword ptr [edi + ecx*4 + 0464h]
test eax, eax
jne short loc_6478a3
loc_64788a:
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esi + 0Ch]
push 1
push eax
push ecx
mov ecx, ebx
call near ptr sub_5e0820
pop edi
pop ebx
mov al, 1
pop esi
ret 4
loc_6478a3:
pop edi
pop ebx
xor al, al
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
