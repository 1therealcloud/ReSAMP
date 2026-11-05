.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_415950:near
extern sub_417fd0:near
public _sub_418150
.text segment byte public use32 'CODE'
_sub_418150:
sub esp, 024h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 038h]
push edi
mov edi, dword ptr [esp + 040h]
lea eax, [esp + 010h]
push eax
push esi
lea ebx, [esi + 0Ch]
push ebx
push edi
call near ptr sub_417fd0
lea ecx, [esp + 02Ch]
push ecx
push ebx
lea ebp, [esi + 018h]
push ebp
push edi
call near ptr sub_417fd0
lea edx, [esp + 048h]
push edx
push ebp
push esi
push edi
call near ptr sub_417fd0
lea eax, [esp + 040h]
push edi
push eax
call near ptr _sub_415950
add esp, 038h
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
