.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed3SayEtjfhhh:near
extern _ZNK4CPed8IsPlayerEv:near
extern sub_640f30:near
public CTask_86E7FC__m20
public loc_6440ca
public loc_64414f
public loc_644189
public loc_6441b2
public loc_6441c8
public loc_644203
.text segment byte public use32 'CODE'
CTask_86E7FC__m20:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne short loc_6440ca
push 0
push 0516h
call near ptr sub_640f30
pop esi
ret 4
loc_6440ca:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push ebx
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 02D6h
jg near ptr loc_6441c8
je near ptr loc_644189
cmp eax, 0CAh
je near ptr loc_6441b2
cmp eax, 02BDh
jne near ptr loc_644203
mov ebx, dword ptr [esp + 010h]
mov eax, dword ptr [ebx + 058Ch]
test eax, eax
je near ptr loc_6441b2
mov eax, dword ptr [ebx + 046Ch]
test ah, 1
je near ptr loc_6441b2
push edi
push 033Bh
mov ecx, esi
call near ptr sub_640f30
mov edi, eax
cmp dword ptr [ebx + 0598h], 014h
jne short loc_64414f
push 0
push 0
push 0
push 03F800000h
push 0
push 092h
mov ecx, ebx
call near ptr _ZN4CPed3SayEtjfhhh
loc_64414f:
mov ecx, dword ptr [esi + 01Ch]
test ecx, ecx
je near ptr loc_644203
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_644203
mov ecx, dword ptr [esi + 01Ch]
push 0
push 0
push 0
push 03F800000h
push 0
push 091h
call near ptr _ZN4CPed3SayEtjfhhh
mov eax, edi
pop edi
pop ebx
pop esi
ret 4
loc_644189:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_6441b2
mov ecx, dword ptr [eax + 058Ch]
mov byte ptr [ecx + 03BAh], 1
mov edx, dword ptr [eax + 058Ch]
mov byte ptr [edx + 03D0h], 0Ah
loc_6441b2:
push 0
push 0516h
mov ecx, esi
call near ptr sub_640f30
mov edi, eax
pop edi
pop ebx
pop esi
ret 4
loc_6441c8:
cmp eax, 033Bh
jne short loc_644203
push 0
push 02D6h
mov ecx, esi
call near ptr sub_640f30
mov edi, eax
mov eax, dword ptr [esp + 010h]
cmp dword ptr [eax + 0598h], 014h
jne short loc_644203
mov ecx, dword ptr [eax + 058Ch]
or byte ptr [ecx + 042Eh], 8
or dword ptr [eax + 0478h], 0800h
loc_644203:
mov eax, edi
pop edi
pop ebx
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
