.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3DDevice:byte
extern unk_c98af8:byte
extern unk_c9a5f4:byte
public _RwD3D9SetMaterial
public loc_7fc445
public loc_7fc45d
.text segment byte public use32 'CODE'
_RwD3D9SetMaterial:
mov edx, dword ptr [esp + 4]
push ebx
mov ecx, offset unk_c98af8
push esi
push edi
mov eax, edx
mov esi, 011h
sub ecx, edx
loc_7fc445:
mov edi, dword ptr [ecx + eax*1]
mov ebx, dword ptr [eax]
cmp edi, ebx
jne short loc_7fc45d
add eax, 4
dec esi
jne short loc_7fc445
pop edi
pop esi
mov eax, 1
pop ebx
ret
loc_7fc45d:
mov eax, dword ptr ds:[__RwD3DDevice]
mov ecx, 011h
mov esi, edx
mov edi, offset unk_c98af8
rep movsd
mov dword ptr ds:[unk_c9a5f4], 0
mov ecx, dword ptr [eax]
push edx
push eax
call dword ptr [ecx + 0C4h]
xor edx, edx
pop edi
test eax, eax
setge dl
pop esi
mov eax, edx
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
