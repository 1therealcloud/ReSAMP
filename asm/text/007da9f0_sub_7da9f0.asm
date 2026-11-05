.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7d2be0:near
extern sub_7d2e10:near
extern sub_7d2e30:near
public sub_7da9f0
.text segment byte public use32 'CODE'
sub_7da9f0:
mov eax, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 8]
mov ecx, eax
mov edx, eax
push edi
shr ecx, 018h
shr edx, 010h
mov byte ptr [esp + 014h], cl
mov byte ptr [esp + 015h], dl
mov ecx, eax
lea edx, [esp + 014h]
push 4
push edx
shr ecx, 8
push esi
mov byte ptr [esp + 022h], cl
mov byte ptr [esp + 023h], al
call near ptr sub_7d2be0
mov edi, dword ptr [esp + 01Ch]
push 4
push edi
push esi
call near ptr sub_7d2be0
push esi
call near ptr sub_7d2e10
push 4
push edi
push esi
call near ptr sub_7d2e30
add esp, 028h
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
