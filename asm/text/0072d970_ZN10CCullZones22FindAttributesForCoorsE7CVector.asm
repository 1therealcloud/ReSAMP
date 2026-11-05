.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCullZoneBase__containsPoint:near
extern _cullZoneCount2:byte
extern unk_c81f60:byte
public _ZN10CCullZones22FindAttributesForCoorsE7CVector
public loc_72d9a0
public loc_72d9c0
public loc_72d9da
.text segment byte public use32 'CODE'
_ZN10CCullZones22FindAttributesForCoorsE7CVector:
sub esp, 8
mov eax, dword ptr ds:[_cullZoneCount2]
push ebx
push ebp
xor ecx, ecx
test eax, eax
push esi
push edi
mov dword ptr [esp + 010h], ecx
jle short loc_72d9da
mov edi, dword ptr [esp + 024h]
mov ebx, dword ptr [esp + 020h]
mov ebp, dword ptr [esp + 01Ch]
mov esi, offset unk_c81f60
mov dword ptr [esp + 014h], eax
jmp short loc_72d9a0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_72d9a0:
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ebp
mov dword ptr [eax + 4], ebx
lea ecx, [esi - 010h]
mov dword ptr [eax + 8], edi
call near ptr CCullZoneBase__containsPoint
test al, al
je short loc_72d9c0
movsx ecx, word ptr [esi]
or dword ptr [esp + 010h], ecx
loc_72d9c0:
mov eax, dword ptr [esp + 014h]
add esi, 012h
dec eax
mov dword ptr [esp + 014h], eax
jne short loc_72d9a0
mov eax, dword ptr [esp + 010h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_72d9da:
pop edi
pop esi
pop ebp
mov eax, ecx
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
