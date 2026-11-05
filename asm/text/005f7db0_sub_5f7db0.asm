.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK16CPedIntelligence14FindTaskByTypeEi:near
public sub_5f7db0
public loc_5f7dc0
public loc_5f7ddf
public loc_5f7df8
public loc_5f7e11
public loc_5f7e23
.text segment byte public use32 'CODE'
sub_5f7db0:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
push edi
xor ebx, ebx
lea edi, [ecx + 0Ch]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5f7dc0:
mov esi, dword ptr [edi]
test esi, esi
je short loc_5f7e11
mov eax, dword ptr [esi + 058Ch]
test eax, eax
je short loc_5f7ddf
mov ecx, dword ptr [esi + 046Ch]
test ch, 1
je short loc_5f7ddf
cmp eax, ebp
je short loc_5f7e23
loc_5f7ddf:
mov ecx, dword ptr [esi + 047Ch]
push 02BDh
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
je short loc_5f7df8
cmp dword ptr [eax + 0Ch], ebp
je short loc_5f7e23
loc_5f7df8:
mov ecx, dword ptr [esi + 047Ch]
push 02BCh
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
je short loc_5f7e11
cmp dword ptr [eax + 0Ch], ebp
je short loc_5f7e23
loc_5f7e11:
inc ebx
add edi, 4
cmp ebx, 8
jl short loc_5f7dc0
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret 4
loc_5f7e23:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret 4
db 090h,090h,090h,090h
.text ends
end
