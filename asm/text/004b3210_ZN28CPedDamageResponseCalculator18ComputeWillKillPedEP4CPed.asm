.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN28CPedDamageResponseCalculator21ComputeWillForceDeathEP4CPedR18CPedDamageResponse:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZNK4CPed8IsPlayerEv:near
extern fOne:byte
extern unk_85862c:byte
extern unk_858c80:byte
extern unk_96916d:byte
extern unk_969173:byte
public _ZN28CPedDamageResponseCalculator18ComputeWillKillPedEP4CPedR18CPedDamageResponseb
public loc_4b3238
public loc_4b3270
public loc_4b3279
public loc_4b32b0
public loc_4b32cc
public loc_4b32e8
public loc_4b3349
public loc_4b336e
public loc_4b338a
public loc_4b339b
public loc_4b339c
.text segment byte public use32 'CODE'
_ZN28CPedDamageResponseCalculator18ComputeWillKillPedEP4CPedR18CPedDamageResponseb:
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 010h]
mov ebp, ecx
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
xor ebx, ebx
test al, al
je short loc_4b3238
cmp byte ptr ds:[unk_96916d], bl
je short loc_4b3238
cmp dword ptr [ebp + 0Ch], 02Fh
jl near ptr loc_4b339c
loc_4b3238:
mov eax, dword ptr [esi + 0540h]
push edi
mov edi, dword ptr [esp + 018h]
push edi
push esi
mov ecx, ebp
mov dword ptr [esp + 01Ch], eax
call near ptr _ZN28CPedDamageResponseCalculator21ComputeWillForceDeathEP4CPedR18CPedDamageResponse
mov byte ptr [edi + 9], al
cmp byte ptr ds:[unk_969173], bl
mov ecx, 1
je short loc_4b3279
mov eax, dword ptr [ebp + 0Ch]
cmp eax, ebx
je short loc_4b3270
cmp eax, ecx
je short loc_4b3270
cmp eax, 02Eh
jne short loc_4b3279
loc_4b3270:
mov edx, dword ptr [esi + 0540h]
mov dword ptr [ebp + 4], edx
loc_4b3279:
cmp byte ptr [edi + 9], bl
jne near ptr loc_4b338a
cmp dword ptr [ebp + 0Ch], 036h
jne short loc_4b32e8
cmp byte ptr [ebp + 010h], bl
je short loc_4b32e8
mov byte ptr [edi + 8], bl
fld dword ptr [esi + 0540h]
fsub dword ptr [ebp + 4]
fld dword ptr ds:[unk_858c80]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_4b32b0
fstp st(0)
fld dword ptr ds:[unk_858c80]
loc_4b32b0:
mov al, byte ptr [esp + 01Ch]
fst dword ptr [esi + 0540h]
db 03Ah,0C3h ; cmp al, bl
fld dword ptr [esp + 014h]
fsub st(0), st(1)
fstp dword ptr [edi]
fstp st(0)
je near ptr loc_4b339b
loc_4b32cc:
push ebx
push ebx
push ebx
push 03F800000h
push ebx
push 0159h
mov ecx, esi
call near ptr _ZN4CPed3SayEtjfhhh
pop edi
pop esi
pop ebp
pop ebx
ret 0Ch
loc_4b32e8:
fld dword ptr [esi + 0540h]
fsub dword ptr [ebp + 4]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 1
jne near ptr loc_4b338a
cmp byte ptr [esp + 01Ch], bl
mov byte ptr [edi + 8], bl
mov ecx, dword ptr [ebp + 4]
mov dword ptr [edi], ecx
fld dword ptr [esi + 0540h]
fsub dword ptr [ebp + 4]
fstp dword ptr [esp + 014h]
mov edx, dword ptr [esp + 014h]
mov dword ptr [esi + 0540h], edx
je short loc_4b339b
cmp dword ptr [ebp + 0Ch], 035h
jne short loc_4b3349
push ebx
push ebx
push ebx
push 03F800000h
push ebx
push 0165h
mov ecx, esi
call near ptr _ZN4CPed3SayEtjfhhh
pop edi
pop esi
pop ebp
pop ebx
ret 0Ch
loc_4b3349:
fld dword ptr [ebp + 4]
fcomp dword ptr ds:[unk_858c80]
fnstsw ax
test ah, 5
jp short loc_4b336e
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_85862c]
fnstsw ax
test ah, 041h
je near ptr loc_4b32cc
loc_4b336e:
push ebx
push ebx
push ebx
push 03F800000h
push ebx
push 0158h
mov ecx, esi
call near ptr _ZN4CPed3SayEtjfhhh
pop edi
pop esi
pop ebp
pop ebx
ret 0Ch
loc_4b338a:
mov byte ptr [edi + 8], cl
mov eax, dword ptr [esi + 0540h]
mov dword ptr [edi], eax
mov dword ptr [esi + 0540h], ebx
loc_4b339b:
pop edi
loc_4b339c:
pop esi
pop ebp
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
