.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN29CTaskComplexFollowPatrolRoute8SetRouteERK12CPatrolRouteffb
public loc_66d4e6
public loc_66d4f0
public loc_66d510
public loc_66d522
public loc_66d545
.text segment byte public use32 'CODE'
_ZN29CTaskComplexFollowPatrolRoute8SetRouteERK12CPatrolRouteffb:
sub esp, 8
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [eax]
test edx, edx
mov dword ptr [ecx], edx
mov dword ptr [esp + 0Ch], 0
jle short loc_66d545
push ebx
push ebp
push esi
push edi
mov edi, eax
sub edi, ecx
mov esi, ecx
sub esi, eax
lea edx, [eax + 4]
lea ebp, [ecx + 0144h]
mov dword ptr [esp + 014h], edi
mov dword ptr [esp + 010h], esi
jmp short loc_66d4f0
loc_66d4e6:
mov esi, dword ptr [esp + 010h]
mov edi, dword ptr [esp + 014h]
mov edi, edi
loc_66d4f0:
add edi, ebp
mov ebx, dword ptr [edi]
mov eax, ebp
mov dword ptr [eax], ebx
mov ebx, dword ptr [edi + 4]
mov dword ptr [eax + 4], ebx
mov edi, dword ptr [edi + 8]
mov dword ptr [eax + 8], edi
add esi, edx
mov edi, esi
mov eax, edx
sub edi, edx
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_66d510:
mov bl, byte ptr [eax]
mov byte ptr [edi + eax*1], bl
inc eax
test bl, bl
jne short loc_66d510
lea eax, [edx + 018h]
sub esi, eax
add esi, 018h
loc_66d522:
mov bl, byte ptr [eax]
mov byte ptr [esi + eax*1], bl
inc eax
test bl, bl
jne short loc_66d522
mov eax, dword ptr [esp + 01Ch]
mov esi, dword ptr [ecx]
inc eax
add ebp, 0Ch
add edx, 028h
cmp eax, esi
mov dword ptr [esp + 01Ch], eax
jl short loc_66d4e6
pop edi
pop esi
pop ebp
pop ebx
loc_66d545:
add esp, 8
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
