.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CColSphere3SetEfRK7CVectorhhh:near
extern radius:byte
extern sub_410090:near
public sub_671fe0
public loc_671ff6
public loc_672009
public loc_67200c
public loc_672040
public loc_67204f
public loc_67205f
.text segment byte public use32 'CODE'
sub_671fe0:
sub esp, 018h
push ebx
mov ebx, dword ptr [esp + 028h]
push ebp
mov ebp, dword ptr [esp + 030h]
push esi
push edi
mov byte ptr [esp + 013h], 0
xor edi, edi
loc_671ff6:
mov esi, dword ptr [ebx + edi*4]
test esi, esi
je short loc_67205f
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_672009
add eax, 030h
jmp short loc_67200c
loc_672009:
lea eax, [esi + 4]
loc_67200c:
push 0FFh
push 0
push 0
push eax
mov eax, dword ptr ds:[radius]
push eax
lea ecx, [esp + 028h]
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
lea ecx, [esp + 014h]
push ecx
mov ecx, dword ptr [esp + 034h]
call near ptr sub_410090
test al, al
je short loc_67205f
xor eax, eax
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_672040:
cmp dword ptr [ebp + eax*4], 0
je short loc_67204f
inc eax
cmp eax, 010h
jl short loc_672040
jmp short loc_67205f
loc_67204f:
mov dword ptr [ebx + edi*4], 0
mov byte ptr [esp + 013h], 1
mov dword ptr [ebp + eax*4], esi
loc_67205f:
inc edi
cmp edi, 010h
jl short loc_671ff6
mov al, byte ptr [esp + 013h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
