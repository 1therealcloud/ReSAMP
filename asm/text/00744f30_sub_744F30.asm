.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__RegCloseKey@4:byte
extern __imp__RegSetValueExA@24:byte
extern _sub_744DF0:near
public _sub_744F30
public loc_744f62
.text segment byte public use32 'CODE'
_sub_744F30:
push esi
call near ptr _sub_744DF0
mov esi, eax
test esi, esi
je short loc_744f62
mov ecx, dword ptr [esp + 8]
push edi
push 4
lea eax, [esp + 014h]
push eax
push 4
push 0
push ecx
push esi
call dword ptr ds:[__imp__RegSetValueExA@24]
push esi
mov edi, eax
call dword ptr ds:[__imp__RegCloseKey@4]
mov eax, edi
pop edi
pop esi
ret
loc_744f62:
or eax, 0FFFFFFFFh
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
