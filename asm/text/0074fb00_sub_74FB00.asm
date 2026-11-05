.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpWorldSectorRender:near
extern _RwResourcesFreeResEntry:near
public _sub_74FB00
public loc_74fb27
public loc_74fb3c
public loc_74fb4c
public loc_74fb59
public loc_74fb71
.text segment byte public use32 'CODE'
_sub_74FB00:
sub esp, 0100h
push ebx
mov ebx, dword ptr [esp + 0108h]
mov eax, dword ptr [ebx + 8]
test eax, 01000000h
jne short loc_74fb71
push esi
mov esi, dword ptr [ebx + 01Ch]
or eax, 02000000h
push edi
mov dword ptr [ebx + 8], eax
xor edi, edi
loc_74fb27:
cmp dword ptr [esi], 0
jge short loc_74fb4c
mov eax, dword ptr [esi + 034h]
test eax, eax
je short loc_74fb3c
push eax
call near ptr _RwResourcesFreeResEntry
add esp, 4
loc_74fb3c:
push esi
call near ptr _RpWorldSectorRender
mov esi, dword ptr [esp + edi*4 + 010h]
add esp, 4
dec edi
jmp short loc_74fb59
loc_74fb4c:
mov eax, esi
mov esi, dword ptr [esi + 8]
inc edi
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [esp + edi*4 + 0Ch], eax
loc_74fb59:
test edi, edi
jge short loc_74fb27
mov ecx, dword ptr [ebx + 8]
pop edi
and ecx, 0FDFFFFFFh
pop esi
or ecx, 01000000h
mov dword ptr [ebx + 8], ecx
loc_74fb71:
mov eax, 1
pop ebx
add esp, 0100h
ret
db 090h,090h
.text ends
end
