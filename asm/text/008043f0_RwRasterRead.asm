.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwImageCreateResample:near
extern _RwImageRead:near
extern _Z14RwImageDestroyP7RwImage:near
extern _Z14RwRasterCreateiiii:near
public _RwRasterRead
public loc_80440e
public loc_804452
public loc_80445e
public loc_804468
public loc_804481
public loc_8044aa
public loc_8044c6
.text segment byte public use32 'CODE'
_RwRasterRead:
mov eax, dword ptr [esp + 4]
sub esp, 038h
push esi
push edi
push eax
call near ptr _RwImageRead
mov edi, eax
add esp, 4
test edi, edi
jne short loc_80440e
pop edi
pop esi
add esp, 038h
ret
loc_80440e:
mov edx, dword ptr ds:[_RwEngineInstance]
push ebx
push ebp
push 0
lea ecx, [esp + 018h]
push edi
push ecx
call dword ptr [edx + 06Ch]
add esp, 0Ch
test eax, eax
je short loc_804452
mov esi, dword ptr [esp + 037h]
mov eax, dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 028h]
mov ebp, dword ptr [esp + 020h]
mov ebx, dword ptr [esp + 024h]
and esi, 0FFh
shl esi, 8
and eax, 0FFh
mov dword ptr [esp + 010h], ecx
or esi, eax
jmp short loc_80445e
loc_804452:
mov esi, dword ptr [esp + 04Ch]
mov ebx, dword ptr [esp + 04Ch]
mov ebp, dword ptr [esp + 04Ch]
loc_80445e:
cmp ebp, dword ptr [edi + 4]
jne short loc_804468
cmp ebx, dword ptr [edi + 8]
je short loc_804481
loc_804468:
push ebx
push ebp
push edi
call near ptr _RwImageCreateResample
push edi
mov dword ptr [esp + 05Ch], eax
call near ptr _Z14RwImageDestroyP7RwImage
mov edi, dword ptr [esp + 05Ch]
add esp, 010h
loc_804481:
mov edx, dword ptr [esp + 010h]
push esi
push edx
push ebx
push ebp
call near ptr _Z14RwRasterCreateiiii
add esp, 010h
mov esi, eax
test esi, esi
pop ebp
pop ebx
jne short loc_8044aa
push edi
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 4
xor eax, eax
pop edi
pop esi
add esp, 038h
ret
loc_8044aa:
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push edi
push esi
call dword ptr [eax + 064h]
add esp, 0Ch
test eax, eax
je short loc_8044c6
test byte ptr [edi], 2
je short loc_8044c6
or byte ptr [esi + 022h], 1
loc_8044c6:
push edi
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 4
mov eax, esi
pop edi
pop esi
add esp, 038h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
