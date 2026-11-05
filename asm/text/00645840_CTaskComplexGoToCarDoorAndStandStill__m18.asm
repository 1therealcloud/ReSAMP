.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTaskComplexGoToCarDoorAndStandStill__m18
public loc_64587e
public loc_645885
.text segment byte public use32 'CODE'
CTaskComplexGoToCarDoorAndStandStill__m18:
push esi
mov esi, ecx
mov al, byte ptr [esi + 048h]
test al, al
push edi
mov edi, dword ptr [esp + 014h]
je short loc_645885
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_645885
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0CAh
jne short loc_645885
test edi, edi
je short loc_645885
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 4]
cmp eax, 042h
je short loc_64587e
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 4]
cmp eax, 021h
jne short loc_645885
loc_64587e:
pop edi
xor al, al
pop esi
ret 0Ch
loc_645885:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
push edi
push eax
mov eax, dword ptr [esp + 014h]
push eax
call dword ptr [edx + 018h]
pop edi
pop esi
ret 0Ch
db 090h,090h,090h
.text ends
end
