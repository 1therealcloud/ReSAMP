.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager13GetActiveTaskEv:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern _ZNK4CPed7IsAliveEv:near
public sub_4b1050
public loc_4b105f
public loc_4b1065
public loc_4b108e
public loc_4b10b0
.text segment byte public use32 'CODE'
sub_4b1050:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 0730h]
test eax, eax
jne short loc_4b1065
loc_4b105f:
xor al, al
pop esi
ret 4
loc_4b1065:
test dword ptr [esi + 040h], 080000h
jne short loc_4b105f
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
test eax, eax
je short loc_4b108e
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0FAh
je short loc_4b105f
loc_4b108e:
mov eax, dword ptr [esi + 047Ch]
push 4
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
je short loc_4b10b0
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0FFh
je short loc_4b105f
loc_4b10b0:
mov ecx, esi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
setne al
pop esi
ret 4
.text ends
end
