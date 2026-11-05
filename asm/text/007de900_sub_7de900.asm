.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aIdat:byte
extern aZlibError:byte
extern sub_7d0960:near
extern sub_7d2be0:near
extern sub_7d2e10:near
extern sub_7d2e30:near
extern sub_7d34f0:near
extern sub_7dd7b0:near
extern sub_7dfa90:near
public sub_7de900
public loc_7de918
public loc_7de937
public loc_7de93c
public loc_7de945
public loc_7de9c9
public loc_7dea1e
public loc_7dea45
public loc_7dea76
.text segment byte public use32 'CODE'
sub_7de900:
mov eax, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
push ebx
push edi
mov ecx, dword ptr [esi + 0104h]
mov dword ptr [esi + 074h], eax
inc ecx
mov dword ptr [esi + 078h], ecx
loc_7de918:
lea eax, [esi + 074h]
push 0
push eax
call near ptr sub_7dfa90
add esp, 8
test eax, eax
je short loc_7de945
mov eax, dword ptr [esi + 08Ch]
test eax, eax
je short loc_7de937
push eax
jmp short loc_7de93c
loc_7de937:
push offset aZlibError
loc_7de93c:
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7de945:
mov eax, dword ptr [esi + 084h]
test eax, eax
jne near ptr loc_7dea1e
mov ebx, dword ptr [esi + 0B0h]
mov edi, dword ptr [esi + 0ACh]
mov edx, ebx
mov eax, ebx
shr edx, 018h
mov byte ptr [esp + 010h], dl
mov ecx, ebx
lea edx, [esp + 010h]
push 4
shr eax, 010h
shr ecx, 8
push edx
push esi
mov byte ptr [esp + 01Dh], al
mov byte ptr [esp + 01Eh], cl
mov byte ptr [esp + 01Fh], bl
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
add esp, 028h
test edi, edi
je short loc_7de9c9
test ebx, ebx
jbe short loc_7de9c9
push ebx
push edi
push esi
call near ptr sub_7d2e30
push ebx
push edi
push esi
call near ptr sub_7d2be0
add esp, 018h
loc_7de9c9:
mov eax, dword ptr [esi + 0110h]
push 4
mov ecx, eax
mov edx, eax
shr ecx, 018h
shr edx, 010h
mov byte ptr [esp + 018h], cl
mov byte ptr [esp + 019h], dl
mov ecx, eax
lea edx, [esp + 018h]
shr ecx, 8
push edx
push esi
mov byte ptr [esp + 022h], cl
mov byte ptr [esp + 023h], al
call near ptr sub_7d2be0
mov eax, dword ptr [esi + 068h]
mov ecx, dword ptr [esi + 0B0h]
add esp, 0Ch
or al, 4
mov dword ptr [esi + 068h], eax
mov eax, dword ptr [esi + 0ACh]
mov dword ptr [esi + 080h], eax
mov dword ptr [esi + 084h], ecx
loc_7dea1e:
mov eax, dword ptr [esi + 078h]
test eax, eax
jne near ptr loc_7de918
mov eax, dword ptr [esi + 0E8h]
test eax, eax
je short loc_7dea45
mov edx, dword ptr [esi + 0ECh]
mov dword ptr [esi + 0ECh], eax
mov dword ptr [esi + 0E8h], edx
loc_7dea45:
push esi
call near ptr sub_7dd7b0
mov edi, dword ptr [esi + 0154h]
mov eax, dword ptr [esi + 0150h]
add esp, 4
inc edi
mov dword ptr [esi + 0154h], edi
mov ecx, edi
pop edi
pop ebx
test eax, eax
jbe short loc_7dea76
cmp ecx, eax
jb short loc_7dea76
push esi
call near ptr sub_7d0960
add esp, 4
loc_7dea76:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
