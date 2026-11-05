.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern sub_4d6a70:near
extern sub_4d6ad0:near
public sub_64f680
public loc_64f6a0
public loc_64f6bd
.text segment byte public use32 'CODE'
sub_64f680:
push ebx
mov ebx, dword ptr [esp + 8]
mov eax, dword ptr [ebx + 018h]
push 01000h
push eax
call near ptr sub_4d6a70
add esp, 8
test eax, eax
je short loc_64f6bd
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_64f6a0:
or byte ptr [eax + 02Eh], 4
push 01000h
push eax
mov dword ptr [eax + 01Ch], 0C47A0000h
call near ptr sub_4d6ad0
add esp, 8
test eax, eax
jne short loc_64f6a0
loc_64f6bd:
mov ecx, dword ptr [ebx + 04D4h]
mov edx, dword ptr [ebx + 018h]
push 0447A0000h
push 3
push ecx
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
