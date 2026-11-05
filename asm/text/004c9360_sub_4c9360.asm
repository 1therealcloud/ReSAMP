.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo12GetModelInfoEPKcii:near
extern _ZN17CVehicleModelInfo8AddRemapEPKc:near
extern _isdigit:near
extern strncpy:near
public sub_4c9360
public loc_4c9370
public loc_4c93a2
public loc_4c93b5
public loc_4c93fb
.text segment byte public use32 'CODE'
sub_4c9360:
sub esp, 018h
push esi
push edi
mov edi, dword ptr [esp + 024h]
mov eax, edi
lea edx, [eax + 1]
mov edi, edi
loc_4c9370:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_4c9370
sub eax, edx
mov esi, eax
movzx eax, byte ptr [esi + edi*1 - 1]
push eax
call near ptr _isdigit
add esp, 4
test eax, eax
je short loc_4c93fb
movzx ecx, byte ptr [esi + edi*1 - 2]
add esi, -2
push ecx
call near ptr _isdigit
add esp, 4
test eax, eax
je short loc_4c93b5
loc_4c93a2:
movzx edx, byte ptr [esi + edi*1 - 1]
dec esi
push edx
call near ptr _isdigit
add esp, 4
test eax, eax
jne short loc_4c93a2
loc_4c93b5:
inc esi
push esi
lea eax, [esp + 0Ch]
push edi
push eax
call near ptr strncpy
push 0276h
lea ecx, [esp + 018h]
push 0190h
push ecx
mov byte ptr [esp + esi*1 + 020h], 0
call near ptr _ZN10CModelInfo12GetModelInfoEPKcii
mov esi, eax
add esp, 018h
test esi, esi
je short loc_4c93fb
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 010h]
cmp al, 6
jne short loc_4c93fb
mov eax, dword ptr [esp + 028h]
push eax
mov ecx, esi
call near ptr _ZN17CVehicleModelInfo8AddRemapEPKc
loc_4c93fb:
pop edi
pop esi
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
