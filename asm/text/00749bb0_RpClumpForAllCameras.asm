.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c924d8:byte
public _RpClumpForAllCameras
public loc_749bca
public loc_749bea
.text segment byte public use32 'CODE'
_RpClumpForAllCameras:
mov eax, dword ptr [esp + 4]
push ebx
push ebp
push esi
mov ecx, dword ptr [eax + 018h]
lea ebp, [eax + 018h]
cmp ecx, ebp
push edi
je short loc_749bea
mov edi, dword ptr [esp + 01Ch]
mov ebx, dword ptr [esp + 018h]
loc_749bca:
mov edx, dword ptr ds:[unk_c924d8]
mov esi, dword ptr [ecx]
mov eax, ecx
push edi
sub eax, edx
sub eax, 4
push eax
call ebx
add esp, 8
test eax, eax
je short loc_749bea
cmp esi, ebp
mov ecx, esi
jne short loc_749bca
loc_749bea:
mov eax, dword ptr [esp + 014h]
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
