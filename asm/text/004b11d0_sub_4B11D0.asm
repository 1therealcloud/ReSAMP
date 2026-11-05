.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager13GetActiveTaskEv:near
extern _ZNK4CPed7IsAliveEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern dummy_4B8CA0:near
extern sub_4b8cc0:near
public _sub_4B11D0
public loc_4b1230
public loc_4b1259
public loc_4b1279
public loc_4b1280
.text segment byte public use32 'CODE'
_sub_4B11D0:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, ecx
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_4b1279
mov ecx, esi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je near ptr loc_4b1279
mov eax, dword ptr [esi + 0FCh]
test eax, eax
jne short loc_4b1279
cmp word ptr [edi + 0Eh], 1
je short loc_4b1279
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 034h]
call near ptr sub_4b8cc0
cmp eax, 6
jne short loc_4b1230
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 038h]
call near ptr dummy_4B8CA0
mov eax, dword ptr [eax + 014h]
cmp eax, dword ptr [edi + 014h]
je short loc_4b1279
loc_4b1230:
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 034h]
call near ptr sub_4b8cc0
cmp eax, 6
jne short loc_4b1259
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 038h]
call near ptr dummy_4B8CA0
mov ecx, dword ptr [eax + 014h]
cmp ecx, dword ptr [edi + 014h]
je short loc_4b1279
loc_4b1259:
mov esi, dword ptr [esi + 047Ch]
lea ecx, [esi + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
test eax, eax
je short loc_4b1280
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0259h
jne short loc_4b1280
loc_4b1279:
pop edi
xor al, al
pop esi
ret 4
loc_4b1280:
pop edi
mov al, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
