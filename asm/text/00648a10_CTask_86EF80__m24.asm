.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN17CAEPedAudioEntity13AddAudioEventEiffP9CPhysicalhij:near
extern sub_4f5ba0:near
extern sub_5dfd90:near
extern sub_648710:near
public CTask_86EF80__m24
public loc_648a3d
public loc_648a4c
public loc_648a9d
public loc_648aaf
public loc_648acf
public loc_648aea
public loc_648b02
public loc_648b15
public loc_648b26
public loc_648b31
public loc_648b44
public loc_648b54
.text segment byte public use32 'CODE'
CTask_86EF80__m24:
push esi
push edi
push 0
mov edi, ecx
call near ptr _Z13FindPlayerPedi
mov esi, dword ptr [esp + 010h]
add esp, 4
cmp esi, eax
mov eax, dword ptr [esi + 058Ch]
jne short loc_648a3d
test eax, eax
je short loc_648a4c
lea ecx, [eax + 0138h]
call near ptr sub_4f5ba0
jmp short loc_648a4c
loc_648a3d:
cmp dword ptr [eax + 0460h], esi
jne short loc_648a4c
mov ecx, esi
call near ptr sub_5dfd90
loc_648a4c:
mov eax, dword ptr [esi + 058Ch]
test eax, eax
je short loc_648aaf
mov ecx, dword ptr [eax + 0384h]
movzx edx, byte ptr [ecx + 0DEh]
add edx, 058h
cmp edx, 067h
je short loc_648a9d
test eax, eax
je short loc_648aaf
movzx edx, byte ptr [ecx + 0DEh]
add edx, 058h
cmp edx, 070h
je short loc_648a9d
test eax, eax
je short loc_648aaf
cmp dword ptr [edi + 010h], 8
jne short loc_648aaf
mov ecx, dword ptr [eax + 0384h]
movzx edx, byte ptr [ecx + 0DEh]
add edx, 058h
cmp edx, 068h
jne short loc_648aaf
loc_648a9d:
push esi
push 02C0h
mov ecx, edi
call near ptr sub_648710
pop edi
pop esi
ret 4
loc_648aaf:
mov eax, dword ptr [eax + 0384h]
movzx eax, byte ptr [eax + 0DEh]
cmp eax, 01Ch
db 077h,070h ; ja 0x648b31
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x648b54]
dd offset loc_648b54
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x648b44]
dd offset loc_648b44
loc_648acf:
mov eax, dword ptr [edi + 010h]
cmp eax, 0Ah
jne short loc_648aea
push 0
push 0
push 0
push 0
push 03F800000h
push 0
push 045h
jmp short loc_648b26
loc_648aea:
cmp eax, 8
jne short loc_648b31
push 0
push 0
push 0
push 0
push 03F800000h
push 0
push 046h
jmp short loc_648b26
loc_648b02:
push 0
push 0
push 0
push 0
push 03F800000h
push 0
push 047h
jmp short loc_648b26
loc_648b15:
push 0
push 0
push 0
push 0
push 03F800000h
push 0
push 049h
loc_648b26:
lea ecx, [esi + 0138h]
call near ptr _ZN17CAEPedAudioEntity13AddAudioEventEiffP9CPhysicalhij
loc_648b31:
push esi
push 0337h
mov ecx, edi
call near ptr sub_648710
pop edi
pop esi
ret 4
nop
loc_648b44:
dd offset loc_648acf
dd offset loc_648b02
dd offset loc_648b15
dd offset loc_648b31
loc_648b54:
db 00h,01h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,00h,00h,03h
db 03h,02h,00h,00h,03h,03h,00h,00h,03h,03h,03h,03h,00h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
