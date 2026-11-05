.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c924dc:byte
public _RpClumpForAllLights
public loc_749c1a
public loc_749c3a
.text segment byte public use32 'CODE'
_RpClumpForAllLights:
mov eax, dword ptr [esp + 4]
push ebx
push ebp
push esi
mov ecx, dword ptr [eax + 010h]
lea ebp, [eax + 010h]
cmp ecx, ebp
push edi
je short loc_749c3a
mov edi, dword ptr [esp + 01Ch]
mov ebx, dword ptr [esp + 018h]
loc_749c1a:
mov edx, dword ptr ds:[unk_c924dc]
mov esi, dword ptr [ecx]
mov eax, ecx
push edi
sub eax, edx
sub eax, 4
push eax
call ebx
add esp, 8
test eax, eax
je short loc_749c3a
cmp esi, ebp
mov ecx, esi
jne short loc_749c1a
loc_749c3a:
mov eax, dword ptr [esp + 014h]
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
