.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _85C6CC__destructor:near
extern _ZdlPv:near
extern __vector_destructor:near
public sub_4cdf50
public loc_4cdf80
public loc_4cdf88
public loc_4cdf9d
.text segment byte public use32 'CODE'
sub_4cdf50:
push ebx
mov bl, byte ptr [esp + 8]
test bl, 2
push esi
mov esi, ecx
je short loc_4cdf88
mov eax, dword ptr [esi - 4]
push edi
push offset _85C6CC__destructor
lea edi, [esi - 4]
push eax
push 014h
push esi
call near ptr __vector_destructor
test bl, 1
je short loc_4cdf80
push edi
call near ptr _ZdlPv
add esp, 4
loc_4cdf80:
mov eax, edi
pop edi
pop esi
pop ebx
ret 4
loc_4cdf88:
mov ecx, esi
call near ptr _85C6CC__destructor
test bl, 1
je short loc_4cdf9d
push esi
call near ptr _ZdlPv
add esp, 4
loc_4cdf9d:
mov eax, esi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
