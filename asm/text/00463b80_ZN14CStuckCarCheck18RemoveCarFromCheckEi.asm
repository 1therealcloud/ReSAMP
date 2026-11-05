.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14CStuckCarCheck18RemoveCarFromCheckEi
public loc_463b94
public loc_463bed
.text segment byte public use32 'CODE'
_ZN14CStuckCarCheck18RemoveCarFromCheckEi:
sub esp, 0Ch
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 01Ch]
lea eax, [ecx + 010h]
mov edx, 010h
xor ecx, ecx
loc_463b94:
cmp dword ptr [eax - 010h], esi
jne short loc_463bed
mov dword ptr [esp + 0Ch], 0C59C4000h
mov ebp, dword ptr [esp + 0Ch]
lea ebx, [eax - 0Ch]
mov dword ptr [ebx], ebp
mov dword ptr [esp + 010h], 0C59C4000h
mov ebp, dword ptr [esp + 010h]
mov dword ptr [ebx + 4], ebp
mov dword ptr [esp + 014h], 0C59C4000h
mov ebp, dword ptr [esp + 014h]
mov dword ptr [eax - 010h], 0FFFFFFFFh
mov dword ptr [ebx + 8], ebp
mov dword ptr [eax], 0FFFFFFFFh
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
mov byte ptr [eax + 0Ch], cl
mov byte ptr [eax + 0Dh], cl
mov byte ptr [eax + 0Eh], cl
mov byte ptr [eax + 0Fh], cl
mov byte ptr [eax + 010h], cl
mov byte ptr [eax + 011h], cl
loc_463bed:
add eax, 024h
dec edx
jne short loc_463b94
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret 4
db 090h,090h,090h,090h
.text ends
end
