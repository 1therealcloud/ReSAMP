.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_72EB70:near
extern _sub_72EE60:near
extern sub_72ec80:near
extern unk_c87b08:byte
public _sub_72F090
public loc_72f172
.text segment byte public use32 'CODE'
_sub_72F090:
sub esp, 0Ch
mov eax, dword ptr [esp + 014h]
push ebx
mov ebx, dword ptr [esp + 014h]
push esi
mov esi, ecx
mov ecx, dword ptr [eax]
mov dword ptr [esp + 8], ecx
push ebx
mov ecx, esi
mov dword ptr [esp + 014h], esi
call near ptr _sub_72EB70
test eax, eax
je near ptr loc_72f172
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 8]
push ebp
mov ebp, dword ptr [ebx - 010h]
sub ebp, edx
mov edx, dword ptr [esi + 044h]
dec ecx
not ecx
mov dword ptr [esp + 010h], ecx
add ebp, ebx
and ebp, ecx
movsx ecx, word ptr [ebx - 0Ah]
mov dword ptr [esi + 044h], ecx
mov ecx, dword ptr [eax + 014h]
push edi
lea edi, [eax + 010h]
mov dword ptr [esp + 028h], edx
mov edx, dword ptr [edi]
mov dword ptr [edx + 014h], ecx
mov edx, dword ptr [eax + 014h]
mov ecx, dword ptr [edi]
mov dword ptr [edx + 010h], ecx
mov edx, dword ptr [ebx - 010h]
mov ecx, dword ptr [eax]
push edx
lea edx, [ecx + eax*1 + 010h]
push edx
push eax
mov ecx, esi
mov dword ptr [esp + 02Ch], edi
call near ptr sub_72ec80
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 028h]
sub ecx, ebx
mov edx, ecx
mov dword ptr [esi + 044h], eax
shr ecx, 2
mov esi, ebx
rep movsd
mov ecx, edx
mov edx, dword ptr [esp + 020h]
and ecx, 3
rep movsb
mov eax, dword ptr [ebx - 010h]
mov ecx, dword ptr [esp + 014h]
sub eax, ebp
add eax, edx
mov edx, dword ptr [esp + 024h]
mov esi, dword ptr [edx]
and eax, ecx
mov ecx, ebp
shr ecx, 2
mov edi, eax
rep movsd
mov ecx, ebp
and ecx, 3
rep movsb
mov dword ptr [edx], eax
mov eax, dword ptr [ebx - 010h]
add dword ptr ds:[unk_c87b08], eax
mov ecx, dword ptr [esp + 018h]
push ebx
call near ptr _sub_72EE60
mov eax, dword ptr [esp + 020h]
pop edi
pop ebp
pop esi
pop ebx
add esp, 0Ch
ret 0Ch
loc_72f172:
pop esi
mov eax, ebx
pop ebx
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h
.text ends
end
