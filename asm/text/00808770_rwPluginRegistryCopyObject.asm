.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rwPluginRegistryCopyObject
public loc_808787
public loc_80879f
.text segment byte public use32 'CODE'
__rwPluginRegistryCopyObject:
push ebp
mov ebp, dword ptr [esp + 8]
push esi
mov esi, dword ptr [ebp + 010h]
test esi, esi
je short loc_80879f
push ebx
mov ebx, dword ptr [esp + 014h]
push edi
mov edi, dword ptr [esp + 01Ch]
loc_808787:
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [esi]
push eax
push ecx
push edi
push ebx
call dword ptr [esi + 028h]
mov esi, dword ptr [esi + 030h]
add esp, 010h
test esi, esi
jne short loc_808787
pop edi
pop ebx
loc_80879f:
mov eax, ebp
pop esi
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
