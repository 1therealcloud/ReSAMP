.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RpWorldForAllClumps
public loc_74fb9a
public loc_74fbb0
.text segment byte public use32 'CODE'
_RpWorldForAllClumps:
mov eax, dword ptr [esp + 4]
push ebx
push ebp
push esi
push edi
lea edi, [eax + 02Ch]
mov eax, dword ptr [eax + 02Ch]
cmp edi, eax
je short loc_74fbb0
mov ebx, dword ptr [esp + 01Ch]
mov ebp, dword ptr [esp + 018h]
loc_74fb9a:
mov esi, dword ptr [eax]
add eax, -020h
push ebx
push eax
call ebp
add esp, 8
test eax, eax
je short loc_74fbb0
cmp edi, esi
mov eax, esi
jne short loc_74fb9a
loc_74fbb0:
mov eax, dword ptr [esp + 014h]
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
