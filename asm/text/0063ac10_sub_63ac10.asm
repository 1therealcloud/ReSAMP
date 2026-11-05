.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK4CPed8IsPlayerEv:near
extern sub_64edd0:near
extern sub_64ee50:near
public sub_63ac10
public loc_63ac30
public loc_63ac68
public loc_63ac72
.text segment byte public use32 'CODE'
sub_63ac10:
push ecx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
mov al, byte ptr [eax + 03D0h]
test al, al
push edi
jbe short loc_63ac30
movzx ecx, al
mov dword ptr [esp + 8], ecx
fild dword ptr [esp + 8]
fstp dword ptr [esi + 048h]
loc_63ac30:
mov edi, dword ptr [esp + 010h]
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_63ac68
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esi + 0Ch]
push edx
push eax
call near ptr sub_64edd0
add esp, 8
test al, al
je short loc_63ac68
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [esi + 0Ch]
push edi
push ecx
push edx
call near ptr sub_64ee50
add esp, 0Ch
test al, al
je short loc_63ac72
loc_63ac68:
mov eax, dword ptr [esi + 0Ch]
mov byte ptr [eax + 03D0h], 0
loc_63ac72:
pop edi
pop esi
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
