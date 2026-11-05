.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern a1_0_12_0:byte
extern a1_1_3:byte
extern aApplicationUsesDep_0:byte
extern aUnknownZlibErr:byte
extern aZlibMemory:byte
extern aZlibVersion:byte
extern sub_7d2da0:near
extern sub_7d2e00:near
extern sub_7d34f0:near
extern sub_7d3510:near
extern sub_7da870:near
extern sub_7dea80:near
extern sub_7deb60:near
extern sub_7debd0:near
extern sub_7e13f0:near
public sub_7d3970
public loc_7d3987
public loc_7d3995
public loc_7d39aa
public loc_7d39d9
public loc_7d3a4a
public loc_7d3a51
public loc_7d3a58
public loc_7d3a5d
public loc_7d3a66
public loc_7d3a94
.text segment byte public use32 'CODE'
sub_7d3970:
mov edx, dword ptr [esp + 8]
sub esp, 040h
mov eax, offset a1_0_12_0
push ebx
push ebp
mov ebp, dword ptr [esp + 04Ch]
sub edx, eax
mov ebx, dword ptr [ebp]
loc_7d3987:
mov cl, byte ptr [eax]
cmp byte ptr [edx + eax*1], cl
jne short loc_7d3995
inc eax
test cl, cl
jne short loc_7d3987
jmp short loc_7d39aa
loc_7d3995:
push offset aApplicationUsesDep_0
push ebx
mov dword ptr [ebx + 044h], 0
call near ptr sub_7d3510
add esp, 8
loc_7d39aa:
mov eax, dword ptr [esp + 054h]
push esi
push edi
mov ecx, 010h
mov esi, ebx
lea edi, [esp + 010h]
cmp eax, 01F4h
rep movsd
jae short loc_7d39d9
push ebx
call near ptr sub_7deb60
push 1
call near ptr sub_7dea80
add esp, 8
mov dword ptr [ebp], eax
mov ebx, eax
loc_7d39d9:
mov ecx, 07Dh
xor eax, eax
mov edi, ebx
lea esi, [esp + 010h]
rep stosd
mov ecx, 010h
mov edi, ebx
push 02000h
push ebx
rep movsd
mov dword ptr [ebx + 0B0h], 02000h
call near ptr sub_7debd0
mov dword ptr [ebx + 0ACh], eax
push 038h
lea eax, [ebx + 074h]
push offset a1_1_3
push eax
mov dword ptr [ebx + 094h], offset sub_7d2da0
mov dword ptr [ebx + 098h], offset sub_7d2e00
mov dword ptr [ebx + 09Ch], ebx
call near ptr sub_7e13f0
add esp, 014h
add eax, 6
cmp eax, 6
pop edi
pop esi
db 077h,015h ; ja 0x7d3a58
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x7d3a94]
dd offset loc_7d3a94
loc_7d3a4a:
push offset aZlibMemory
jmp short loc_7d3a5d
loc_7d3a51:
push offset aZlibVersion
jmp short loc_7d3a5d
loc_7d3a58:
push offset aUnknownZlibErr
loc_7d3a5d:
push ebx
call near ptr sub_7d34f0
add esp, 8
loc_7d3a66:
mov ecx, dword ptr [ebx + 0ACh]
mov edx, dword ptr [ebx + 0B0h]
push 0
push 0
push ebx
mov dword ptr [ebx + 080h], ecx
mov dword ptr [ebx + 084h], edx
call near ptr sub_7da870
add esp, 0Ch
pop ebp
pop ebx
add esp, 040h
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_7d3a94:
dd offset loc_7d3a51
dd offset loc_7d3a58
dd offset loc_7d3a4a
dd offset loc_7d3a58
dd offset loc_7d3a4a
dd offset loc_7d3a58
dd offset loc_7d3a66
.text ends
end
