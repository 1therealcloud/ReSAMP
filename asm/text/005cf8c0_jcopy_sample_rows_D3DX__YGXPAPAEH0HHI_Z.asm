.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?jcopy_sample_rows@D3DX@@YGXPAPAEH0HHI@Z
public loc_5cf8e2
public loc_5cf904
.text segment byte public use32 'CODE'
?jcopy_sample_rows@D3DX@@YGXPAPAEH0HHI@Z:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 010h]
push ebx
mov ebx, dword ptr [esp + 018h]
test ebx, ebx
lea eax, [ecx + eax*4]
mov ecx, dword ptr [esp + 010h]
lea edx, [ecx + edx*4]
jle short loc_5cf904
push ebp
push esi
push edi
loc_5cf8e2:
mov ecx, dword ptr [esp + 028h]
mov esi, dword ptr [eax]
mov edi, dword ptr [edx]
mov ebp, ecx
shr ecx, 2
rep movsd
mov ecx, ebp
and ecx, 3
add eax, 4
add edx, 4
dec ebx
rep movsb
jne short loc_5cf8e2
pop edi
pop esi
pop ebp
loc_5cf904:
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
