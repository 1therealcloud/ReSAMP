.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern _ZNK16CPedIntelligence11GetTaskDuckEb:near
extern _ZNK16CPedIntelligence13GetTaskUseGunEv:near
extern dummy_6924B0:near
public ?makeAbortable@CTaskSimpleGunCtrl@@QAE_NPAVCPed@@IPAVCEvent@@@Z
public loc_61f566
public loc_61f56d
public loc_61f58a
public loc_61f5a2
public loc_61f5d5
.text segment byte public use32 'CODE'
?makeAbortable@CTaskSimpleGunCtrl@@QAE_NPAVCPed@@IPAVCEvent@@@Z:
push esi
push edi
mov edi, dword ptr [esp + 010h]
cmp edi, 1
jne short loc_61f56d
mov esi, dword ptr [esp + 014h]
test esi, esi
je short loc_61f56d
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 8]
cmp eax, 016h
jl short loc_61f566
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 4]
cmp eax, edi
jl short loc_61f56d
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 4]
cmp eax, 6
jg short loc_61f56d
loc_61f566:
pop edi
xor al, al
pop esi
ret 0Ch
loc_61f56d:
mov esi, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
test eax, eax
je short loc_61f5a2
cmp edi, 1
push ebx
mov bl, 0Ah
jne short loc_61f58a
mov bl, 2
loc_61f58a:
mov eax, dword ptr [esi + 047Ch]
push 0
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov byte ptr [eax + 038h], bl
mov byte ptr [eax + 0Bh], 0
pop ebx
loc_61f5a2:
test dword ptr [esi + 046Ch], 04000000h
je short loc_61f5d5
mov ecx, dword ptr [esi + 047Ch]
push 1
call near ptr _ZNK16CPedIntelligence11GetTaskDuckEb
test eax, eax
je short loc_61f5d5
mov esi, dword ptr [esi + 047Ch]
push 1
mov ecx, esi
call near ptr _ZNK16CPedIntelligence11GetTaskDuckEb
mov ecx, eax
call near ptr dummy_6924B0
loc_61f5d5:
pop edi
mov al, 1
pop esi
ret 0Ch
db 090h,090h,090h,090h
.text ends
end
