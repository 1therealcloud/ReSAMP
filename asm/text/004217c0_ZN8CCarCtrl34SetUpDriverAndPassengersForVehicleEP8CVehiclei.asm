.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo10IsCarModelEi:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN12CAnimManager22GetAnimationBlockIndexEPKc:near
extern _ZN4CPed21GiveObjectToPedToHoldEih:near
extern _ZN8CVehicle11SetUpDriverEibb:near
extern _ZN8CVehicle14SetupPassengerEiibb:near
extern _miCjCiggy:byte
extern _rand:near
extern nullsub_42:near
extern unk_858c48:byte
extern unk_858c7c:byte
extern unk_858ee0:byte
public _ZN8CCarCtrl34SetUpDriverAndPassengersForVehicleEP8CVehicleiibbi
public loc_421809
public loc_42181a
public loc_421828
public loc_42184f
public loc_421851
public loc_42185e
public loc_421860
public loc_42189a
public loc_4218a0
public loc_4218e9
public loc_4218ee
.text segment byte public use32 'CODE'
_ZN8CCarCtrl34SetUpDriverAndPassengersForVehicleEP8CVehicleiibbi:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 010h]
push ebx
mov ebx, dword ptr [esp + 0Ch]
push ebp
push esi
mov esi, dword ptr [esp + 010h]
push edi
push eax
push ecx
push ebx
mov ecx, esi
call near ptr _ZN8CVehicle11SetUpDriverEibb
cmp ebx, 0Eh
jl short loc_421809
cmp ebx, 017h
jg short loc_421809
call near ptr _rand
cmp eax, 03FFFh
jge short loc_421809
movzx edx, word ptr ds:[_miCjCiggy]
mov ecx, dword ptr [esi + 0460h]
push 1
push edx
call near ptr _ZN4CPed21GiveObjectToPedToHoldEih
loc_421809:
movzx eax, byte ptr [esi + 0488h]
mov edi, dword ptr [esp + 028h]
cmp eax, edi
jge short loc_42181a
mov edi, eax
loc_42181a:
mov eax, dword ptr [esp + 01Ch]
cmp eax, edi
mov ebp, eax
jge short loc_42185e
mov esi, edi
sub esi, eax
loc_421828:
call near ptr _rand
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858c7c]
fcomp dword ptr ds:[unk_858c48]
fnstsw ax
test ah, 5
jp short loc_42184f
mov eax, 1
jmp short loc_421851
loc_42184f:
xor eax, eax
loc_421851:
add ebp, eax
dec esi
jne short loc_421828
cmp ebp, edi
mov esi, dword ptr [esp + 014h]
jl short loc_421860
loc_42185e:
mov ebp, edi
loc_421860:
movsx esi, word ptr [esi + 022h]
push esi
call near ptr _ZN10CModelInfo10IsCarModelEi
add esp, 4
test al, al
je short loc_42189a
push offset unk_858ee0
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
mov ecx, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edi, eax
mov eax, dword ptr [ecx]
add esp, 4
call dword ptr [eax + 038h]
cmp eax, edi
jne short loc_42189a
cmp ebp, 1
jl short loc_42189a
mov ebp, 1
loc_42189a:
xor edi, edi
test ebp, ebp
jle short loc_4218ee
loc_4218a0:
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 020h]
push ecx
mov ecx, dword ptr [esp + 018h]
push edx
push ebx
push edi
call near ptr _ZN8CVehicle14SetupPassengerEiibb
mov esi, eax
test esi, esi
je short loc_4218e9
mov ecx, esi
call near ptr nullsub_42
cmp ebx, 0Eh
jl short loc_4218e9
cmp ebx, 017h
jg short loc_4218e9
call near ptr _rand
cmp eax, 03FFFh
jge short loc_4218e9
movzx eax, word ptr ds:[_miCjCiggy]
push 1
push eax
mov ecx, esi
call near ptr _ZN4CPed21GiveObjectToPedToHoldEih
loc_4218e9:
inc edi
cmp edi, ebp
jl short loc_4218a0
loc_4218ee:
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
