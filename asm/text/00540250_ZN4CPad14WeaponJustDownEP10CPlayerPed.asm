.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPad__CircleJustDown:near
extern CPad__CrossJustDown:near
extern CPad__LeftShoulder1JustDown:near
extern CPad__RightShoulder1JustDown:near
extern _ZNK12CTaskManager21GetSimplestActiveTaskEv:near
extern _ZNK16CPedIntelligence13GetTaskUseGunEv:near
public _ZN4CPad14WeaponJustDownEP10CPlayerPed
public loc_540267
public loc_54026d
public loc_5402b6
public loc_5402c0
public loc_5402c2
public loc_5402ce
public loc_5402e1
public loc_5402fb
public loc_540303
public loc_54030e
public loc_54031b
public loc_540328
public loc_540330
.text segment byte public use32 'CODE'
_ZN4CPad14WeaponJustDownEP10CPlayerPed:
push edi
mov edi, ecx
cmp word ptr [edi + 010Eh], 0
jne short loc_540267
mov al, byte ptr [edi + 011Bh]
test al, al
je short loc_54026d
loc_540267:
xor al, al
pop edi
ret 4
loc_54026d:
push ebx
push esi
mov esi, dword ptr [esp + 010h]
xor bl, bl
test esi, esi
je short loc_5402c2
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
test eax, eax
jne short loc_5402c0
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
test eax, eax
je short loc_5402b6
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 03FEh
je short loc_5402c0
loc_5402b6:
mov eax, dword ptr [esi + 0FCh]
test eax, eax
je short loc_5402c2
loc_5402c0:
mov bl, 1
loc_5402c2:
mov al, byte ptr [edi + 011Ch]
test al, al
je short loc_5402ce
xor bl, bl
loc_5402ce:
movzx eax, word ptr [edi + 010Ah]
cmp eax, 3
db 077h,04Eh ; ja 0x540328
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x540330]
dd offset loc_540330
loc_5402e1:
mov ecx, edi
call near ptr CPad__CircleJustDown
test al, al
jne short loc_540303
test bl, bl
je short loc_5402fb
mov ecx, edi
call near ptr CPad__LeftShoulder1JustDown
test al, al
jne short loc_540303
loc_5402fb:
pop esi
pop ebx
xor eax, eax
pop edi
ret 4
loc_540303:
pop esi
pop ebx
mov eax, 1
pop edi
ret 4
loc_54030e:
mov ecx, edi
call near ptr CPad__CrossJustDown
pop esi
pop ebx
pop edi
ret 4
loc_54031b:
mov ecx, edi
call near ptr CPad__RightShoulder1JustDown
pop esi
pop ebx
pop edi
ret 4
loc_540328:
pop esi
pop ebx
xor al, al
pop edi
ret 4
loc_540330:
dd offset loc_5402e1
dd offset loc_5402e1
dd offset loc_54030e
dd offset loc_54031b
.text ends
end
