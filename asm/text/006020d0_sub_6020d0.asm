.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih:near
extern _ZN16IKChainManager_c9IsLookingEP4CPed:near
extern _ZN6CWorld18FindObjectsInRangeERK7CVectorfbPssPP7CEntitybbbbb:near
extern _ZN7CEntity13GetIsOnScreenEv:near
extern __chkstk:near
extern aInterestingent:byte
extern dummy_6020A0:near
extern g_ikChainMan:byte
extern random:near
public sub_6020d0
public loc_602100
public loc_602118
public loc_602169
public loc_60216c
public loc_6021a5
public loc_6021ba
public loc_60222d
public loc_60222f
.text segment byte public use32 'CODE'
sub_6020d0:
mov eax, 0101Ch
call near ptr __chkstk
push ebp
mov ebp, ecx
mov edx, dword ptr [ebp]
test dword ptr [edx + 0474h], 0400000h
jne near ptr loc_60222f
push ebx
xor eax, eax
lea ecx, [ebp + 0288h]
push esi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_602100:
cmp dword ptr [ecx], 0
jne short loc_602118
inc eax
add ecx, 4
cmp eax, 3
jl short loc_602100
pop esi
pop ebx
pop ebp
add esp, 0101Ch
ret
loc_602118:
push edx
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c9IsLookingEP4CPed
test al, al
jne near ptr loc_60222d
mov ecx, dword ptr [ebp]
call near ptr _ZN7CEntity13GetIsOnScreenEv
test al, al
je near ptr loc_60222d
push 064h
push 0
call near ptr random
add esp, 8
cmp eax, 032h
jne near ptr loc_60222d
mov eax, dword ptr [ebp]
mov dword ptr [esp + 0Ch], 0FFFFFFFFh
mov ecx, dword ptr [eax + 014h]
xor ebx, ebx
test ecx, ecx
je short loc_602169
lea eax, [ecx + 030h]
jmp short loc_60216c
loc_602169:
add eax, 4
loc_60216c:
push 0
push 1
push 1
push 1
push 0
lea ecx, [esp + 03Ch]
push ecx
push 0400h
lea edx, [esp + 028h]
push edx
push 0
push 041700000h
push eax
call near ptr _ZN6CWorld18FindObjectsInRangeERK7CVectorfbPssPP7CEntitybbbbb
movsx eax, word ptr [esp + 038h]
add esp, 02Ch
xor esi, esi
test eax, eax
jle near ptr loc_60222d
push edi
loc_6021a5:
mov edi, dword ptr [esp + esi*4 + 02Ch]
push edi
mov ecx, ebp
call near ptr dummy_6020A0
test al, al
je short loc_6021ba
mov dword ptr [esp + ebx*4 + 020h], edi
inc ebx
loc_6021ba:
movsx eax, word ptr [esp + 010h]
inc esi
cmp esi, eax
jl short loc_6021a5
test ebx, ebx
pop edi
je short loc_60222d
push ebx
push 0
call near ptr random
push 01388h
push 0BB8h
mov esi, eax
call near ptr random
mov edx, dword ptr [esp + esi*4 + 02Ch]
add esp, 010h
push 0
push 3
push 01F4h
push 03E800000h
push 0
lea ecx, [esp + 024h]
push ecx
push -1
push eax
mov eax, dword ptr [ebp]
push edx
push eax
push offset aInterestingent
mov ecx, offset g_ikChainMan
mov dword ptr [esp + 03Ch], 0
mov dword ptr [esp + 040h], 0
mov dword ptr [esp + 044h], 0
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
loc_60222d:
pop esi
pop ebx
loc_60222f:
pop ebp
add esp, 0101Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
