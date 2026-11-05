.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
extern sub_6930f0:near
public sub_5e0360
public loc_5e03a8
public loc_5e03d4
public loc_5e03ec
public loc_5e03ed
.text segment byte public use32 'CODE'
sub_5e0360:
push edi
mov edi, ecx
mov eax, dword ptr [edi + 047Ch]
push 0133h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne short loc_5e03a8
mov eax, dword ptr [edi + 047Ch]
push 0134h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne short loc_5e03a8
mov eax, dword ptr [edi + 047Ch]
push 0135h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
je short loc_5e03ed
loc_5e03a8:
push esi
mov esi, dword ptr [eax + 8]
push 1
push edi
mov ecx, eax
call near ptr sub_6930f0
test esi, esi
je short loc_5e03ec
mov al, byte ptr [esp + 0Ch]
test al, al
je short loc_5e03ec
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 4
jne short loc_5e03d4
cmp byte ptr [esi + 013Ch], 2
je short loc_5e03ec
loc_5e03d4:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 020h]
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov eax, dword ptr [esi]
add esp, 4
push 1
mov ecx, esi
call dword ptr [eax]
loc_5e03ec:
pop esi
loc_5e03ed:
pop edi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
