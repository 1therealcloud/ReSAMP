.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_65c530:near
public CTaskComplexSmartFleeEntity__m20
public loc_65c6a4
public loc_65c6ab
public loc_65c6bc
public loc_65c6df
.text segment byte public use32 'CODE'
CTaskComplexSmartFleeEntity__m20:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [esi + 8]
push edi
xor edi, edi
test eax, eax
mov eax, dword ptr [ecx]
jne short loc_65c6bc
call dword ptr [eax + 010h]
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0CBh
je short loc_65c6ab
loc_65c6a4:
cmp eax, 038Eh
jne short loc_65c6df
loc_65c6ab:
push 0516h
mov ecx, esi
call near ptr sub_65c530
pop edi
pop esi
ret 4
loc_65c6bc:
call dword ptr [eax + 010h]
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0CBh
jne short loc_65c6a4
push 038Eh
mov ecx, esi
call near ptr sub_65c530
pop edi
pop esi
ret 4
loc_65c6df:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
