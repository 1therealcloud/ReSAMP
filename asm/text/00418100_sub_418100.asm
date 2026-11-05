.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_417fd0:near
public _sub_418100
.text segment byte public use32 'CODE'
_sub_418100:
push ebx
mov ebx, dword ptr [esp + 014h]
push ebp
mov ebp, dword ptr [esp + 014h]
push esi
mov esi, dword ptr [esp + 014h]
push edi
push ebx
push esi
lea edi, [esi + 0Ch]
push edi
push ebp
call near ptr sub_417fd0
lea ecx, [ebx + 0Ch]
push ecx
lea eax, [esi + 018h]
push edi
push eax
push ebp
call near ptr sub_417fd0
add ebx, 018h
push ebx
lea eax, [esi + 018h]
push eax
push esi
push ebp
call near ptr sub_417fd0
add esp, 030h
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
