.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CFont__struc_C71AA0__operator_assign
.text segment byte public use32 'CODE'
CFont__struc_C71AA0__operator_assign:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [ecx]
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [ecx + 8]
mov dword ptr [eax + 8], edx
mov edx, dword ptr [ecx + 0Ch]
mov dword ptr [eax + 0Ch], edx
mov edx, dword ptr [ecx + 010h]
mov dword ptr [eax + 010h], edx
mov dl, byte ptr [ecx + 014h]
mov byte ptr [eax + 014h], dl
mov dl, byte ptr [ecx + 015h]
mov byte ptr [eax + 015h], dl
mov dl, byte ptr [ecx + 016h]
mov byte ptr [eax + 016h], dl
mov dl, byte ptr [ecx + 017h]
mov byte ptr [eax + 017h], dl
mov edx, dword ptr [ecx + 018h]
mov dword ptr [eax + 018h], edx
mov edx, dword ptr [ecx + 01Ch]
mov dword ptr [eax + 01Ch], edx
mov edx, dword ptr [ecx + 020h]
mov dword ptr [eax + 020h], edx
mov edx, dword ptr [ecx + 024h]
mov dword ptr [eax + 024h], edx
mov dl, byte ptr [ecx + 028h]
mov byte ptr [eax + 028h], dl
mov dl, byte ptr [ecx + 029h]
mov byte ptr [eax + 029h], dl
mov dl, byte ptr [ecx + 02Ah]
mov byte ptr [eax + 02Ah], dl
mov dx, word ptr [ecx + 02Ch]
mov word ptr [eax + 02Ch], dx
mov cl, byte ptr [ecx + 02Eh]
mov byte ptr [eax + 02Eh], cl
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
