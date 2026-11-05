.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
public sub_45c750
public loc_45c7a4
.text segment byte public use32 'CODE'
sub_45c750:
push ebx
push esi
mov esi, dword ptr [esp + 010h]
mov byte ptr [esi], 013h
push edi
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [edi]
mov dword ptr [esi + 4], eax
mov ecx, dword ptr [edi + 4]
mov dword ptr [esi + 8], ecx
mov edx, dword ptr [edi + 8]
mov dword ptr [esi + 0Ch], edx
mov eax, dword ptr [edi + 0Ch]
mov dword ptr [esi + 010h], eax
mov ecx, dword ptr [edi + 010h]
mov dword ptr [esi + 014h], ecx
mov edx, dword ptr [edi + 014h]
mov dword ptr [esi + 018h], edx
mov eax, dword ptr [edi + 018h]
mov dword ptr [esi + 01Ch], eax
mov ecx, dword ptr [edi + 01Ch]
mov dword ptr [esi + 020h], ecx
mov edx, dword ptr [edi + 020h]
mov dword ptr [esi + 024h], edx
mov eax, dword ptr [edi + 024h]
mov dword ptr [esi + 028h], eax
lea ecx, [esi + 02Ch]
lea eax, [edi + 028h]
mov edx, 012h
loc_45c7a4:
mov ebx, dword ptr [eax]
mov dword ptr [ecx], ebx
add eax, 4
add ecx, 4
dec edx
jne short loc_45c7a4
fld dword ptr [edi + 070h]
call near ptr __ftol2
mov word ptr [esi + 074h], ax
fld dword ptr [edi + 074h]
call near ptr __ftol2
pop edi
mov word ptr [esi + 076h], ax
pop esi
pop ebx
ret
db 090h,090h,090h
.text ends
end
