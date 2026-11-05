.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern fZero:byte
extern unk_85862c:byte
extern unk_858a10:byte
public CTask_86F4C8__m18
public loc_658a5d
public loc_658a70
public loc_658a94
public loc_658a9b
.text segment byte public use32 'CODE'
CTask_86F4C8__m18:
cmp dword ptr [esp + 8], 2
push esi
sete al
test al, al
push edi
mov edi, ecx
jne near ptr loc_658a70
mov esi, dword ptr [esp + 014h]
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 4]
cmp eax, 0Ah
je near ptr loc_658a70
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 4]
cmp eax, 034h
je near ptr loc_658a70
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 4]
cmp eax, 03Ah
je short loc_658a70
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 4]
cmp eax, 042h
je short loc_658a70
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 4]
cmp eax, 040h
je short loc_658a70
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 4]
cmp eax, 029h
je short loc_658a70
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 4]
cmp eax, 049h
je short loc_658a70
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 4]
cmp eax, 9
mov ecx, dword ptr [esp + 0Ch]
jne short loc_658a5d
fld dword ptr [ecx + 0540h]
fcomp dword ptr ds:[unk_85862c]
fnstsw ax
test ah, 041h
jnp short loc_658a70
fld dword ptr [edi + 014h]
fsub dword ptr [ecx + 0540h]
fcomp dword ptr ds:[unk_858a10]
fnstsw ax
test ah, 1
je short loc_658a70
loc_658a5d:
fld dword ptr [ecx + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_658a9b
loc_658a70:
mov ecx, dword ptr [edi + 010h]
test ecx, ecx
je short loc_658a94
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov eax, dword ptr [edi + 010h]
mov dword ptr [eax + 01Ch], 0C47A0000h
mov dword ptr [edi + 010h], 0
loc_658a94:
pop edi
mov al, 1
pop esi
ret 0Ch
loc_658a9b:
pop edi
xor al, al
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
