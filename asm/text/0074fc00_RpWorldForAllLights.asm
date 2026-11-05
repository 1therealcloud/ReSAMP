.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RpWorldForAllLights
public loc_74fc1e
public loc_74fc34
public loc_74fc42
public loc_74fc58
.text segment byte public use32 'CODE'
_RpWorldForAllLights:
mov eax, dword ptr [esp + 4]
push ebx
push ebp
push esi
mov ebx, dword ptr [esp + 018h]
mov ebp, dword ptr [esp + 014h]
push edi
lea edi, [eax + 03Ch]
mov eax, dword ptr [eax + 03Ch]
cmp eax, edi
je short loc_74fc34
cmp edi, eax
je short loc_74fc34
loc_74fc1e:
mov esi, dword ptr [eax]
add eax, -034h
push ebx
push eax
call ebp
add esp, 8
test eax, eax
je short loc_74fc58
cmp edi, esi
mov eax, esi
jne short loc_74fc1e
loc_74fc34:
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [ecx + 034h]
lea edi, [ecx + 034h]
cmp edi, eax
je short loc_74fc58
loc_74fc42:
mov esi, dword ptr [eax]
add eax, -034h
push ebx
push eax
call ebp
add esp, 8
test eax, eax
je short loc_74fc58
cmp edi, esi
mov eax, esi
jne short loc_74fc42
loc_74fc58:
mov eax, dword ptr [esp + 014h]
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
