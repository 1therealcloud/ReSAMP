.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5eb2e0:near
public sub_5ec0e0
.text segment byte public use32 'CODE'
sub_5ec0e0:
mov eax, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
mov edi, dword ptr [esp + 0Ch]
push eax
push ecx
mov ecx, dword ptr [esp + 01Ch]
push ecx
push esi
push edi
call near ptr sub_5eb2e0
lea edx, [esi + esi*4]
add esp, 014h
lea eax, [edi + edx*4]
pop edi
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h
.text ends
end
