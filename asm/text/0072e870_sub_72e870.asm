.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_72e870
public loc_72e8a0
public loc_72e8bf
.text segment byte public use32 'CODE'
sub_72e870:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax]
lea edx, [ecx + eax*1 + 010h]
mov ecx, dword ptr [eax + 0Ch]
push ebx
mov bl, byte ptr [edx + 4]
test bl, bl
push esi
jne short loc_72e8a0
mov esi, dword ptr [edx + 010h]
push edi
mov edi, dword ptr [edx + 014h]
mov dword ptr [esi + 014h], edi
mov esi, dword ptr [edx + 014h]
mov edi, dword ptr [edx + 010h]
mov dword ptr [esi + 010h], edi
mov esi, dword ptr [edx]
lea edx, [edx + esi*1 + 010h]
pop edi
loc_72e8a0:
test ecx, ecx
je short loc_72e8bf
mov bl, byte ptr [ecx + 4]
test bl, bl
jne short loc_72e8bf
mov eax, dword ptr [ecx + 010h]
mov esi, dword ptr [ecx + 014h]
mov dword ptr [eax + 014h], esi
mov eax, dword ptr [ecx + 014h]
mov esi, dword ptr [ecx + 010h]
mov dword ptr [eax + 010h], esi
mov eax, ecx
loc_72e8bf:
mov ecx, edx
sub ecx, eax
sub ecx, 010h
pop esi
mov dword ptr [eax], ecx
mov dword ptr [edx + 0Ch], eax
pop ebx
ret 4
.text ends
end
