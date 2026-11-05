.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__RegCloseKey@4:byte
extern __imp__RegSetValueExA@24:byte
extern _sub_744DF0:near
public _sub_744EE0
public loc_744ef6
public loc_744f20
.text segment byte public use32 'CODE'
_sub_744EE0:
push edi
call near ptr _sub_744DF0
mov edi, eax
test edi, edi
je short loc_744f20
mov edx, dword ptr [esp + 0Ch]
mov eax, edx
push esi
lea esi, [eax + 1]
loc_744ef6:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_744ef6
sub eax, esi
inc eax
push eax
mov eax, dword ptr [esp + 010h]
push edx
push 1
push 0
push eax
push edi
call dword ptr ds:[__imp__RegSetValueExA@24]
push edi
mov esi, eax
call dword ptr ds:[__imp__RegCloseKey@4]
mov eax, esi
pop esi
pop edi
ret
loc_744f20:
or eax, 0FFFFFFFFh
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
