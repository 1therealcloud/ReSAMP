.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_66a7b0:near
extern sub_672080:near
public sub_672180
.text segment byte public use32 'CODE'
sub_672180:
sub esp, 014h
push esi
push edi
mov edi, dword ptr [esp + 020h]
lea eax, [esp + 8]
push eax
push edi
mov esi, ecx
call near ptr sub_672080
lea ecx, [esp + 8]
push ecx
push edi
mov ecx, esi
call near ptr sub_66a7b0
pop edi
pop esi
add esp, 014h
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
