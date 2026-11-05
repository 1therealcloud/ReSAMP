.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5f79c0:near
public sub_5f88d0
.text segment byte public use32 'CODE'
sub_5f88d0:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, ecx
push edi
lea eax, [esi + 01ECh]
push eax
call near ptr sub_5f79c0
mov ecx, dword ptr [esi + 028Ch]
mov eax, dword ptr [esi]
mov edx, dword ptr [ecx]
push edi
push eax
call dword ptr [edx]
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
