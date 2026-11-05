.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_65ba30:near
public CTaskComplexFleeEntity__m20
public loc_65badc
public loc_65baed
.text segment byte public use32 'CODE'
CTaskComplexFleeEntity__m20:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
push edi
xor edi, edi
test eax, eax
je short loc_65badc
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 038Ch
jne short loc_65baed
loc_65badc:
push 0516h
mov ecx, esi
call near ptr sub_65ba30
pop edi
pop esi
ret 4
loc_65baed:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
