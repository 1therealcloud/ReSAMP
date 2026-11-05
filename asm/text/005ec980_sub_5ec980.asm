.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5ebcb0:near
extern sub_5ec660:near
public sub_5ec980
public loc_5ec993
public loc_5ec9be
public loc_5ec9ce
public loc_5ec9e1
public loc_5ec9f4
public loc_5eca07
public loc_5eca1a
public loc_5eca2d
public loc_5eca40
public loc_5eca53
public loc_5eca69
public loc_5eca7f
public loc_5eca88
.text segment byte public use32 'CODE'
sub_5ec980:
push esi
push edi
mov edi, dword ptr [esp + 010h]
test edi, edi
mov esi, ecx
jne short loc_5ec993
pop edi
xor al, al
pop esi
ret 8
loc_5ec993:
push ebx
mov ebx, dword ptr [esp + 010h]
push ebx
mov ecx, esi
call near ptr sub_5ebcb0
test al, al
db 0Fh,084h,0D7h,00h,00h,00h ; je 0x5eca7f
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax]
cmp eax, 9
db 0Fh,087h,0C8h,00h,00h,00h ; ja 0x5eca7f
db 0FFh,024h,085h,088h,0CAh,05Eh,00h ; jmp dword ptr [eax*4 + 0x5eca88]
loc_5ec9be:
push esi
push edi
push ebx
mov ecx, esi
call near ptr sub_5ec660
pop ebx
pop edi
pop esi
ret 8
loc_5ec9ce:
lea ecx, [esi + 010h]
push ecx
push edi
push ebx
mov ecx, esi
call near ptr sub_5ec660
pop ebx
pop edi
pop esi
ret 8
loc_5ec9e1:
lea edx, [esi + 020h]
push edx
push edi
push ebx
mov ecx, esi
call near ptr sub_5ec660
pop ebx
pop edi
pop esi
ret 8
loc_5ec9f4:
lea eax, [esi + 030h]
push eax
push edi
push ebx
mov ecx, esi
call near ptr sub_5ec660
pop ebx
pop edi
pop esi
ret 8
loc_5eca07:
lea ecx, [esi + 040h]
push ecx
push edi
push ebx
mov ecx, esi
call near ptr sub_5ec660
pop ebx
pop edi
pop esi
ret 8
loc_5eca1a:
lea edx, [esi + 050h]
push edx
push edi
push ebx
mov ecx, esi
call near ptr sub_5ec660
pop ebx
pop edi
pop esi
ret 8
loc_5eca2d:
lea eax, [esi + 060h]
push eax
push edi
push ebx
mov ecx, esi
call near ptr sub_5ec660
pop ebx
pop edi
pop esi
ret 8
loc_5eca40:
lea ecx, [esi + 070h]
push ecx
push edi
push ebx
mov ecx, esi
call near ptr sub_5ec660
pop ebx
pop edi
pop esi
ret 8
loc_5eca53:
lea edx, [esi + 080h]
push edx
push edi
push ebx
mov ecx, esi
call near ptr sub_5ec660
pop ebx
pop edi
pop esi
ret 8
loc_5eca69:
lea eax, [esi + 090h]
push eax
push edi
push ebx
mov ecx, esi
call near ptr sub_5ec660
pop ebx
pop edi
pop esi
ret 8
loc_5eca7f:
pop ebx
pop edi
xor al, al
pop esi
ret 8
db 090h
loc_5eca88:
dd offset loc_5ec9ce
db 0BEh,0C9h,05Eh,00h,0E1h,0C9h,05Eh,00h,0F4h,0C9h,05Eh,00h,07h,0CAh,05Eh,00h
db 01Ah,0CAh,05Eh,00h,02Dh,0CAh,05Eh,00h,040h,0CAh,05Eh,00h,053h,0CAh,05Eh,00h
db 069h,0CAh,05Eh,00h
.text ends
end
