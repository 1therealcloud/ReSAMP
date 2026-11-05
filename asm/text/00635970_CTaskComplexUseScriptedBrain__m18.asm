.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTaskComplexUseScriptedBrain__m18
public loc_6359a6
.text segment byte public use32 'CODE'
CTaskComplexUseScriptedBrain__m18:
push esi
mov esi, dword ptr [esp + 010h]
test esi, esi
push edi
mov edi, ecx
je short loc_6359a6
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 4]
cmp eax, 020h
jne short loc_6359a6
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
je short loc_6359a6
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0E9h
jne short loc_6359a6
mov byte ptr [edi + 0Ch], 1
pop edi
xor al, al
pop esi
ret 0Ch
loc_6359a6:
mov edx, dword ptr [esp + 010h]
mov ecx, dword ptr [edi + 8]
mov eax, dword ptr [ecx]
push esi
push edx
mov edx, dword ptr [esp + 014h]
push edx
call dword ptr [eax + 018h]
pop edi
pop esi
ret 0Ch
db 090h,090h
.text ends
end
