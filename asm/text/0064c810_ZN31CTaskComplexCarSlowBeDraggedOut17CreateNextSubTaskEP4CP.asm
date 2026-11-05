.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_64c6a0:near
public _ZN31CTaskComplexCarSlowBeDraggedOut17CreateNextSubTaskEP4CPed
public loc_64c84f
public loc_64c862
public loc_64c875
public loc_64c883
public loc_64c88c
public loc_64c89c
.text segment byte public use32 'CODE'
_ZN31CTaskComplexCarSlowBeDraggedOut17CreateNextSubTaskEP4CPed:
mov eax, dword ptr [esp + 4]
push esi
mov esi, ecx
mov ecx, dword ptr [eax + 046Ch]
push edi
xor edi, edi
test ch, 1
db 074h,05Eh ; je 0x64c883
mov ecx, dword ptr [eax + 058Ch]
test ecx, ecx
db 074h,054h ; je 0x64c883
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
add eax, 0FFFFFCD0h
cmp eax, 012h
db 077h,042h ; ja 0x64c883
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x64c89c]
dd offset loc_64c89c
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x64c88c]
dd offset loc_64c88c
loc_64c84f:
push 0336h
mov ecx, esi
call near ptr sub_64c6a0
mov edi, eax
pop edi
pop esi
ret 4
loc_64c862:
push 0330h
mov ecx, esi
call near ptr sub_64c6a0
mov edi, eax
pop edi
pop esi
ret 4
loc_64c875:
push 0516h
mov ecx, esi
call near ptr sub_64c6a0
mov edi, eax
loc_64c883:
mov eax, edi
pop edi
pop esi
ret 4
mov edi, edi
loc_64c88c:
dd offset loc_64c875
dd offset loc_64c84f
dd offset loc_64c862
dd offset loc_64c883
loc_64c89c:
db 00h,03h,03h,03h,03h,01h,00h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,02h,090h
.text ends
end
