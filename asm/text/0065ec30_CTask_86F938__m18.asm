.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTask_86F938__m18
public loc_65ec79
public loc_65ec7f
.text segment byte public use32 'CODE'
CTask_86F938__m18:
mov ecx, dword ptr [ecx + 8]
test ecx, ecx
push esi
je short loc_65ec7f
mov edx, dword ptr [esp + 010h]
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [ecx]
push edx
mov edx, dword ptr [esp + 010h]
push edx
push esi
call dword ptr [eax + 018h]
test al, al
je short loc_65ec79
mov ecx, dword ptr [esi + 0478h]
mov eax, dword ptr [esi + 0474h]
and ecx, 0FFFEFFFFh
and eax, 0FFBFFFFFh
mov dword ptr [esi + 0474h], eax
mov dword ptr [esi + 0478h], ecx
mov al, 1
pop esi
ret 0Ch
loc_65ec79:
xor al, al
pop esi
ret 0Ch
loc_65ec7f:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [eax + 0478h]
mov ecx, dword ptr [eax + 0474h]
and edx, 0FFFEFFFFh
and ecx, 0FFBFFFFFh
mov dword ptr [eax + 0478h], edx
mov dword ptr [eax + 0474h], ecx
mov al, 1
pop esi
ret 0Ch
db 090h,090h,090h
.text ends
end
