.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern sub_5448b0:near
extern unk_859f80:byte
public sub_6d1280
public loc_6d1292
public loc_6d12c4
public loc_6d12cb
public loc_6d12fb
public loc_6d1331
.text segment byte public use32 'CODE'
sub_6d1280:
push esi
mov esi, ecx
test byte ptr [esi + 042Ah], 020h
jne short loc_6d1292
xor al, al
pop esi
ret 0Ch
loc_6d1292:
test byte ptr [esi + 036h], 0F8h
push edi
mov edi, dword ptr [esp + 0Ch]
je short loc_6d12cb
test dword ptr [esi + 040h], 0400000h
je short loc_6d12cb
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp edi, eax
je short loc_6d12cb
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp edi, eax
je short loc_6d12cb
loc_6d12c4:
pop edi
xor al, al
pop esi
ret 0Ch
loc_6d12cb:
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je short loc_6d12fb
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp edi, eax
jne short loc_6d12fb
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 0FCh]
add esp, 4
cmp ecx, esi
je short loc_6d12c4
loc_6d12fb:
mov edi, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 010h]
push edi
push eax
mov ecx, esi
mov byte ptr [edi], 0
call near ptr sub_5448b0
test al, al
je short loc_6d12c4
cmp byte ptr [edi], 0
je short loc_6d1331
test byte ptr [esi + 036h], 0F8h
jne short loc_6d1331
fld dword ptr [esi + 04C0h]
fcomp dword ptr ds:[unk_859f80]
fnstsw ax
test ah, 5
jnp short loc_6d12c4
loc_6d1331:
pop edi
mov al, 1
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
