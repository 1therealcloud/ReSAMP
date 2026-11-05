.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts11ScriptSpaceE:byte
extern _ZN14CRunningScript20ReadArrayInformationEiPtPi:near
extern _ZN14CRunningScript25GetPointerToLocalVariableEj:near
extern _ZN14CRunningScript29GetPointerToLocalArrayElementEjth:near
public _ZN14CRunningScript39CollectNextParameterWithoutIncreasingPCEv
public loc_464277
public loc_46428b
public loc_4642a9
public loc_4642c9
public loc_4642de
public loc_4642f6
public loc_464320
public loc_464345
public loc_464350
.text segment byte public use32 'CODE'
_ZN14CRunningScript39CollectNextParameterWithoutIncreasingPCEv:
sub esp, 8
push esi
push edi
mov edi, dword ptr [ecx + 014h]
mov esi, edi
mov dl, byte ptr [esi]
or eax, 0FFFFFFFFh
movsx edx, dl
inc esi
dec edx
cmp edx, 7
mov dword ptr [ecx + 014h], esi
db 0Fh,087h,0D5h,00h,00h,00h ; ja 0x464345
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x464350]
dd offset loc_464350
loc_464277:
mov edx, dword ptr [ecx + 014h]
mov eax, dword ptr [edx]
add edx, 4
mov dword ptr [ecx + 014h], edx
mov dword ptr [ecx + 014h], edi
pop edi
pop esi
add esp, 8
ret
loc_46428b:
mov eax, dword ptr [ecx + 014h]
mov dx, word ptr [eax]
add eax, 2
mov dword ptr [ecx + 014h], eax
movzx eax, dx
mov eax, dword ptr [eax + _ZN11CTheScripts11ScriptSpaceE]
mov dword ptr [ecx + 014h], edi
pop edi
pop esi
add esp, 8
ret
loc_4642a9:
mov eax, dword ptr [ecx + 014h]
mov dx, word ptr [eax]
movzx edx, dx
add eax, 2
push edx
mov dword ptr [ecx + 014h], eax
call near ptr _ZN14CRunningScript25GetPointerToLocalVariableEj
mov eax, dword ptr [eax]
mov dword ptr [ecx + 014h], edi
pop edi
pop esi
add esp, 8
ret
loc_4642c9:
mov eax, dword ptr [ecx + 014h]
mov dl, byte ptr [eax]
inc eax
mov dword ptr [ecx + 014h], eax
mov dword ptr [ecx + 014h], edi
pop edi
movsx eax, dl
pop esi
add esp, 8
ret
loc_4642de:
mov eax, dword ptr [ecx + 014h]
mov dx, word ptr [eax]
add eax, 2
mov dword ptr [ecx + 014h], eax
mov dword ptr [ecx + 014h], edi
pop edi
movsx eax, dx
pop esi
add esp, 8
ret
loc_4642f6:
lea eax, [esp + 0Ch]
push eax
lea edx, [esp + 0Ch]
push edx
push 0
call near ptr _ZN14CRunningScript20ReadArrayInformationEiPtPi
movzx eax, word ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [eax + edx*4 + _ZN11CTheScripts11ScriptSpaceE]
mov dword ptr [ecx + 014h], edi
pop edi
pop esi
add esp, 8
ret
loc_464320:
lea eax, [esp + 0Ch]
push eax
lea edx, [esp + 0Ch]
push edx
push 0
call near ptr _ZN14CRunningScript20ReadArrayInformationEiPtPi
mov eax, dword ptr [esp + 0Ch]
movzx edx, word ptr [esp + 8]
push 1
push eax
push edx
call near ptr _ZN14CRunningScript29GetPointerToLocalArrayElementEjth
mov eax, dword ptr [eax]
loc_464345:
mov dword ptr [ecx + 014h], edi
pop edi
pop esi
add esp, 8
ret
mov edi, edi
loc_464350:
dd offset loc_464277
dd offset loc_46428b
dd offset loc_4642a9
dd offset loc_4642c9
dd offset loc_4642de
dd offset loc_464277
dd offset loc_4642f6
dd offset loc_464320
.text ends
end
