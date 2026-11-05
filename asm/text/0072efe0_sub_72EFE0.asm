.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_72EE60:near
extern sub_72ec80:near
extern unk_c87b08:byte
public _sub_72EFE0
.text segment byte public use32 'CODE'
_sub_72EFE0:
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
movsx eax, word ptr [ebp + 6]
mov ebx, ecx
push esi
mov esi, dword ptr [ebx + 044h]
mov dword ptr [ebx + 044h], eax
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [eax + 010h]
mov edx, dword ptr [eax + 014h]
push edi
lea edi, [eax + 010h]
mov dword ptr [ecx + 014h], edx
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [edi]
mov dword ptr [ecx + 010h], edx
mov ecx, dword ptr [ebp]
mov edx, dword ptr [eax]
push ecx
lea ecx, [edx + eax*1 + 010h]
push ecx
push eax
mov ecx, ebx
mov dword ptr [esp + 024h], edi
call near ptr sub_72ec80
mov dword ptr [ebx + 044h], esi
mov ecx, dword ptr [ebp]
mov edx, ecx
shr ecx, 2
lea eax, [ebp + 010h]
mov esi, eax
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov ecx, dword ptr [ebp]
mov edx, dword ptr ds:[unk_c87b08]
add edx, ecx
push eax
mov ecx, ebx
mov dword ptr ds:[unk_c87b08], edx
call near ptr _sub_72EE60
mov eax, dword ptr [esp + 018h]
pop edi
pop esi
pop ebp
pop ebx
ret 8
.text ends
end
