.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3DDevice:byte
extern unk_c97bd8:byte
extern unk_c97bdc:byte
extern unk_c97be0:byte
public _RwD3D9SetStreamSource
public loc_7fa062
public loc_7fa086
.text segment byte public use32 'CODE'
_RwD3D9SetStreamSource:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
mov eax, edi
mov esi, dword ptr [esp + 018h]
shl eax, 4
mov edx, dword ptr [eax + unk_c97bd8]
cmp edx, ecx
mov edx, dword ptr [esp + 01Ch]
jne short loc_7fa062
cmp dword ptr [eax + unk_c97bdc], esi
jne short loc_7fa062
cmp dword ptr [eax + unk_c97be0], edx
je short loc_7fa086
loc_7fa062:
mov dword ptr [eax + unk_c97bd8], ecx
mov dword ptr [eax + unk_c97bdc], esi
mov dword ptr [eax + unk_c97be0], edx
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
push esi
mov ebx, dword ptr [eax]
push ecx
push edi
push eax
call dword ptr [ebx + 0190h]
loc_7fa086:
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
