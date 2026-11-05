.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_50a0a0:near
public sub_50a120
.text segment byte public use32 'CODE'
sub_50a120:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi]
push edi
mov edi, dword ptr [esp + 010h]
push edi
push eax
call near ptr sub_50a0a0
fstp dword ptr [esi]
mov ecx, dword ptr [esi + 4]
push edi
push ecx
call near ptr sub_50a0a0
fstp dword ptr [esi + 4]
mov edx, dword ptr [esi + 8]
push edi
push edx
call near ptr sub_50a0a0
fstp dword ptr [esi + 8]
add esp, 018h
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
