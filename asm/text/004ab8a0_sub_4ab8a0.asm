.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CPedGroupIntelligence8AddEventER6CEvent:near
public sub_4ab8a0
public loc_4ab8c0
public loc_4ab8df
public loc_4ab8ec
.text segment byte public use32 'CODE'
sub_4ab8a0:
mov eax, dword ptr [esp + 4]
push ebx
add eax, 030h
push ebp
mov ebp, ecx
mov dword ptr [esp + 0Ch], eax
mov eax, dword ptr [ebp + 8]
xor ebx, ebx
test eax, eax
jle short loc_4ab8ec
push esi
push edi
lea edi, [ebp + 0Ch]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4ab8c0:
mov ecx, dword ptr [edi]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
mov ecx, dword ptr [esp + 014h]
mov esi, eax
push esi
call near ptr _ZN21CPedGroupIntelligence8AddEventER6CEvent
test esi, esi
je short loc_4ab8df
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
loc_4ab8df:
mov eax, dword ptr [ebp + 8]
inc ebx
add edi, 4
cmp ebx, eax
jl short loc_4ab8c0
pop edi
pop esi
loc_4ab8ec:
pop ebp
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
