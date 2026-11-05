.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16FindPlayerWantedi:near
extern _ZN10CStreaming21GetDefaultCopCarModelEj:near
extern _ZN7CWanted14AreFbiRequiredEv:near
extern _ZN7CWanted15AreArmyRequiredEv:near
extern _ZN7CWanted15AreSwatRequiredEv:near
extern _rand:near
extern random:near
extern unk_8e6314:byte
extern unk_8e6328:byte
extern unk_8e633c:byte
extern unk_8e6e2c:byte
extern unk_8e6e90:byte
extern unk_8e6ea4:byte
extern unk_8e7318:byte
public _ZN8CCarCtrl20ChoosePoliceCarModelEj
public loc_4219c0
public loc_4219ec
public loc_421a32
.text segment byte public use32 'CODE'
_ZN8CCarCtrl20ChoosePoliceCarModelEj:
push ebx
push -1
call near ptr _Z16FindPlayerWantedi
add esp, 4
mov ecx, eax
call near ptr _ZN7CWanted15AreSwatRequiredEv
test al, al
mov bl, 1
je short loc_4219c0
cmp byte ptr ds:[unk_8e6e2c], bl
jne short loc_4219c0
cmp byte ptr ds:[unk_8e6314], bl
jne short loc_4219c0
push 3
push 0
call near ptr random
add esp, 8
cmp eax, 2
jne short loc_421a32
mov eax, 01ABh
pop ebx
ret
loc_4219c0:
push -1
call near ptr _Z16FindPlayerWantedi
add esp, 4
mov ecx, eax
call near ptr _ZN7CWanted14AreFbiRequiredEv
test al, al
je short loc_4219ec
cmp byte ptr ds:[unk_8e7318], bl
jne short loc_4219ec
cmp byte ptr ds:[unk_8e6328], bl
jne short loc_4219ec
mov eax, 01EAh
pop ebx
ret
loc_4219ec:
push -1
call near ptr _Z16FindPlayerWantedi
add esp, 4
mov ecx, eax
call near ptr _ZN7CWanted15AreArmyRequiredEv
test al, al
je short loc_421a32
cmp byte ptr ds:[unk_8e6e90], bl
jne short loc_421a32
cmp byte ptr ds:[unk_8e6ea4], bl
jne short loc_421a32
cmp byte ptr ds:[unk_8e633c], bl
jne short loc_421a32
call near ptr _rand
xor ecx, ecx
cmp eax, 03FFFh
setl cl
pop ebx
add ecx, 01B0h
mov eax, ecx
ret
loc_421a32:
pop ebx
jmp near ptr _ZN10CStreaming21GetDefaultCopCarModelEj
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
