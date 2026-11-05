.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTask_86FE58__m28
public loc_668e99
public loc_668eb1
.text segment byte public use32 'CODE'
CTask_86FE58__m28:
push esi
mov esi, ecx
test byte ptr [esi + 02Ch], 1
je short loc_668e99
mov ecx, dword ptr [esp + 8]
mov eax, dword ptr [esi]
push ecx
mov ecx, esi
call dword ptr [eax + 024h]
pop esi
ret 4
loc_668e99:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0384h
jne short loc_668eb1
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esi + 0Ch]
mov dword ptr [eax + 8], ecx
loc_668eb1:
mov eax, dword ptr [esi + 8]
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
