.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5ebcb0:near
extern sub_5ec740:near
public sub_5ec850
public loc_5ec863
public loc_5ec88e
public loc_5ec89e
public loc_5ec8b1
public loc_5ec8c4
public loc_5ec8d7
public loc_5ec8ea
public loc_5ec8fd
public loc_5ec910
public loc_5ec923
public loc_5ec939
public loc_5ec94f
public loc_5ec958
.text segment byte public use32 'CODE'
sub_5ec850:
push esi
push edi
mov edi, dword ptr [esp + 010h]
test edi, edi
mov esi, ecx
jne short loc_5ec863
pop edi
xor al, al
pop esi
ret 8
loc_5ec863:
push ebx
mov ebx, dword ptr [esp + 010h]
push ebx
mov ecx, esi
call near ptr sub_5ebcb0
test al, al
db 0Fh,084h,0D7h,00h,00h,00h ; je 0x5ec94f
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax]
cmp eax, 9
db 0Fh,087h,0C8h,00h,00h,00h ; ja 0x5ec94f
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x5ec958]
dd offset loc_5ec958
loc_5ec88e:
push esi
push edi
push ebx
mov ecx, esi
call near ptr sub_5ec740
pop ebx
pop edi
pop esi
ret 8
loc_5ec89e:
lea ecx, [esi + 010h]
push ecx
push edi
push ebx
mov ecx, esi
call near ptr sub_5ec740
pop ebx
pop edi
pop esi
ret 8
loc_5ec8b1:
lea edx, [esi + 020h]
push edx
push edi
push ebx
mov ecx, esi
call near ptr sub_5ec740
pop ebx
pop edi
pop esi
ret 8
loc_5ec8c4:
lea eax, [esi + 030h]
push eax
push edi
push ebx
mov ecx, esi
call near ptr sub_5ec740
pop ebx
pop edi
pop esi
ret 8
loc_5ec8d7:
lea ecx, [esi + 040h]
push ecx
push edi
push ebx
mov ecx, esi
call near ptr sub_5ec740
pop ebx
pop edi
pop esi
ret 8
loc_5ec8ea:
lea edx, [esi + 050h]
push edx
push edi
push ebx
mov ecx, esi
call near ptr sub_5ec740
pop ebx
pop edi
pop esi
ret 8
loc_5ec8fd:
lea eax, [esi + 060h]
push eax
push edi
push ebx
mov ecx, esi
call near ptr sub_5ec740
pop ebx
pop edi
pop esi
ret 8
loc_5ec910:
lea ecx, [esi + 070h]
push ecx
push edi
push ebx
mov ecx, esi
call near ptr sub_5ec740
pop ebx
pop edi
pop esi
ret 8
loc_5ec923:
lea edx, [esi + 080h]
push edx
push edi
push ebx
mov ecx, esi
call near ptr sub_5ec740
pop ebx
pop edi
pop esi
ret 8
loc_5ec939:
lea eax, [esi + 090h]
push eax
push edi
push ebx
mov ecx, esi
call near ptr sub_5ec740
pop ebx
pop edi
pop esi
ret 8
loc_5ec94f:
pop ebx
pop edi
xor al, al
pop esi
ret 8
nop
loc_5ec958:
dd offset loc_5ec89e
dd offset loc_5ec88e
dd offset loc_5ec8b1
dd offset loc_5ec8c4
dd offset loc_5ec8d7
dd offset loc_5ec8ea
dd offset loc_5ec8fd
dd offset loc_5ec910
dd offset loc_5ec923
dd offset loc_5ec939
.text ends
end
