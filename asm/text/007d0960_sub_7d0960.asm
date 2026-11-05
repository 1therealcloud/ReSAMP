.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aZlibError:byte
extern sub_7d2c00:near
extern sub_7d34f0:near
extern sub_7db040:near
extern sub_7dfa90:near
public sub_7d0960
public loc_7d097d
public loc_7d0999
public loc_7d099e
public loc_7d09a7
public loc_7d09e2
public loc_7d0a1e
public loc_7d0a31
.text segment byte public use32 'CODE'
sub_7d0960:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 0E4h]
mov ecx, dword ptr [esi + 0D0h]
cmp eax, ecx
jae near ptr loc_7d0a31
push edi
lea edi, [esi + 074h]
loc_7d097d:
push 2
push edi
call near ptr sub_7dfa90
add esp, 8
test eax, eax
je short loc_7d09a7
mov eax, dword ptr [esi + 08Ch]
test eax, eax
je short loc_7d0999
push eax
jmp short loc_7d099e
loc_7d0999:
push offset aZlibError
loc_7d099e:
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7d09a7:
mov eax, dword ptr [esi + 084h]
test eax, eax
jne short loc_7d09e2
mov ecx, dword ptr [esi + 0B0h]
mov edx, dword ptr [esi + 0ACh]
push ecx
push edx
push esi
call near ptr sub_7db040
mov eax, dword ptr [esi + 0ACh]
mov ecx, dword ptr [esi + 0B0h]
add esp, 0Ch
mov dword ptr [esi + 080h], eax
mov dword ptr [esi + 084h], ecx
jmp short loc_7d097d
loc_7d09e2:
mov eax, dword ptr [esi + 0B0h]
mov ecx, dword ptr [esi + 084h]
cmp eax, ecx
pop edi
je short loc_7d0a1e
mov edx, dword ptr [esi + 0ACh]
sub eax, ecx
push eax
push edx
push esi
call near ptr sub_7db040
mov eax, dword ptr [esi + 0ACh]
mov ecx, dword ptr [esi + 0B0h]
add esp, 0Ch
mov dword ptr [esi + 080h], eax
mov dword ptr [esi + 084h], ecx
loc_7d0a1e:
push esi
mov dword ptr [esi + 0154h], 0
call near ptr sub_7d2c00
add esp, 4
loc_7d0a31:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
