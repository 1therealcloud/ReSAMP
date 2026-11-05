.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CColSphere3SetEfRK7CVectorhhh:near
extern sub_5f1890:near
public _sub_6581B0
.text segment byte public use32 'CODE'
_sub_6581B0:
sub esp, 020h
push esi
push 0FFh
mov esi, ecx
mov ecx, dword ptr [esi + 01Ch]
push 0
push 0
lea eax, [esi + 010h]
push eax
push ecx
lea ecx, [esp + 024h]
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov edx, dword ptr [esp + 02Ch]
push edx
lea eax, [esp + 8]
push eax
mov eax, dword ptr [esp + 030h]
lea ecx, [esi + 020h]
push ecx
add esi, 02Ch
push esi
lea edx, [esp + 020h]
push edx
push eax
call near ptr sub_5f1890
add esp, 018h
pop esi
add esp, 020h
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
