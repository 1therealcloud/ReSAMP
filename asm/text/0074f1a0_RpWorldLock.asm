.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpMeshDestroy:near
public _RpWorldLock
public loc_74f1c5
public loc_74f1e1
public loc_74f1e8
public loc_74f1f5
.text segment byte public use32 'CODE'
_RpWorldLock:
sub esp, 0100h
push ebp
mov ebp, dword ptr [esp + 0108h]
push esi
push edi
mov esi, dword ptr [ebp + 01Ch]
xor edi, edi
test esi, esi
jne short loc_74f1c5
pop edi
pop esi
xor eax, eax
pop ebp
add esp, 0100h
ret
loc_74f1c5:
cmp dword ptr [esi], 0
jge short loc_74f1e8
mov eax, dword ptr [esi + 078h]
test eax, eax
je short loc_74f1e1
push eax
call near ptr __rpMeshDestroy
add esp, 4
mov dword ptr [esi + 078h], 0
loc_74f1e1:
mov esi, dword ptr [esp + edi*4 + 0Ch]
dec edi
jmp short loc_74f1f5
loc_74f1e8:
mov eax, esi
mov esi, dword ptr [esi + 8]
inc edi
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [esp + edi*4 + 0Ch], eax
loc_74f1f5:
test edi, edi
jge short loc_74f1c5
pop edi
mov eax, ebp
pop esi
pop ebp
add esp, 0100h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
