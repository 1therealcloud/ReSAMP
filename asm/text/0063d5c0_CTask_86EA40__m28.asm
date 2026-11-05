.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern dummy_64EEC0:near
extern dummy_64EEE0:near
public CTask_86EA40__m28
public loc_63d5f4
public loc_63d605
.text segment byte public use32 'CODE'
CTask_86EA40__m28:
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
mov edi, ecx
call dword ptr [eax + 010h]
mov eax, dword ptr [esi + 0Ch]
test eax, eax
mov ebx, dword ptr [esp + 010h]
je short loc_63d5f4
push eax
call near ptr dummy_64EEC0
add esp, 4
test al, al
je short loc_63d5f4
push ebx
call near ptr dummy_64EEE0
add esp, 4
test al, al
jne short loc_63d605
loc_63d5f4:
mov ecx, dword ptr [esi + 8]
push 0
push 0
mov byte ptr [esi + 028h], 1
mov edx, dword ptr [ecx]
push ebx
call dword ptr [edx + 018h]
loc_63d605:
mov eax, edi
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h
.text ends
end
