.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__RegCloseKey@4:byte
extern __imp__RegQueryValueExA@24:byte
extern _sub_744DF0:near
public _sub_744EA0
public loc_744ed8
.text segment byte public use32 'CODE'
_sub_744EA0:
push esi
call near ptr _sub_744DF0
mov esi, eax
test esi, esi
je short loc_744ed8
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
push edi
lea eax, [esp + 018h]
push eax
mov eax, dword ptr [esp + 010h]
push ecx
push edx
push 0
push eax
push esi
call dword ptr ds:[__imp__RegQueryValueExA@24]
push esi
mov edi, eax
call dword ptr ds:[__imp__RegCloseKey@4]
mov eax, edi
pop edi
pop esi
ret
loc_744ed8:
or eax, 0FFFFFFFFh
pop esi
ret
db 090h,090h,090h
.text ends
end
