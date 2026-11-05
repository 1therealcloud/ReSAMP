.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern EmptyNodeAddress:byte
extern ThePaths:byte
extern _ZN8CCarCtrl21JoinCarWithRoadSystemEP8CVehicle:near
extern _ZN9CPathFind12DoPathSearchEh7CVector12CNodeAddressS0_PS1_PsiPffS2_fbS1_bb:near
extern _ZN9CPathFind18RemoveBadStartNodeE7CVectorP12CNodeAddressPs:near
extern sub_41b950:near
extern sub_42b470:near
public ?CCarCtrl__JoinCarWithRoadSystemGotoCoors
public loc_42f8a0
public loc_42f8a3
public loc_42f933
public loc_42f936
public loc_42f9a4
.text segment byte public use32 'CODE'
?CCarCtrl__JoinCarWithRoadSystemGotoCoors:
mov ecx, dword ptr [esp + 8]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 010h]
push edi
mov edx, ecx
mov edi, dword ptr [edx]
lea eax, [esi + 03ECh]
mov dword ptr [eax], edi
mov edi, dword ptr [edx + 4]
mov dword ptr [eax + 4], edi
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 8], edx
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_42f8a0
add eax, 030h
jmp short loc_42f8a3
loc_42f8a0:
lea eax, [esi + 4]
loc_42f8a3:
mov edx, dword ptr [esp + 020h]
cmp word ptr [esi + 022h], 021Bh
push edx
sete dl
mov ebx, dword ptr [ecx]
lea edi, [esi + 0418h]
lea ebp, [esi + 03F8h]
push edx
mov edx, dword ptr ds:[EmptyNodeAddress]
push edx
xor edx, edx
mov dl, byte ptr [esi + 03DBh]
shr dl, 6
and edx, 0FFFFFF01h
push edx
push 0497423FEh
push 0
push 0497423FEh
push 0
push 8
push edi
push ebp
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ebx
mov ebx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], ebx
mov dword ptr [edx + 8], ecx
mov edx, dword ptr ds:[EmptyNodeAddress]
push edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
xor ebx, ebx
push ebx
mov ecx, offset ThePaths
call near ptr _ZN9CPathFind12DoPathSearchEh7CVector12CNodeAddressS0_PS1_PsiPffS2_fbS1_bb
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
je short loc_42f933
add eax, 030h
jmp short loc_42f936
loc_42f933:
lea eax, [esi + 4]
loc_42f936:
mov edx, dword ptr [eax]
push edi
push ebp
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, offset ThePaths
call near ptr _ZN9CPathFind18RemoveBadStartNodeE7CVectorP12CNodeAddressPs
cmp word ptr [edi], 2
jl short loc_42f9a4
mov ecx, dword ptr [ebp]
lea edi, [esi + 0390h]
mov dword ptr [edi], ecx
mov ecx, edi
mov word ptr [esi + 0398h], 0FFFFh
call near ptr sub_41b950
mov edx, dword ptr [ebp]
mov ecx, edi
mov dword ptr [esi + 0394h], edx
call near ptr sub_41b950
push esi
call near ptr sub_42b470
add esp, 4
mov byte ptr [esi + 03B7h], bl
mov byte ptr [esi + 03B8h], bl
xor al, al
pop edi
pop esi
pop ebp
pop ebx
ret
loc_42f9a4:
push esi
call near ptr _ZN8CCarCtrl21JoinCarWithRoadSystemEP8CVehicle
add esp, 4
mov word ptr [edi], bx
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
