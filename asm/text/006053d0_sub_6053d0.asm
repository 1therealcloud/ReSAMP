.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern sub_603720:near
public sub_6053d0
public loc_605402
public loc_605411
.text segment byte public use32 'CODE'
sub_6053d0:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax + 047Ch]
push esi
mov esi, dword ptr [esp + 0Ch]
test esi, esi
jne short loc_605411
add ecx, 4
push ebx
mov bl, byte ptr [ecx + 8]
test bl, bl
pop ebx
je short loc_605402
mov esi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx], esi
mov dword ptr [ecx + 4], 0FFFFFFFFh
mov byte ptr [ecx + 8], 1
loc_605402:
push 010h
add edx, 0E0h
push edx
push eax
call near ptr sub_603720
loc_605411:
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
