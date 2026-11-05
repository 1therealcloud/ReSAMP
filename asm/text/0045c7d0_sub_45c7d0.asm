.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_45c7d0
public loc_45c821
.text segment byte public use32 'CODE'
sub_45c7d0:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [esp + 4]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [eax + 0Ch]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [eax + 010h]
mov dword ptr [ecx + 0Ch], edx
mov edx, dword ptr [eax + 014h]
mov dword ptr [ecx + 010h], edx
mov edx, dword ptr [eax + 018h]
mov dword ptr [ecx + 014h], edx
mov edx, dword ptr [eax + 01Ch]
mov dword ptr [ecx + 018h], edx
mov edx, dword ptr [eax + 020h]
mov dword ptr [ecx + 01Ch], edx
mov edx, dword ptr [eax + 024h]
push ebx
mov dword ptr [ecx + 020h], edx
mov edx, dword ptr [eax + 028h]
push esi
push edi
mov dword ptr [ecx + 024h], edx
lea esi, [ecx + 028h]
lea edx, [eax + 02Ch]
mov edi, 012h
loc_45c821:
mov ebx, dword ptr [edx]
mov dword ptr [esi], ebx
add edx, 4
add esi, 4
dec edi
jne short loc_45c821
movsx edx, word ptr [eax + 074h]
mov dword ptr [esp + 014h], edx
pop edi
pop esi
fild dword ptr [esp + 0Ch]
pop ebx
fstp dword ptr [ecx + 070h]
movsx eax, word ptr [eax + 076h]
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fstp dword ptr [ecx + 074h]
ret
.text ends
end
