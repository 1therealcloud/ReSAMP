.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld11ms_aSectorsE:byte
extern _ZN6CWorld15ms_aLodPtrListsE:byte
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
public _ZN6CWorld14ClearScanCodesEv
public loc_563478
public loc_563480
public loc_56348d
public loc_563494
public loc_5634a1
public loc_5634b1
public loc_5634b7
public loc_5634c4
public loc_5634d0
public loc_5634dd
public loc_5634e4
public loc_5634f1
.text segment byte public use32 'CODE'
_ZN6CWorld14ClearScanCodesEv:
mov ecx, offset _ZN6CWorld11ms_aSectorsE
xor edx, edx
push esi
loc_563478:
mov eax, dword ptr [ecx]
cmp eax, edx
je short loc_56348d
mov edi, edi
loc_563480:
mov esi, dword ptr [eax]
mov word ptr [esi + 02Ch], dx
mov eax, dword ptr [eax + 4]
cmp eax, edx
jne short loc_563480
loc_56348d:
mov eax, dword ptr [ecx + 4]
cmp eax, edx
je short loc_5634a1
loc_563494:
mov esi, dword ptr [eax]
mov word ptr [esi + 02Ch], dx
mov eax, dword ptr [eax + 4]
cmp eax, edx
jne short loc_563494
loc_5634a1:
add ecx, 8
cmp ecx, offset _ZN6CWorld17ms_aRepeatSectorsE
jl short loc_563478
mov ecx, offset _ZN6CWorld17ms_aRepeatSectorsE
loc_5634b1:
mov eax, dword ptr [ecx]
cmp eax, edx
je short loc_5634c4
loc_5634b7:
mov esi, dword ptr [eax]
mov word ptr [esi + 02Ch], dx
mov eax, dword ptr [eax + 4]
cmp eax, edx
jne short loc_5634b7
loc_5634c4:
mov eax, dword ptr [ecx + 4]
cmp eax, edx
je short loc_5634dd
jmp short loc_5634d0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5634d0:
mov esi, dword ptr [eax]
mov word ptr [esi + 02Ch], dx
mov eax, dword ptr [eax + 4]
cmp eax, edx
jne short loc_5634d0
loc_5634dd:
mov eax, dword ptr [ecx + 8]
cmp eax, edx
je short loc_5634f1
loc_5634e4:
mov esi, dword ptr [eax]
mov word ptr [esi + 02Ch], dx
mov eax, dword ptr [eax + 4]
cmp eax, edx
jne short loc_5634e4
loc_5634f1:
add ecx, 0Ch
cmp ecx, offset _ZN6CWorld15ms_aLodPtrListsE
jl short loc_5634b1
pop esi
ret
db 090h,090h
.text ends
end
