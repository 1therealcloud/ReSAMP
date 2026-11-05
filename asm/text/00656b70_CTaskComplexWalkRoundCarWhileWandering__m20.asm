.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern dummy_6542E0:near
public CTaskComplexWalkRoundCarWhileWandering__m20
public loc_656b91
public loc_656ba2
.text segment byte public use32 'CODE'
CTaskComplexWalkRoundCarWhileWandering__m20:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
sub eax, 0386h
je short loc_656b91
sub eax, 3
jne short loc_656ba2
pop edi
xor eax, eax
pop esi
ret 4
loc_656b91:
mov ecx, dword ptr [esp + 0Ch]
push ecx
mov ecx, esi
call near ptr dummy_6542E0
pop edi
pop esi
ret 4
loc_656ba2:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
